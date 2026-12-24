#!/usr/bin/env python3
"""kg-dangling-edges.py -- every `uses` edge in the folio KG has a target (bean qou-8089).

Each content block has a generated `<block>.jsonld` node. A block may also depend
on a chapter, appendix or section (`chap:`, `app:`, `sec:`). Those labels are
declared in the chapter manifests (`<chapter>/<chapter>.ts`), which have no node
of their own, so a walk that only reads nodes reports such an edge as dangling
although it resolves. This walker reads both: the nodes for block labels, the
manifests for chapter and section labels.

What is left is a real defect: an edge to a label that was renamed or retired.

Usage: python3 scripts/kg-dangling-edges.py [--root DIR]
Exit:  0 every edge has a target; 1 dangling edges, listed; 2 nothing to read.
"""
from __future__ import annotations

import argparse
import json
import re
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parents[1]
# A structural label in a manifest: the only labels that have no node.
MANIFEST_LABEL = re.compile(r"""\blabel:\s*["'](?P<label>(?:chap|app|sec):[^"']+)["']""")


def slug(label: str) -> str:
    """The node-id segment of a label, as the platform's mintNodeId writes it."""
    return label.replace(":", "-")


def manifest_ids(folio: Path) -> set[str]:
    """Ids for the chapter and section labels declared in every chapter manifest."""
    out: set[str] = set()
    for paper in sorted(p for p in folio.iterdir() if p.is_dir()):
        for chapter in sorted(p for p in paper.iterdir() if p.is_dir()):
            manifest = chapter / f"{chapter.name}.ts"
            if manifest.is_file():
                for m in MANIFEST_LABEL.finditer(manifest.read_text(encoding="utf-8")):
                    out.add(f"papers/{paper.name}/blocks/{slug(m['label'])}")
    return out


def walk(folio: Path) -> tuple[set[str], list[tuple[str, str]]]:
    """(node ids, [(file, target id)]) over every block node under `folio`."""
    ids: set[str] = set()
    edges: list[tuple[str, str]] = []
    for path in sorted(folio.rglob("*.jsonld")):
        node = json.loads(path.read_text(encoding="utf-8"))
        ids.add(node["@id"])
        uses = node.get("uses", [])
        for target in [uses] if isinstance(uses, (str, dict)) else uses:
            edges.append((str(path.relative_to(folio.parent)),
                          target["@id"] if isinstance(target, dict) else target))
    return ids, edges


def dangling(folio: Path) -> tuple[int, int, list[tuple[str, str]]]:
    ids, edges = walk(folio)
    known = ids | manifest_ids(folio)
    return len(ids), len(edges), [e for e in edges if e[1] not in known]


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--root", type=Path, default=REPO, help="checkout root (holds folio/)")
    folio = ap.parse_args().root.resolve() / "folio"
    if not folio.is_dir():
        print(f"kg-dangling-edges: no {folio}", file=sys.stderr)
        return 2
    n_nodes, n_edges, bad = dangling(folio)
    if not n_nodes:
        print(f"kg-dangling-edges: no .jsonld nodes under {folio}", file=sys.stderr)
        return 2
    for path, target in bad:
        print(f"DANGLING {path} -> {target}")
    print(f"kg-dangling-edges: {n_nodes} nodes, {n_edges} uses edges, {len(bad)} dangling")
    return 1 if bad else 0


if __name__ == "__main__":
    raise SystemExit(main())
