#!/usr/bin/env python3
"""
Flag QA sidecar verdicts whose stated evidence is an artifact of the reviewer's
environment rather than a fact about this repository.

Why this exists
---------------
Twice now, a ``qa-agent-drain`` batch has compiled content-block Lean siblings
*without a built import cone* and recorded the resulting toolchain errors as
substantive QA failures:

  * 2026-06-22, ``proof-*`` axis -- measured ~76-86% false-positive, drained in
    PR #2775 (``docs/audits/2026-06-25-proof-qa-reaudit-false-positives.md``).
  * 2026-07-07, ``da-*`` axis -- 887 entries across 258 blocks asserting the
    sibling "fails to compile" (bean ``qou-zkia``).

The first was corrected as *data*. Nothing stopped the second, because nothing
in the pipeline distinguishes "the Lean is wrong" from "the reviewer could not
build it". This gate is that distinction, and it is deterministic: it never
compiles anything, it only reads what the verdict itself recorded.

Three signatures, each of which is definitionally not evidence about this repo:

  ``foreign-path``   the evidence cites an absolute path outside the repo
                     (``/Users/...``, ``/home/<someone>/...``). A build error
                     naming another machine's checkout says nothing here.
  ``missing-olean``  ``object file '...' does not exist`` -- the dependency cone
                     was not built. This is the reviewer's environment.
  ``extractor-parse`` ``unexpected token 'section'; expected 'lemma'`` and kin --
                     usually a *statement-extractor* parse error: the extractor
                     expected a ``lemma`` and met something else, and the file
                     itself was never elaborated.

**The third signature is the weak one, and it is weak in a way that matters.**
The same message is what Lean itself emits for a genuine authoring defect --
a docstring attached to ``noncomputable section`` instead of to a declaration,
which really does fail the file. `local-q-zeta-function.lean` was exactly that
case. So an ``extractor-parse`` hit is a *question*, not a verdict, and must be
settled by compiling the file. The companion drain
(``scripts/reaudit-da-compile-claims.py``) only acts on a hit when the sibling
actually compiles, which is what keeps this signature from clearing a real
failure.

A hit is not proof the verdict is wrong -- the block may well be defective for
other reasons. It is proof the *stated ground* is unusable, which is what makes
the verdict unreviewable and is exactly the state that should never reach a
reader as a live ``fail``.

Usage
-----
  python3 scripts/qa-evidence-provenance-gate.py [--strict] [--json OUT]

Exits 1 under ``--strict`` if any live (latest, non-``n/a``) verdict rests on
one of these signatures.
"""
from __future__ import annotations

import argparse
import glob
import json
import os
import re
import sys
from collections import Counter

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(REPO, "scripts", "lib"))
import block_qa_store  # noqa: E402
from pathlib import Path  # noqa: E402


def _records(pattern: str | None) -> list[tuple[str, dict | None]]:
    """(id, record) to scan. No pattern: every block's QA record from the
    attestation store plus derived report (story C4; the in-tree sidecars are
    leaving main), id `<block>.qa.json` as before. A pattern: those files."""
    if pattern is None:
        return [(f"{br}.qa.json", rec) for br, rec in block_qa_store.iter_blocks("folio", Path(REPO))]
    out: list[tuple[str, dict | None]] = []
    for path in sorted(glob.glob(pattern, recursive=True)):
        try:
            with open(path) as fh:
                out.append((os.path.relpath(path, REPO), json.load(fh)))
        except (OSError, json.JSONDecodeError):
            out.append((os.path.relpath(path, REPO), None))
    return out

SIGNATURES: list[tuple[str, re.Pattern[str], str]] = [
    (
        "foreign-path",
        re.compile(r"/(?:Users|home)/[A-Za-z0-9._-]+/[^\s'\"]*"),
        "evidence cites an absolute path outside this repository",
    ),
    (
        "missing-olean",
        re.compile(r"object file\b[^\n]*does not exist", re.I),
        "the dependency cone was not built when the verdict was recorded",
    ),
    (
        "extractor-parse",
        re.compile(r"unexpected token '[^']+'; expected '(?:lemma|theorem|def)'", re.I),
        "a statement-extractor parse error, not a compile of the file",
    ),
]

# A path inside the repo tree is normal evidence, not a foreign path.
INTERNAL = re.compile(r"/(?:Users|home)/[A-Za-z0-9._-]+/(?:qou|space_cats)")


def classify(entry: dict) -> list[tuple[str, str]]:
    """Return (signature, matched-text) for each provenance defect in `entry`."""
    blob = " ".join(
        str(entry.get(k, "")) for k in ("notes", "evidence", "detail", "message")
    )
    if not blob.strip():
        return []
    hits = []
    for name, pat, _why in SIGNATURES:
        m = pat.search(blob)
        if not m:
            continue
        if name == "foreign-path":
            # Only flag when the path is genuinely elsewhere. A repo-relative
            # path, or one under a checkout of this project, is fine evidence.
            frag = m.group(0)
            if not INTERNAL.search(frag):
                continue
        hits.append((name, m.group(0)[:120]))
    return hits


def run_selftest() -> int:
    import tempfile
    with tempfile.TemporaryDirectory() as td:
        empty_rc = _scan(os.path.join(td, "missing/**/*.qa.json"), strict=True, json_out=None, quiet=True)
        if empty_rc != 2:
            print(f"SELFTEST FAIL: empty glob returned {empty_rc}, expected 2", file=sys.stderr)
            return 1

        clean_p = os.path.join(td, "clean.qa.json")
        with open(clean_p, "w") as fh:
            json.dump(
                {"criteria": {"wall-side-proof": [{"field_hash": {"lean": "abc"}, "result": "pass", "notes": "ok"}]}},
                fh,
            )
        if _scan(os.path.join(td, "*.qa.json"), strict=True, json_out=None, quiet=True) != 0:
            print("SELFTEST FAIL: clean sidecar failed --strict", file=sys.stderr)
            return 1

        bad_p = os.path.join(td, "bad.qa.json")
        with open(bad_p, "w") as fh:
            json.dump(
                {
                    "criteria": {
                        "wall-side-proof": [
                            {
                                "field_hash": {"lean": "def"},
                                "result": "fail",
                                "evidence": "object file '/Users/alice/qou/.lake/foo.olean' does not exist",
                            }
                        ]
                    }
                },
                fh,
            )
        if _scan(os.path.join(td, "*.qa.json"), strict=True, json_out=None, quiet=True) != 1:
            print("SELFTEST FAIL: missing-olean live fail did not exit 1", file=sys.stderr)
            return 1
    print("SELFTEST PASS")
    return 0


def _scan(pattern: str | None, strict: bool, json_out: str | None, quiet: bool = False) -> int:
    matched_paths = _records(pattern)
    if not matched_paths:
        if not quiet:
            print(
                f"ERROR: qa-evidence-provenance-gate matched 0 sidecars for {pattern!r} "
                f"(refusing silent vacuous pass).",
                file=sys.stderr,
            )
        return 2

    findings: list[dict] = []
    by_sig: Counter = Counter()
    by_criterion: Counter = Counter()
    live = 0
    blocks: set[str] = set()
    unresolvable = 0

    for rel, sidecar in matched_paths:
        if sidecar is None:
            continue
        for crit, entries in (sidecar.get("criteria") or {}).items():
            if not isinstance(entries, list) or not entries:
                continue
            latest = entries[-1]
            if not latest.get("field_hash"):
                unresolvable += 1
                continue
            hits = classify(latest)
            if not hits:
                continue
            result = latest.get("result")
            is_live = result not in ("n/a", "pass")
            for sig, matched in hits:
                by_sig[sig] += 1
                by_criterion[crit] += 1
                blocks.add(rel)
                if is_live:
                    live += 1
                findings.append({
                    "sidecar": rel,
                    "criterion": crit,
                    "result": result,
                    "signature": sig,
                    "matched": matched,
                    "reviewer": (latest.get("reviewer") or {}).get("id"),
                    "reviewed_at": latest.get("reviewed_at"),
                    "live": is_live,
                })

    if not quiet:
        print(f"QA evidence-provenance gate — {len(findings)} finding(s) "
              f"across {len(blocks)} block(s) ({len(matched_paths)} scanned); {live} live")
        if unresolvable:
            print(f"  ({unresolvable} entr(y|ies) skipped: no field_hash, so no "
                  f"block version to attribute a defect to)")
        if by_sig:
            print("\nby signature:")
            for sig, n in by_sig.most_common():
                why = next(w for s, _p, w in SIGNATURES if s == sig)
                print(f"  {n:5d}  {sig:16s} {why}")
        if by_criterion:
            print("\nby criterion:")
            for crit, n in by_criterion.most_common(12):
                print(f"  {n:5d}  {crit}")

    if json_out:
        with open(json_out, "w") as fh:
            json.dump({"findings": findings,
                       "live": live,
                       "blocks": len(blocks)}, fh, indent=2)
            fh.write("\n")
        if not quiet:
            print(f"\nwrote {json_out}")

    if strict and live:
        if not quiet:
            print(f"\nFAIL: {live} live verdict(s) rest on evidence from the "
                  f"reviewer's environment rather than this repository.",
                  file=sys.stderr)
        return 1
    return 0


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--strict", action="store_true",
                    help="exit 1 if any live verdict rests on a flagged signature")
    ap.add_argument("--self-test", action="store_true",
                    help="run positive, negative, and empty-glob self-tests")
    ap.add_argument("--json", dest="json_out",
                    help="write the full finding list to this path")
    ap.add_argument("--glob", default=None)
    args = ap.parse_args()

    if args.self_test:
        return run_selftest()

    pattern = None if args.glob is None else os.path.join(REPO, args.glob)
    return _scan(pattern, strict=args.strict, json_out=args.json_out)


if __name__ == "__main__":
    raise SystemExit(main())
