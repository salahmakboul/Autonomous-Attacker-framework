import subprocess

class LANDiscovery:
    def __init__(self, cfg):
        self.cfg = cfg

    def run(self):
        print("[*] Running LAN discovery...")
        subprocess.run("sudo nmap -sn 192.168.1.0/24", shell=True)
        subprocess.run("sudo nmap -O 192.168.1.0/24", shell=True)
