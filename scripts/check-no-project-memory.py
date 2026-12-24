#!/usr/bin/env python3
"""Check the no-project-memory pointers exist (owner ruling 2026-12-06).

Exits 1 if MEMORY.md is missing or lacks the rule, AGENTS.md does not point to
it, or the rulings ledger lacks the 2026-12-06 row. It cannot see the chat-app
store itself; that is why the rule is also pasted into Project settings.
"""
import pathlib, sys
root = pathlib.Path(__file__).resolve().parent.parent
bad = []
m = root / "MEMORY.md"
if not m.exists() or "DO NOT USE CHAT-APP PROJECT MEMORY" not in m.read_text():
    bad.append("MEMORY.md missing or without the rule")
if "MEMORY.md" not in (root / "AGENTS.md").read_text():
    bad.append("AGENTS.md does not point to MEMORY.md")
if "No project memory, again" not in (root / "docs/coordination/owner-rulings.md").read_text():
    bad.append("owner-rulings.md lacks the 2026-12-06 row")
for b in bad:
    print("FAIL:", b)
sys.exit(1 if bad else 0)
