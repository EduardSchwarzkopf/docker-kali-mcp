#!/usr/bin/env bash
set -euo pipefail

exec python3 /opt/MCP-Kali-Server/kali_server.py --ip 0.0.0.0 --port 5000
