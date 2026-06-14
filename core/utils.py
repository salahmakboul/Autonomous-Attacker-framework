import json
import os
from pathlib import Path

def load_config(path="config/settings.json"):
    with open(path) as f:
        return json.load(f)

def ensure_monitor_mode(interface, monitor_iface):
    """Switch interface to monitor mode using airmon-ng"""
    os.system(f"sudo airmon-ng check kill")
    os.system(f"sudo airmon-ng start {interface}")
    return monitor_iface

def check_governance(cfg, attack_name):
    gov = cfg.get("governance", {})
    if attack_name not in gov.get("allowed_attacks", []):
        raise PermissionError(f"Attack '{attack_name}' not allowed by governance.")
    authorized = gov.get("authorized_ssids", [])
    if authorized and attack_name != "passive_scan":
        print(f"[!] Only authorized SSIDs allowed: {authorized}")
