# Well Killer — paced Nextion updater (experimental)

This laptop-side utility uses the existing Nano bridge at 9600 baud.
It sends small bursts of bytes and waits for each Nextion protocol block
acknowledgment. It is intended to address the original editor upload
timing out after sending 4096 bytes.

1. Stop the failed editor upload and close Nextion Editor.
2. Once the transfer has stopped, power-cycle the screen and allow it to start.
   If it remains in recovery mode, direct USB-TTL or microSD recovery may be needed.
3. Keep the original Nano bridge uploaded and the shutdown circuits isolated.
4. Compile the edited HMI for NX4832K035 in Nextion Editor and locate the .tft file.
   Use the editor's Open Build Folder command to find it.
5. Close Nextion Editor and Arduino Serial Monitor. Connect Nano via USB.
6. Open a command prompt in this folder. Run:
   py -m pip install pyserial
   py Well_Killer_Nextion_Paced_Upload.py
7. Enter the Nano COM port and select the compiled TFT.
8. Verify the detected screen model and selected file, then type UPDATE.
9. Wait for the transfer and display restart. Restore Well_Killer_Home and bench-test.

The PC script passed a simulated serial protocol test, but has not been tested
with physical hardware. It does not guarantee an error-free upload and assumes
the screen is in ordinary serial mode, address zero, at 9600 baud.

Protocol reference: https://nextion.ca/documentation/nextion-upload-protocol-v1-1/
