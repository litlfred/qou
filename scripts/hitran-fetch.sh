#!/usr/bin/env bash
# Fetch HITRAN line lists to a private store outside the repo (bean qou-zf3a).
# The API key comes from HITRAN_API_KEY or a hidden prompt; it is never stored.
# See computations/benchmarks/hitran/README.md.
set -euo pipefail
cd "$(dirname "$0")/.."
exec python3 scripts/hitran-fetch.py "$@"
