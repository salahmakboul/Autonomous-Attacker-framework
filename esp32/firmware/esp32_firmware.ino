#include <WiFi.h>
#include <BLEDevice.h>
void setup() {
    Serial.begin(115200);
    WiFi.mode(WIFI_MODE_STA);
    WiFi.disconnect();
    // BLE init, promiscuous sniffer...
}
void loop() {
    // send packet data over serial
}
