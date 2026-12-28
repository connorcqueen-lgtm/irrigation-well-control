#include <SoftwareSerial.h>

// Existing Nextion connections
// D2 = RX
// D3 = TX
SoftwareSerial nextion(2, 3);

void setup()
{
  Serial.begin(9600);
  nextion.begin(9600);
  nextion.listen();
}

void loop()
{
  // Computer to Nextion
  if (Serial.available())
  {
    nextion.write(Serial.read());
  }

  // Nextion to computer
  if (nextion.available())
  {
    Serial.write(nextion.read());
  }
}