#!/usr/bin/env python3
"""Audit `proof({ of: ... })` resolution, variant-key absence, and `proofs[]` reciprocity (`fwr11`).

Verifies across all content block `.ts` manifests under `folio/`:
1. Zero dead variant keys (`proofOf:` or `proves:`) appear on any block manifest.
2. Every `of: "<target>"` declared on a `proof` block carries a provable/conjecture
   prefix (`thm:`, `lem:`, `prop:`, `cor:`, `conj:`) and resolves to an existing
   statement block in `folio/`.
3. Every `of: "<target>"` is reciprocated by `<target>` listing the proof's label
   in its `proofs: [...]` array (so navigation/export and reverse links agree).

Usage:
  python3 scripts/proof-of-reciprocity-audit.py [--check] [--json]
"""

from __future__ import annotations

import argparse
import json
from pathlib import Path
import re
import sys

LABEL_RE = re.compile(r'(?:^|[{,\s])label\s*:\s*["\']([^"\']+)["\']', re.M)
KIND_BUILDER_RE = re.compile(
    r"export\s+default\s+(definition|theorem|lemma|proposition|corollary|conjecture|proof|remark|example|prose|table|figure|diagram|algorithm|equation|simulator)\s*\("
)
OF_RE = re.compile(r'^\s*of\s*:\s*["\']([^"\']+)["\']', re.M)
DEAD_KEY_RE = re.compile(r"^\s*(proofOf|proves)\s*:", re.M)
PROOFS_RE = re.compile(r"(?:^|[{,\s])proofs\s*:\s*\[([^\]]*)\]", re.M | re.S)
PROVABLE_KINDS = {"theorem", "lemma", "proposition", "corollary", "conjecture"}


def strip_author_notes(src: str) -> str:
    idx = src.find("authorNotes:")
    if idx == -1:
        return src
    bracket = src.find("[", idx)
    if bracket == -1:
        return src
    depth = 0
    in_str: str | None = None
    i = bracket
    while i < len(src):
        ch = src[i]
        if in_str:
            if ch == "\\":
                i += 2
                continue
            if ch == in_str:
                in_str = None
        else:
            if ch in ('"', "'", "`"):
                in_str = ch
            elif ch == "[":
                depth += 1
            elif ch == "]":
                depth -= 1
                if depth == 0:
                    return src[:idx] + src[i + 1 :]
        i += 1
    return src


def scan_folio(folio_root: Path) -> dict:
    blocks: dict[str, dict] = {}
    dead_keys: list[dict] = []

    for ts_path in sorted(folio_root.rglob("*.ts")):
        if any(p in ts_path.parts for p in ("pipeline", "schema", ".lake", "node_modules")):
            continue
        raw = ts_path.read_text(encoding="utf-8", errors="replace")
        cleaned = strip_author_notes(raw)
        m_kind = KIND_BUILDER_RE.search(cleaned)
        m_lbl = LABEL_RE.search(cleaned)
        if not m_kind or not m_lbl:
            continue
        kind = m_kind.group(1)
        label = m_lbl.group(1)
        rel = ts_path.relative_to(folio_root.parent).as_posix()

        for m_dk in DEAD_KEY_RE.finditer(cleaned):
            dead_keys.append({"file": rel, "label": label, "key": m_dk.group(1)})

        m_of = OF_RE.search(cleaned)
        m_proofs = PROOFS_RE.search(cleaned)
        proofs = re.findall(r'["\']([^"\']+)["\']', m_proofs.group(1)) if m_proofs else []

        blocks[label] = {
            "file": rel,
            "kind": kind,
            "of": m_of.group(1) if m_of else None,
            "proofs": proofs,
        }

    unresolved_of: list[dict] = []
    wrong_target_kind: list[dict] = []
    unreciprocated_of: list[dict] = []
    checked_of = 0

    for label, info in sorted(blocks.items()):
        target = info["of"]
        if not target:
            continue
        checked_of += 1
        t_info = blocks.get(target)
        if t_info is None:
            unresolved_of.append({"proof": label, "file": info["file"], "of": target})
            continue
        if t_info["kind"] not in PROVABLE_KINDS:
            wrong_target_kind.append(
                {
                    "proof": label,
                    "file": info["file"],
                    "of": target,
                    "target_kind": t_info["kind"],
                }
            )
        if label not in t_info["proofs"]:
            unreciprocated_of.append(
                {
                    "proof": label,
                    "proof_file": info["file"],
                    "parent": target,
                    "parent_file": t_info["file"],
                    "parent_proofs": t_info["proofs"],
                }
            )

    return {
        "scanned_blocks": len(blocks),
        "proofs_with_of": checked_of,
        "dead_variant_keys": dead_keys,
        "unresolved_of": unresolved_of,
        "wrong_target_kind": wrong_target_kind,
        "unreciprocated_of": unreciprocated_of,
    }


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--check", action="store_true", help="Exit 1 on any defect")
    ap.add_argument("--json", action="store_true", help="Emit JSON report")
    ap.add_argument("--root", default=None, help="Repository root")
    args = ap.parse_args()

    repo = Path(args.root).resolve() if args.root else Path(__file__).resolve().parents[1]
    report = scan_folio(repo / "folio")
    defects = (
        len(report["dead_variant_keys"])
        + len(report["unresolved_of"])
        + len(report["wrong_target_kind"])
        + len(report["unreciprocated_of"])
    )

    if args.json:
        print(json.dumps(report, indent=2))
    else:
        print(
            f"proof-of-reciprocity-audit: scanned {report['scanned_blocks']} block(s), "
            f"{report['proofs_with_of']} `of:` declaration(s), {defects} defect(s)"
        )
        for d in report["dead_variant_keys"]:
            print(f"  [DEAD-KEY] {d['file']} ({d['label']}): uses `{d['key']}:` instead of `of:`")
        for d in report["unresolved_of"]:
            print(f"  [UNRESOLVED] {d['file']} ({d['proof']}): of='{d['of']}' does not exist")
        for d in report["wrong_target_kind"]:
            print(
                f"  [TARGET-KIND] {d['file']} ({d['proof']}): of='{d['of']}' has kind '{d['target_kind']}'"
            )
        for d in report["unreciprocated_of"]:
            print(
                f"  [UNRECIPROCATED] {d['proof']} ({d['proof_file']}) -> "
                f"{d['parent']} ({d['parent_file']}) has proofs={d['parent_proofs']}"
            )

    if args.check and defects > 0:
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
