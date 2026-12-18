#!/usr/bin/env python3
# polynomial_q_not_applicable: static diff check, emits no numeric physics.
"""Flag a PR whose computations/ producers changed but whose witnesses did not.

A witness records `scriptFile` (the producer that wrote it). If the diff
touches that producer and not the witness, the witness is self-stale after the
merge (scriptHash drift). This is the cheap, pre-merge half of
`staleness-gates.sh`, which only sees the drift once the code is on a tree.

Usage:  scripts/producer-witness-refresh-check.py [--base origin/main] [--strict]
Exit 0 always unless --strict (then 1 if any producer is stale).
Advisory by default because a comment- or docstring-only edit drifts the hash
without moving any number; diff the producer before re-running an expensive one.
"""
import json, subprocess, sys, pathlib

base = sys.argv[sys.argv.index("--base") + 1] if "--base" in sys.argv else "origin/main"
strict = "--strict" in sys.argv
root = pathlib.Path(subprocess.check_output(["git", "rev-parse", "--show-toplevel"], text=True).strip())
changed = set(subprocess.check_output(
    ["git", "diff", "--name-only", f"{base}...HEAD"], text=True, cwd=root).split())
producers = {c for c in changed if c.startswith("computations/") and c.endswith(".py")}
if not producers:
    print("producer-witness-refresh: no computations/*.py producer changed"); sys.exit(0)

by_script = {}
for w in (root / "computations").rglob("*.witness.json"):
    try:
        sf = json.loads(w.read_text()).get("scriptFile")
    except Exception:
        continue
    if sf:
        by_script.setdefault(pathlib.PurePosixPath(sf).name, []).append(w.relative_to(root).as_posix())

stale = []
for p in sorted(producers):
    ws = by_script.get(pathlib.PurePosixPath(p).name, [])
    missing = [w for w in ws if w not in changed]
    if missing:
        stale.append((p, missing))
for p, ws in stale:
    print(f"STALE  {p}: {len(ws)} witness(es) not refreshed, e.g. {ws[0]}")
print(f"producer-witness-refresh: {len(producers)} producer(s) changed, {len(stale)} with unrefreshed witnesses")
if stale:
    print("  re-run the producer, or diff it first: a comment-only edit drifts scriptHash without moving a number.")
sys.exit(1 if (stale and strict) else 0)
