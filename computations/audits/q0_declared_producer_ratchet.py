#!/usr/bin/env python3
"""q0_declared_producer_ratchet.py — producers that write a witness must DECLARE
their q0 anchor; the number that do not only falls.

Bean qou-po7i. With QOU_Q0_ANCHOR unset, `q_parameter` picks the anchor by the
stem of `sys.argv[0]`, and `WitnessBuilder` stamps `q0Anchor` only for a stem the
manifest lists. A producer that is in neither list nor stamps its own witness
records no anchor, so a re-run under a different driver can move its numbers by
the 11.5 ppb muon/proton gap with nothing saying why.

A producer counts as DECLARED when either
  * its stem is under `ideal_muon` or `physical_proton` in
    computations/q0_anchor_manifest.json (an `ambiguous` entry is discarded by
    the builder, so it does not count), or
  * its source writes `q0Anchor` itself (producer-side stamp: `independent`,
    `comparison`, or a pin).

A producer is a `.py` under computations/ (outside _deprecated/ and fsh-guts/,
not a test_*.py) that writes a witness: it builds a WitnessBuilder, calls
wrap_legacy / atomic_write_json, or writes a `*.witness.json` with write_text
or json.dump.

    --check     print NEW <path> for every undeclared producer not in the
                baseline; exit 1 if any (strict ratchet)
    --update    rewrite the baseline to the current undeclared set, refusing
                to add a path (it only drains)
    --report    counts by directory
    --selftest

Migrating: declare on evidence, never by guess (qou-po7i "Do not bulk-backfill").
A `physical_proton` entry changes no value (q_parameter tests only `ideal_muon`
membership); an `ideal_muon` entry DOES move values and needs its own review.
"""
from __future__ import annotations

import argparse
import json
import re
import sys
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
COMP = ROOT / "computations"
MANIFEST = COMP / "q0_anchor_manifest.json"
BASELINE = COMP / "q0-undeclared-producers-baseline.json"
SKIP = {"_deprecated", "fsh-guts", "__pycache__", "node_modules"}

_WRITES = re.compile(r"WitnessBuilder\(|wrap_legacy\(|atomic_write_json\(")
# a literal `q0Anchor` key, or a helper that writes one: q0_comparison()
# for a cross-anchor probe, q0_stamped() for a hand-rolled payload (proton or
# independent, qou_substrate.witness). q0_stamped was invisible to this regex
# until 2026-12-27 and 46 self-stamped producers were reported NEW.
_STAMP = re.compile(r"""["']q0Anchor["']|\bq0_comparison\(|\bq0_stamped\(""")


def writes_witness(src: str) -> bool:
    if _WRITES.search(src):
        return True
    return ".witness.json" in src and ("write_text" in src or "json.dump(" in src)


def declared_stems() -> set[str]:
    m = json.loads(MANIFEST.read_text())
    return set(m.get("ideal_muon", [])) | set(m.get("physical_proton", []))


def undeclared(root: Path = ROOT) -> list[str]:
    decl = declared_stems()
    out = []
    for p in sorted((root / "computations").rglob("*.py")):
        rel = p.relative_to(root)
        if SKIP & set(rel.parts) or p.name.startswith("test_"):
            continue
        src = p.read_text(errors="ignore")
        if not writes_witness(src) or p.stem in decl or _STAMP.search(src):
            continue
        out.append(rel.as_posix())
    return out


def load_baseline() -> set[str]:
    if not BASELINE.exists():
        return set()
    return set(json.loads(BASELINE.read_text()).get("files", []))


def selftest() -> int:
    assert writes_witness('wb = WitnessBuilder("x")')
    assert writes_witness('(HERE / "a.witness.json").write_text(json.dumps(o))')
    assert not writes_witness('json.load(open("a.witness.json"))')
    assert _STAMP.search('w.save({"q0Anchor": "independent"})')
    assert not _STAMP.search("# q0Anchor in a comment without quotes")
    assert _STAMP.search("stamp = q0_comparison(values, reason)")
    print("selftest ok")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--check", action="store_true")
    ap.add_argument("--update", action="store_true")
    ap.add_argument("--report", action="store_true")
    ap.add_argument("--selftest", action="store_true")
    a = ap.parse_args()
    if a.selftest:
        return selftest()
    now = undeclared()
    base = load_baseline()
    new = [p for p in now if p not in base]
    if a.update:
        if new and BASELINE.exists():
            print(f"refusing: {len(new)} undeclared producer(s) are not in the baseline; "
                  "declare them instead (the baseline only drains)")
            for p in new:
                print(f"  NEW {p}")
            return 1
        BASELINE.write_text(json.dumps(
            {"_doc": "Producers that write a witness but declare no q0 anchor "
                     "(computations/audits/q0_declared_producer_ratchet.py, bean qou-po7i). "
                     "Only drains.", "files": now}, indent=1) + "\n")
        print(f"baseline: {len(now)} undeclared ({len(base - set(now))} drained)")
        return 0
    if a.report:
        c = Counter(str(Path(p).parent) for p in now)
        print(f"undeclared producers: {len(now)} (baseline {len(base)})")
        for d, n in c.most_common():
            print(f"  {n:5d}  {d}")
        return 0
    for p in new:
        print(f"NEW {p}  undeclared-q0-anchor")
    drained = len(base - set(now))
    print(f"q0-declared: {len(now)} undeclared, baseline {len(base)}, "
          f"{len(new)} new, {drained} drained")
    if new:
        print("Declare each NEW producer: list its stem under physical_proton / ideal_muon in "
              "computations/q0_anchor_manifest.json (from the evidence of its witness), or stamp "
              "q0Anchor in its save(). Never grow the baseline. Bean qou-po7i.")
    return 1 if (a.check and new) else 0


if __name__ == "__main__":
    sys.exit(main())
