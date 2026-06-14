import subprocess
from .wordlist_gen import generate_smart_wordlist

class Cracker:
    def __init__(self, cfg):
        self.cfg = cfg

    def run(self):
        handshake_file = input("Path to .cap handshake: ")
        essid = input("ESSID: ")
        wordlist = generate_smart_wordlist(essid)
        print(f"[*] Cracking {essid} with hashcat...")
        cmd = f"hashcat -m 22000 -a 0 {handshake_file} {wordlist} --force -O"
        subprocess.run(cmd, shell=True)
