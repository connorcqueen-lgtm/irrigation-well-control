"""Well Killer Nextion maintenance uploader for the existing Nano bridge.

Uses the documented Nextion serial upload protocol at 9600 baud.
This utility does not control the wells. Keep well shutdown circuits isolated.
"""

import time
from pathlib import Path

BAUD = 9600
BURST = 16
GAP = 0.012
BLOCK = 4096
END = b"\xff\xff\xff"
MODEL = "NX4832K035"


def paced_write(port, data):
    """Give the Nano time to forward small groups of bytes."""
    for offset in range(0, len(data), BURST):
        chunk = data[offset:offset + BURST]
        if port.write(chunk) != len(chunk):
            raise RuntimeError("Incomplete write to the Nano.")
        port.flush()
        # Include the physical UART transmission time plus a pause.
        time.sleep(len(chunk) * 10 / BAUD + GAP)


def receive_frame(port, timeout=3):
    """Wait for a complete Nextion connection response."""
    data = bytearray()
    deadline = time.monotonic() + timeout
    while time.monotonic() < deadline:
        byte = port.read(1)
        if byte:
            data += byte
            if data.endswith(END) and b"comok " in data:
                return bytes(data)
    raise RuntimeError("No complete connection response. Check power and COM port.")


def identify(port):
    # This controller uses address 0 and ordinary serial command mode.
    port.reset_input_buffer()
    paced_write(port, END)
    time.sleep(0.15)
    paced_write(port, b"connect" + END)
    frame = receive_frame(port)
    reply = frame[frame.index(b"comok "):-3].decode("ascii")
    fields = reply[6:].split(",")
    if len(fields) < 7:
        raise RuntimeError("Incomplete Nextion identification.")
    model = fields[2]
    if not model.startswith(MODEL + "_") and model != MODEL:
        raise RuntimeError(f"Unexpected screen model: {model}. No upload started.")
    address = fields[1].split("-", 1)
    if len(address) == 2 and int(address[1]) != 0:
        raise RuntimeError("Nonzero Nextion address is not supported by this utility.")
    return model, int(fields[6])


def await_ack(port, timeout, stage):
    """Never send the next 4096-byte block without an acknowledgment."""
    deadline = time.monotonic() + timeout
    while time.monotonic() < deadline:
        byte = port.read(1)
        if byte == b"\x05":
            return
    raise RuntimeError(f"Timeout waiting for {stage}. No additional data sent.")


def transfer(port, data, report=print):
    """Send the file in full protocol blocks and one final partial block."""
    port.reset_input_buffer()
    paced_write(port, f"whmi-wri {len(data)},{BAUD},0".encode("ascii") + END)
    await_ack(port, 5, "upload-ready acknowledgment")
    report("Display ready. Beginning paced transfer...")
    for offset in range(0, len(data), BLOCK):
        packet = data[offset:offset + BLOCK]
        paced_write(port, packet)
        await_ack(port, 10, f"block at {offset + len(packet):,} bytes")
        done = offset + len(packet)
        report(f"Confirmed: {done:,}/{len(data):,} bytes ({100 * done / len(data):.1f}%)")
    report("All file blocks acknowledged. Allow the screen to finish updating.")
    # The display may restart and emit the standard 0x88 ready notification.
    deadline = time.monotonic() + 30
    window = bytearray()
    while time.monotonic() < deadline:
        byte = port.read(1)
        if byte:
            window = (window + byte)[-4:]
            if window == b"\x88" + END:
                report("Nextion startup notification received.")
                return True
    report("No startup notification observed yet. Check the display itself before disconnecting.")
    return False


def pick_file():
    from tkinter import Tk, filedialog
    root = Tk()
    root.withdraw()
    try:
        return filedialog.askopenfilename(
            title="Choose your compiled Nextion TFT file",
            filetypes=[("Nextion compiled HMI", "*.tft")],
        )
    finally:
        root.destroy()


def main():
    try:
        import serial
        from serial.tools import list_ports
    except ImportError:
        print("PySerial is required. Run: py -m pip install pyserial")
        return
    print("WELL KILLER - PACED NEXTION UPDATE")
    print("Close Nextion Editor and Arduino Serial Monitor before continuing.")
    print("Isolate the well shutdown circuits and keep the screen powered.")
    print("Leave the existing Nano update bridge loaded.")
    ports = list(list_ports.comports())
    for item in ports:
        print(f"  {item.device}: {item.description}")
    if not ports:
        print("No serial ports found. Reconnect the Nano using a data cable.")
        return
    port_name = input("Nano COM port (for example COM7): ").strip().upper()
    if not port_name:
        return

    try:
        file_name = pick_file()
        if not file_name:
            print("No file selected.")
            return
        path = Path(file_name)
        if path.suffix.lower() != ".tft":
            raise RuntimeError("Choose a compiled .tft file, not an .hmi project.")
        data = path.read_bytes()
        if not data:
            raise RuntimeError("The selected file is empty.")
        with serial.Serial(port_name, BAUD, timeout=0.15, write_timeout=5) as port:
            # Opening the port may reset the Nano; wait for the bridge.
            time.sleep(3)
            model, capacity = identify(port)
            print(f"Connected to {model}.")
            if len(data) > capacity:
                raise RuntimeError("File exceeds the screen's reported flash size.")
            print(f"Selected {path.name}: {len(data):,} bytes.")
            print("Use only a TFT compiled for this exact Nextion model.")
            print("The transfer may take 8-20 minutes for a 333 KB file.")
            if input("Type UPDATE to begin: ").strip() != "UPDATE":
                print("Cancelled before starting.")
                return
            transfer(port, data)
            print("Verify the new display and reload Well_Killer_Home before service.")
    except (OSError, RuntimeError, ValueError, serial.SerialException) as exc:
        print(f"STOPPED: {exc}")
        print("Do not keep retrying a partial transfer. If necessary, recover using a direct USB-TTL adapter or microSD.")
    except KeyboardInterrupt:
        print("\nStopped by user. A partial update may require recovery.")


if __name__ == "__main__":
    main()
