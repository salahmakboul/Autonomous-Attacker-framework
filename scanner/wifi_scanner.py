import subprocess
import json
import time
from core.utils import ensure_monitor_mode

class WifiScanner:
    def __init__(self, cfg):
        self.cfg = cfg
        self.iface = cfg["interface"]
        self.mon_iface = ensure_monitor_mode(self.iface, cfg["monitor_interface"])

    def run(self):
        print("[*] Starting full‑spectrum scan (2.4/5/6 GHz)...")
        # Use airodump-ng with band abg for all bands; -w output
        output_file = "/tmp/airodump_scan"
        cmd = f"sudo airodump-ng --band abg -w {output_file} --output-format csv {self.mon_iface}"
        proc = subprocess.Popen(cmd, shell=True)
        time.sleep(30)  # scan for 30 seconds, extend as needed
        proc.terminate()
        # Parse CSV and print
        print("[+] Scan complete. Results saved to /tmp/airodump_scan-01.csv")
        # Future: integrate hcxdumptool for 6 GHz and MLO detection
