#!/usr/bin/env python3
"""
library-claim-citation-audit — every external result QOU cites, resolved to
its claim node in `library/<doc-id>/candidates.json`, with the rung of the
escalation ladder it has reached (not-held, paper-only, not-extracted,
extracted, stated, proved, defect) and its next action.

Runs the platform Tool `cited-result-audit`
(`folio-assistant-sci/scripts/cited-result-audit.py`, skill
`cited-result-escalation`, litlfred/folio-assistant-sci#240). Until
2026-11-28 this wrapped `folio-assistant/cat-harness-tools/scripts/
library-claim-citation-audit.py`, which never existed.

Report-only: exits 0 whatever it finds (owner ruling 2026-11-27, no red gates).

Usage:
    python3 scripts/library-claim-citation-audit.py [--json] [--queue FILE] [--limit N]
"""

from __future__ import annotations

import os
import runpy
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CANDIDATES = [
    os.path.join(ROOT, "folio-assistant-sci", "scripts", "cited-result-audit.py"),
    os.path.join(ROOT, "folio-assistant", "folio-assistant-sci", "scripts", "cited-result-audit.py"),
]

if __name__ == "__main__":
    tool = next((p for p in CANDIDATES if os.path.exists(p)), None)
    if tool is None:
        sys.stderr.write(
            "cited-result-audit not found in the mounted folio-assistant-sci layer.\n"
            "It needs folio-assistant-sci with litlfred/folio-assistant-sci#240; re-pin, or run\n"
            "the session-start mount (scripts/mount-fsh-guts.sh).\n  looked in:\n    "
            + "\n    ".join(CANDIDATES) + "\n"
        )
        sys.exit(2)
    if not any(a == "--root" or a.startswith("--root=") for a in sys.argv[1:]):
        sys.argv[1:1] = ["--root", ROOT]
    sys.argv[0] = tool
    runpy.run_path(tool, run_name="__main__")
