#!/bin/bash
# Autonomous Attacker – One‑Command Installer for Debian‑based Linux (Kali, Ubuntu)
set -e

echo "[*] Installing system dependencies..."
sudo apt update
sudo apt install -y aircrack-ng hcxdumptool hcxtools hashcat hashcat-utils \
  bettercap nmap dnsmasq hostapd wireshark-common tcpdump \
  python3 python3-pip python3-venv git build-essential libpcap-dev \
  libnl-3-dev libnl-genl-3-dev libssl-dev cmake

echo "[*] Creating Python virtual environment..."
python3 -m venv venv
source venv/bin/activate
pip install --upgrade pip wheel
pip install -r requirements.txt

echo "[+] All done. Activate with: source venv/bin/activate"
echo "    Run CLI: python aa_cli.py --help"
echo "    Run GUI: python aa_gui.py"
