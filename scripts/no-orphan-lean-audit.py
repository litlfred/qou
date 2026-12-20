#!/usr/bin/env python3
"""no-orphan-lean, report-only: a block `.lean` file with no `.ts` manifest beside it.

The rule is stated in folio-assistant-sci `content-validation.md` ("Every
`.lean` file MUST have a `.ts` manifest sibling — `.lean` files are NEVER
standalone, always part of a content triple") and enforced nowhere: in
cat-harness-tools `pipeline/validate.ts` it appears only in a comment. Story
TARGET T4 (bean qou-tzeg) asks for it report-only. This is that report.

Scope. Every tracked `.lean` under `folio/<paper>/`, except a paper's Lake
package (`folio/<paper>/lean/`), whose modules are library code, not block
siblings. Those are measured by `scripts/lean-root-coverage-audit.py`, which
answers a different question (is a module in the build root?). The 2026-10-04
ORPH inventory's `lean-not-built` and `lean-unlinked` rows are that other
question too, so they are not this audit's population.

It moves, edits and deletes nothing.

    python3 scripts/no-orphan-lean-audit.py              # list orphans, exit 0
    python3 scripts/no-orphan-lean-audit.py --check      # exit 1 on an orphan not in the baseline
    python3 scripts/no-orphan-lean-audit.py --write-baseline
    python3 scripts/no-orphan-lean-audit.py --self-test
"""
from __future__ import annotations

import argparse
import json
import pathlib
import subprocess
import sys
import tempfile

ROOT = pathlib.Path(__file__).resolve().parent.parent
BASELINE = ROOT / "scripts" / "no-orphan-lean-baseline.json"


def tracked_lean(root: pathlib.Path) -> list[str]:
    out = subprocess.run(
        ["git", "ls-files", "-z", "--", "folio/*.lean", "folio/**/*.lean"],
        cwd=root, capture_output=True, text=True, check=True).stdout
    return sorted({p for p in out.split("\0") if p})


def is_lake_package(path: str) -> bool:
    parts = path.split("/")
    # folio/<paper>/lean/...  is the paper's Lake package, not a block sibling.
    return len(parts) > 3 and parts[0] == "folio" and parts[2] == "lean"


def orphans(root: pathlib.Path, files: list[str]) -> list[str]:
    found = []
    for f in files:
        if is_lake_package(f) or "fsh-guts" in f.split("/"):
            continue
        if not (root / f).with_suffix(".ts").exists():
            found.append(f)
    return found


def self_test() -> int:
    with tempfile.TemporaryDirectory() as d:
        r = pathlib.Path(d)
        for rel in ["folio/p/ch/a.lean", "folio/p/ch/a.ts",      # triple: fine
                    "folio/p/ch/b.lean",                        # orphan
                    "folio/p/lean/QOU/C.lean"]:                 # Lake package: out of scope
            (r / rel).parent.mkdir(parents=True, exist_ok=True)
            (r / rel).write_text("")
        got = orphans(r, ["folio/p/ch/a.lean", "folio/p/ch/b.lean",
                          "folio/p/lean/QOU/C.lean"])
    ok = got == ["folio/p/ch/b.lean"]
    print(f"self-test: {'PASS' if ok else 'FAIL'} (got {got})")
    return 0 if ok else 1


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--check", action="store_true",
                    help="exit 1 when an orphan is not in the baseline")
    ap.add_argument("--write-baseline", action="store_true")
    ap.add_argument("--self-test", "--selftest", dest="self_test", action="store_true")
    ap.add_argument("--json", action="store_true", help="print the list as JSON")
    a = ap.parse_args()
    if a.self_test:
        return self_test()

    found = orphans(ROOT, tracked_lean(ROOT))
    if a.write_baseline:
        BASELINE.write_text(json.dumps(
            {"_comment": "Block .lean files with no .ts sibling, accepted as of "
                         "this baseline (bean qou-tzeg). It may only shrink.",
             "orphans": found}, indent=2) + "\n")
        print(f"wrote {BASELINE.relative_to(ROOT)}: {len(found)} orphan(s)")
        return 0
    if a.json:
        print(json.dumps(found, indent=2))
    else:
        print(f"no-orphan-lean: {len(found)} block .lean file(s) with no .ts sibling")
        for f in found:
            print(f"  {f}")

    if a.check:
        base = set(json.loads(BASELINE.read_text())["orphans"]) if BASELINE.exists() else set()
        new = [f for f in found if f not in base]
        gone = sorted(base - set(found))
        if gone:
            print(f"  {len(gone)} baseline entr(ies) resolved; shrink the baseline")
        if new:
            print(f"NEW orphan(s) not in the baseline: {len(new)}")
            for f in new:
                print(f"  NEW {f}")
            return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
