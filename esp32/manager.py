import serial

class ESP32Manager:
    def __init__(self, cfg):
        self.devices = cfg["esp32_devices"]

    def run(self):
        print("[*] Connecting to ESP32 nodes...")
        # Read from serial and collect data
