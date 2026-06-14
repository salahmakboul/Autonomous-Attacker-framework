#!/usr/bin/env python3
"""Autonomous Attacker – CLI entry point"""
import argparse
import json
import logging
from rich.logging import RichHandler
from core.utils import load_config

logging.basicConfig(level="INFO", handlers=[RichHandler()])
logger = logging.getLogger("AA")

def main():
    parser = argparse.ArgumentParser(description="Autonomous Attacker")
    sub = parser.add_subparsers(dest="module", required=True)

    sub.add_parser("scan", help="Full spectrum scan (2.4/5/6 GHz)")
    sub.add_parser("attack", help="Autonomous multi-vector chain")
    sub.add_parser("crack", help="GPU handshake/PMKID cracking")
    sub.add_parser("lan", help="LAN reconnaissance & MITM")
    sub.add_parser("esp32", help="Manage distributed ESP32 nodes")
    sub.add_parser("llm", help="LLM planning & report generation")
    sub.add_parser("mcp", help="Start MCP server for external agents")
    sub.add_parser("gui", help="Launch desktop GUI")

    args = parser.parse_args()
    cfg = load_config()

    if args.module == "scan":
        from scanner.wifi_scanner import WifiScanner
        WifiScanner(cfg).run()
    elif args.module == "attack":
        from attack.chain import AttackChain
        AttackChain(cfg).launch()
    elif args.module == "crack":
        from cracker.hashcat_wrapper import Cracker
        Cracker(cfg).run()
    elif args.module == "lan":
        from lan_ops.discovery import LANDiscovery
        LANDiscovery(cfg).run()
    elif args.module == "esp32":
        from esp32.manager import ESP32Manager
        ESP32Manager(cfg).run()
    elif args.module == "llm":
        from llm.planner import LLMPlanner
        LLMPlanner(cfg).plan()
    elif args.module == "mcp":
        from mcp.server import MCPServer
        MCPServer(cfg).start()
    elif args.module == "gui":
        from aa_gui import run_gui
        run_gui()
    else:
        parser.print_help()

if __name__ == "__main__":
    main()
