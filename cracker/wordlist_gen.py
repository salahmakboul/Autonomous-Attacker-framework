def generate_smart_wordlist(essid):
    base = "/tmp/aa_wordlist.txt"
    with open(base, "w") as f:
        f.write(f"{essid}\n{essid}2024\npassword\nadmin\n")  # plus mutations
    print(f"[+] Wordlist written to {base}")
    return base
