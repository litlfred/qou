#!/usr/bin/env python3
"""block-qa-export — publish the per-block QA sidecars (`<block>.qa.json`) as QA records.

Owner, 2026-12-03: *"make sure the QA report shows the agentic reviews (e.g. narrative
proof <-> lean roundtrip, narrative stmt and narrative proof roundtrip), one voice, not
exposition, etc. ... also on interactive site for paper, make sure QA report for content
blocks are available"*.

The sidecars hold ~280k verdicts across ~3,600 content blocks, about a third of them
written by agent reviewers (proof <-> Lean equivalence, statement integrity, one voice,
Milnor exposition, devil's advocate). They are committed beside each block but were not
on the qa-reports branch, so neither the integrated QA page nor the paper site could show
them. This writer reads them (it never changes one) and writes, under
`test/results/block-qa/`:

  criteria/<criterion>.json   one QA record per criterion, `counts` in the shared
                              vocabulary (pass/warn/fail/unknown), split fresh vs stale
                              and agent vs script, for the integrated QA page
  blocks/<slug>.json          one record per block, for the site's per-block QA panel
  index.json                  label -> {slug, kind, status, counts, path} for lookup

FRESH means the latest verdict for that criterion carries a `field_hash` and is not marked
`[EXPIRED-...]`: it adjudicates the block as it was when reviewed. A stale verdict is shown
as `unknown` in `counts`, never as its old result, so an expired pass never reads green.
Per-block files and the index carry `verdicts`, not `counts`, so the integrated QA page
counts each verdict once (from criteria/), not twice. Per-block files carry no commit sha (the index does), so an unchanged block writes a
byte-identical file and the qa-reports branch stores it once. Notes are kept only for
non-pass verdicts.

Format: schema `qou-block-qa/v1`; documented in docs/qa/block-qa-format.md.

    python3 scripts/block-qa-export.py               # write test/results/block-qa/
    python3 scripts/block-qa-export.py --summary     # print the per-criterion table only
"""
from __future__ import annotations

import argparse
import collections
import hashlib
import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "test" / "results" / "block-qa"
ORDER = {"fail": 0, "warn": 1, "unknown": 2, "pass": 3, "n/a": 4}

# Criterion families shown as groups on the QA page and in the site panel.
FAMILIES = [
    ("proof-lean", "Narrative proof <-> Lean", r"^(proof-narrative-lean-equiv|proof-statement-integrity|da-lean-narrative-divergence|lean-)"),
    ("proof-integrity", "Proof integrity", r"^proof-"),
    ("statement", "Statement and proof wall", r"^(wall-side-|voice-statement-|clarity-)"),
    ("one-voice", "One voice", r"^(voice-|trap-)"),
    ("exposition", "Exposition (Milnor)", r"^(expo-|milnor-)"),
    ("q-usage", "q usage", r"^q-usage-"),
    ("glossary", "Glossary and Lean links", r"^glossary-"),
    ("other", "Other", r"."),
]


def family(crit: str) -> str:
    return next(fid for fid, _, rx in FAMILIES if re.search(rx, crit))


def slug(label: str) -> str:
    return re.sub(r"[^A-Za-z0-9._-]+", "-", label).strip("-")


def latest(entries: list) -> dict | None:
    return entries[-1] if entries else None


_HASHES: dict = {}


def _h(path) -> str | None:
    """sha256[:12] of a file, cached; None when the file does not exist."""
    if path not in _HASHES:
        try:
            _HASHES[path] = hashlib.sha256(Path(path).read_bytes()).hexdigest()[:12]
        except OSError:
            _HASHES[path] = None
    return _HASHES[path]


def is_fresh(e: dict, base: Path | None = None) -> bool:
    """A verdict is fresh when it carries a `field_hash`, is not `[EXPIRED-...]`
    and, for an agent or human verdict, the hashes it recorded still match the
    files on disk: the `.md`; the sibling `.lean` when there is one, else the
    library file named by `lean_path`; and, when both were recorded, the
    library file as `lean_ref`. Script verdicts are recomputed by qa-sweep, so
    only the first two conditions apply to them. Before 2026-12-11 the hash
    comparison was missing, so a verdict on an edited block read as fresh."""
    fh = e.get("field_hash")
    if not fh or str(e.get("notes", "")).startswith("[EXPIRED"):
        return False
    if base is None or (e.get("reviewer") or {}).get("kind") not in ("agent", "human"):
        return True
    if fh.get("md") and fh["md"] != _h(Path(f"{base}.md")):
        return False
    sib = Path(f"{base}.lean")
    if fh.get("lean"):
        if sib.exists():
            live = _h(sib)
        elif fh.get("lean_path"):
            live = _h(ROOT / fh["lean_path"])
        else:
            live = fh["lean"]
        if fh["lean"] != live:
            return False
    if fh.get("lean_ref") and fh.get("lean_path") and fh["lean_ref"] != _h(ROOT / fh["lean_path"]):
        return False
    return True


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("--summary", action="store_true")
    a = ap.parse_args()
    files = subprocess.run(["git", "ls-files", "folio/**/*.qa.json"], cwd=ROOT,
                           capture_output=True, text=True, check=True).stdout.split()
    sha = subprocess.run(["git", "rev-parse", "HEAD"], cwd=ROOT, capture_output=True, text=True).stdout.strip()
    crit = collections.defaultdict(lambda: collections.Counter())
    index, blocks = {}, {}
    for f in files:
        try:
            d = json.load(open(ROOT / f, encoding="utf-8"))
        except (OSError, json.JSONDecodeError):
            continue
        label = d.get("label") or f
        rows, bc = {}, collections.Counter()
        for c, entries in (d.get("criteria") or {}).items():
            e = latest(entries)
            if not e:
                continue
            res = e.get("result", "unknown")
            fresh = is_fresh(e, ROOT / f[: -len(".qa.json")])
            rev = (e.get("reviewer") or {}).get("kind", "unknown")
            shown = res if fresh else "unknown"
            crit[c][shown] += 1
            crit[c][f"{rev}:{shown}"] += 1
            crit[c]["stale"] += not fresh
            bc[shown] += 1
            rows[c] = {"family": family(c), "result": res, "fresh": fresh, "reviewer": rev,
                       "reviewed_at": (e.get("reviewed_at") or "")[:10]}
            if res not in ("pass", "n/a") or rev == "agent":
                rows[c]["reviewer_id"] = (e.get("reviewer") or {}).get("id")
            if res not in ("pass", "n/a"):
                rows[c]["notes"] = str(e.get("notes", ""))[:400]
        live = [r["result"] for r in rows.values() if r["fresh"] and r["result"] != "n/a"]
        status = min(live, key=lambda r: ORDER.get(r, 2)) if live else "unknown"
        s = slug(label)
        paths = d.get("paths") or {}
        index[label] = {"slug": s, "kind": d.get("kind"), "status": status,
                        "verdicts": dict(bc), "md": paths.get("md")}
        blocks[s] = {"$schema": "qou-block-qa/v1", "label": label, "kind": d.get("kind"),
                     "paths": paths, "status": status, "verdicts": dict(bc),
                     "criteria": dict(sorted(rows.items(), key=lambda kv: (kv[1]["family"], kv[0])))}
    # Glossary coverage (scripts/glossary-coverage-qa.py) is computed from the
    # source, not kept in a sidecar, so it is always fresh. Advisory.
    gpath = ROOT / "test" / "results" / "glossary-coverage" / "blocks.json"
    if gpath.exists():
        gc = "glossary-term-coverage"
        for label, g in json.load(open(gpath, encoding="utf-8")).get("blocks", {}).items():
            b = blocks.get(slug(label))
            if b is None:
                continue
            res = g["result"]
            row = {"family": "glossary", "result": res, "fresh": True, "reviewer": "script"}
            if res not in ("pass", "n/a"):
                row["notes"] = ("no glossary entry or no Lean link: " + ", ".join(g["gaps"]))[:400]
            b["criteria"][gc] = row
            if res != "n/a":
                crit[gc][res] += 1
                crit[gc][f"script:{res}"] += 1
                b["verdicts"][res] = b["verdicts"].get(res, 0) + 1
                index[label]["verdicts"] = b["verdicts"]
    if a.summary:
        print(f"{'criterion':<44} {'fam':<16} pass  warn  fail  unkn(stale)  agent")
        for c, n in sorted(crit.items(), key=lambda kv: family(kv[0])):
            ag = sum(v for k, v in n.items() if k.startswith("agent:"))
            print(f"{c:<44} {family(c):<16} {n['pass']:5d} {n['warn']:5d} {n['fail']:5d} {n['unknown']:6d}({n['stale']})  {ag}")
        return 0
    (OUT / "criteria").mkdir(parents=True, exist_ok=True)
    (OUT / "blocks").mkdir(parents=True, exist_ok=True)
    for c, n in crit.items():
        counts = {k: n[k] for k in ("pass", "warn", "fail", "unknown") if n[k]}
        rec = {"$schema": "qou-block-qa-criterion/v1", "criterion": c, "family": family(c),
               "commit": sha, "counts": counts, "stale": n["stale"],
               "by_reviewer": {k: v for k, v in n.items() if ":" in k}}
        (OUT / "criteria" / f"{slug(c)}.json").write_text(json.dumps(rec, indent=1) + "\n")
    for s, rec in blocks.items():
        (OUT / "blocks" / f"{s}.json").write_text(json.dumps(rec, ensure_ascii=False, separators=(",", ":")) + "\n")
    (OUT / "index.json").write_text(json.dumps({"$schema": "qou-block-qa-index/v1", "commit": sha,
                                                 "families": {fid: title for fid, title, _ in FAMILIES},
                                                 "blocks": index}, ensure_ascii=False) + "\n")
    print(f"block-qa-export: {len(blocks)} blocks, {len(crit)} criteria -> {OUT.relative_to(ROOT)}/")
    return 0


if __name__ == "__main__":
    sys.exit(main())
