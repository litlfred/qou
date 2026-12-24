#!/usr/bin/env bash
# One command: download the 27 preregistered NIST diatomic-constants pages (stdlib python3).
set -euo pipefail
exec python3 "$(dirname "$0")/fetch_nist_diatomics.py" "$@"
