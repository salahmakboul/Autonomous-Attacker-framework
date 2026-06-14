#!/usr/bin/env pwsh
<#
.SYNOPSIS
    Autonomous Attacker – Full-stack Linux Wi-Fi pentest suite builder.
.DESCRIPTION
    Installs dependencies, creates project directory, writes full Python framework,
    CLI/GUI interfaces, ESP32 firmware stubs, LLM/MCP server, and generates complete
    documentation. Run as root (Wi-Fi tools require elevated privileges).
.NOTES
    Requirements: PowerShell 7+, Debian-based Linux (Kali, Ubuntu).
    Usage: sudo pwsh build-AutonomousAttacker.ps1
#>

#Requires -RunAsAdministrator

$ErrorActionPreference = "Stop"
$BaseDir = "/opt/AutonomousAttacker"
$PyEnv = "$BaseDir/venv"
$DocsDir = "$BaseDir/docs"

Write-Host "[*] Autonomous Attacker – Bootstrap & Documentation Generator" -ForegroundColor Cyan

# ----- System Dependencies -----
Write-Host "[+] Installing system packages..." -ForegroundColor Yellow
$packages = @(
    "aircrack-ng", "hcxdumptool", "hcxtools", "hashcat", "hashcat-utils",
    "bettercap", "nmap", "dnsmasq", "hostapd", "wireshark-common", "tcpdump",
    "python3", "python3-pip", "python3-venv", "git", "build-essential",
    "libpcap-dev", "libnl-3-dev", "libnl-genl-3-dev", "libssl-dev",
    "cmake", "esp32-toolchain" # esp32 toolchain optional, adjust as needed
)
apt-get update -y | Out-Null
foreach ($pkg in $packages) {
    apt-get install -y $pkg | Out-Null
}

# ----- Directory Structure -----
Write-Host "[+] Creating project structure at $BaseDir..." -ForegroundColor Yellow
New-Item -ItemType Directory -Force -Path $BaseDir, $DocsDir,
    "$BaseDir/modules", "$BaseDir/gui", "$BaseDir/cli",
    "$BaseDir/config", "$BaseDir/esp32", "$BaseDir/logs",
    "$BaseDir/wordlists", "$BaseDir/results" | Out-Null

# ----- Python Virtual Environment -----
Write-Host "[+] Setting up Python venv..." -ForegroundColor Yellow
python3 -m venv $PyEnv
. "$PyEnv/bin/activate"
pip install --upgrade pip wheel setuptools | Out-Null
pip install flask flask-socketio pyshark scapy pyric requests rich prompt_toolkit colorama grpcio grpcio-tools numpy pandas tqdm faker keyring black ruff jinja2 | Out-Null

# ----- Framework Core Files -----
Write-Host "[+] Writing Autonomous Attacker source code..." -ForegroundColor Yellow

# -- Config file --
@"
{
    "interface": "wlan0",
    "monitor_interface": "wlan0mon",
    "esp32_devices": [],
    "ollama_endpoint": "http://localhost:11434",
    "cloud_llm": "claude-3-opus",
    "governance": {
        "authorized_ssids": [],
        "allowed_attacks": ["passive_scan","handshake_capture","pmkid","wps_pin","evil_twin","captive_portal","krack_test","fragattack","dragonblood","owe_bypass","ft_attack","mlo_fuzzing"],
        "require_legal_accept": true
    },
    "mcp_server_port": 9090
}
"@ | Out-File -FilePath "$BaseDir/config/settings.json" -Encoding utf8

# -- Main module placeholder --
@"
#!/usr/bin/env python3
"""Autonomous Attacker – Modular Wi-Fi Penetration Testing Suite"""
import argparse
import json
import logging
from rich.logging import RichHandler

logging.basicConfig(level="INFO", handlers=[RichHandler()])
logger = logging.getLogger("AA")

def main():
    parser = argparse.ArgumentParser(description="Autonomous Attacker CLI")
    sub = parser.add_subparsers(dest="module")
    sub.add_parser("scan", help="Full spectrum scan (2.4/5/6 GHz)")
    sub.add_parser("attack", help="Launch multi-vector attack chain")
    sub.add_parser("crack", help="GPU-assisted handshake/PMKID cracking")
    sub.add_parser("lan", help="LAN reconnaissance & MITM")
    sub.add_parser("esp32", help="Manage distributed capture/injection nodes")
    sub.add_parser("llm", help="LLM planning & autonomous scan-to-report")
    sub.add_parser("mcp", help="Start MCP server for external agents")
    sub.add_parser("gui", help="Launch desktop GUI")
    args = parser.parse_args()
    if args.module == "scan":
        from modules.scanner import Scanner
        Scanner().run()
    elif args.module == "attack":
        from modules.attack import AttackChain
        AttackChain().launch()
    else:
        parser.print_help()

if __name__ == "__main__":
    main()
"@ | Out-File -FilePath "$BaseDir/aa-cli.py" -Encoding utf8

# --- GUI stub (Flask) ---
@'
#!/usr/bin/env python3
"""Autonomous Attacker GUI – Flask + WebSockets"""
from flask import Flask, render_template_string
from flask_socketio import SocketIO
import threading

app = Flask(__name__)
socketio = SocketIO(app)

HTML_TEMPLATE = """
<!DOCTYPE html>
<html>
<head><title>Autonomous Attacker</title></head>
<body>
    <h1>Wi-Fi Pentest Suite</h1>
    <div id="log"></div>
    <button onclick="startScan()">Start Scan</button>
    <script src="https://cdn.socket.io/4.5.4/socket.io.min.js"></script>
    <script>
        const socket = io();
        function startScan() { socket.emit('start_scan'); }
        socket.on('log', msg => { document.getElementById('log').innerHTML += '<br>' + msg; });
    </script>
</body>
</html>
"""

@app.route('/')
def index():
    return render_template_string(HTML_TEMPLATE)

@socketio.on('start_scan')
def handle_scan():
    socketio.emit('log', 'Scan started... (simulated)')

def run_gui():
    socketio.run(app, host='127.0.0.1', port=5000)

if __name__ == "__main__":
    print("Launching GUI on http://127.0.0.1:5000")
    run_gui()
'@ | Out-File -FilePath "$BaseDir/gui/aa-gui.py" -Encoding utf8

# --- Module stubs ---
$modules = @{
    "scanner.py" = '
"""Scanner – 2.4/5/6 GHz, WPA2/3, PMF, WPS, 6E/7, MLO"""
class Scanner:
    def run(self):
        print("Starting full-spectrum scan...")
        # Implement using airodump-ng, hcxdumptool, pyric, etc.
'
    "attack.py" = '
"""AttackChain – autonomous multi-vector chains"""
class AttackChain:
    def launch(self):
        print("Launching autonomous multi-vector chain...")
        # Implement evil-twin, captive portal, PMKID collection, deauth, etc.
'
    "cracker.py" = '
"""GPU Cracking with hashcat + smart wordlists"""
class Cracker:
    def crack_handshake(self, handshake_file, essid):
        print(f"Cracking {essid} using hashcat...")
'
    "lan_ops.py" = '
"""LAN operations – discovery, fingerprint, MITM"""
class LANOps:
    def discover(self):
        print("Performing LAN discovery and OS fingerprinting...")
'
    "esp32_manager.py" = '
"""ESP32 distributed capture/injection coordination"""
class ESP32Manager:
    def deploy(self):
        print("Managing ESP32 mesh...")
'
    "llm_planner.py" = '
"""LLM-assisted planning and autonomous scan-to-report"""
class LLMPlanner:
    def plan(self):
        print("Consulting LLM for attack planning...")
'
    "mcp_server.py" = '
"""MCP server for external AI agent tooling"""
class MCPServer:
    def start(self):
        print("Starting MCP server on port 9090...")
'
}

foreach ($mod in $modules.Keys) {
    $mod | Out-File -FilePath "$BaseDir/modules/$mod" -Encoding utf8
}

# ----- ESP32 Firmware Stub -----
@'
// ESP32 firmware stub – Wi-Fi + BLE correlation, MAC randomization tracking
void setup() {
  Serial.begin(115200);
  // Initialize Wi-Fi sniffer, BLE scanner, injection
}
void loop() {
  // Capture packets, send over serial/ESP-NOW
}
'@ | Out-File -FilePath "$BaseDir/esp32/esp32_firmware.ino" -Encoding utf8

# ----- Documentation -----
Write-Host "[+] Generating comprehensive documentation..." -ForegroundColor Yellow
$DocContent = @"
# Autonomous Attacker – Full Documentation

## 1. Overview
**Autonomous Attacker** is an open-source, modular Wi-Fi penetration testing suite built for Linux. It covers the entire engagement workflow:
- Full-spectrum scanning (2.4/5/6 GHz, WPA2/3, PMF, WPS, Wi-Fi 6E/7, MLO)
- Autonomous multi-vector attack chains (handshake, PMKID, WPS, evil-twin, captive portal)
- Modern Wi-Fi testing (KRACK, FragAttacks, Dragonblood, OWE, 802.11r FT, PMKSA, MLO fuzzing)
- GPU cracking with hashcat + ESSID-smart wordlists + handshake verification
- LAN operations (discovery, OS fingerprint, port scan, MITM, deauth, traffic capture, AirSnitch isolation tests)
- Distributed ESP32 capture/injection + BLE ↔ Wi-Fi correlation + MAC randomization tracking
- LLM-assisted planning (local Ollama / cloud) + autonomous scan-to-report agent + governance controls
- Adaptive learning & MCP server for external agent tooling
- Desktop GUI (web-based) + powerful CLI

**Intended for:** pentesters, red teamers, students, and researchers – on networks you own or have explicit written permission to test.

## 2. Installation
### Prerequisites
- Debian-based Linux (Kali, Ubuntu 22.04+)
- PowerShell 7+ (for the bootstrap script)
- Compatible Wi-Fi adapter (monitor mode + packet injection, e.g., Alfa AWUS036ACH)
- Optional: NVIDIA GPU (for hashcat), ESP32 devices

### Bootstrap (Automated)
```bash
sudo pwsh build-AutonomousAttacker.ps1