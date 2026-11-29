#!/usr/bin/env python3
"""Write a source's errata into its reference node, from what the folio already says.

Owner ruling 2026-11-28 (docs/coordination/owner-rulings.md): when the corpus
quotes a source that contains a mistake, the mistake is recorded with its
nature and the reason qou deviates from the printed text, and this may live in
the bibliographic / provenance data. The folio is where each correction is
made and explained; this script copies those records into the `errata` array
of `folio/references/<key>.json`, so the reference node carries them too and
cannot drift from the folio (`--check` fails when it has).

Two sources of erratum records are read:

* `--list <errata-list.md>`: an errata chapter whose entries are lines
  ``E<n>[ *(suspected)*]. [<locator>](#<anchor>): <text>``.
* `--blocks <folio-dir>`: every block `.md` under the directory with an
  ``*Editorial note.*`` / ``*Editorial notes.*`` paragraph; lettered notes
  ``(a) … (b) …`` become one record each.

The item shape matches the one first used for
`garoufalidis-gu-marino2023peacock.json` (qou#10142): id, found, foundBy,
location {item, anchor or block, sourceFile}, nature (``typographical``,
``gap`` or ``mathematical``), status (``corrected``, or ``suspected`` when the
printed text is kept and the question is put to the author), description
(what is printed, what qou has instead, and why, as the folio states it),
usedIn, reportedToAuthors. A hand-written item there splits the description
into asPrinted / qouUses / reason; a generated one keeps the folio's sentence
whole rather than guess where to cut it. `errataSource` records where the items
came from, and one ``ERRATA (...)`` sentence in `note` carries the count into
references.bib.

Usage:
  scripts/sync-reference-errata.py <key> (--list F | --blocks D) [--check]
"""
from __future__ import annotations

import argparse
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LIST_RE = re.compile(
    r"^(E[0-9][0-9.]*?)( \*\((?:suspected|settled)\)\*)?\. \[(.+?)\]\(#([^)]+)\): (.+)$"
)
KEPT_RE = re.compile(r"kept (as printed|verbatim)|put to the author|appears to need", re.I)


FOUND = "2026-11-28"
FOUND_BY = "agent, folio restoration from the source (scripts/sync-reference-errata.py)"


def item(eid: str, status: str, nature: str, location: dict, text: str) -> dict:
    return {
        "id": eid,
        "found": FOUND,
        "foundBy": FOUND_BY,
        "location": location,
        "nature": nature,
        "status": status,
        "description": text,
        "usedIn": [location["sourceFile"]],
        "reportedToAuthors": status in ("suspected", "settled"),
    }


def kind_of(text: str) -> str:
    if text.startswith("Typographical"):
        return "typographical"
    if text.startswith("Gap"):
        return "gap"
    return "mathematical"


def from_list(path: Path) -> list[dict]:
    out, seen = [], set()
    for line in path.read_text().splitlines():
        m = LIST_RE.match(line)
        if not m:
            continue
        eid, mark, locator, anchor, text = m.groups()
        if eid in seen:  # a duplicated line in the list is not a second erratum
            continue
        seen.add(eid)
        out.append(item(eid, "settled" if mark and "settled" in mark else "suspected" if mark else "corrected", kind_of(text),
                        {"item": locator, "anchor": anchor,
                         "sourceFile": str(path.relative_to(ROOT))}, text))
    return out


def block_label(md: Path) -> tuple[str | None, str | None]:
    ts = md.with_suffix(".ts")
    if not ts.exists():
        return None, None
    src = ts.read_text()
    lab = re.search(r'label:\s*"([^"]+)"', src)
    tit = re.search(r'title:\s*"([^"]+)"', src)
    return (lab.group(1) if lab else None, tit.group(1) if tit else None)


def from_blocks(root: Path) -> list[dict]:
    out = []
    for md in sorted(root.rglob("*.md")):
        body = md.read_text()
        m = re.search(r"\*Editorial notes?\.\*\s*(.+?)(?:\n\s*\n|\Z)", body, re.S)
        if not m:
            continue
        note = " ".join(m.group(1).split())
        parts = re.split(r"(?:^|\s)\(([a-z])\)\s", note)
        items = [(None, parts[0])] if len(parts) == 1 else list(zip(parts[1::2], parts[2::2]))
        label, title = block_label(md)
        stem = md.stem
        for letter, text in items:
            text = text.strip()
            kept = bool(KEPT_RE.search(text))
            out.append(item(stem + (f"-{letter}" if letter else ""),
                            "settled" if "Settled 2026-11-29" in text else "suspected" if kept else "corrected",
                            "mathematical" if kept else "typographical",
                            {"item": title or stem, "block": label,
                             "sourceFile": str(md.relative_to(ROOT))}, text))
    return out


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("key")
    g = ap.add_mutually_exclusive_group(required=True)
    g.add_argument("--list", type=Path)
    g.add_argument("--blocks", type=Path)
    ap.add_argument("--check", action="store_true")
    a = ap.parse_args()

    ref = ROOT / "folio" / "references" / f"{a.key}.json"
    node = json.loads(ref.read_text())
    if a.list:
        src = (ROOT / a.list).resolve()
        errata = from_list(src)
    else:
        src = (ROOT / a.blocks).resolve()
        errata = from_blocks(src)
    if not errata:
        print(f"no erratum records found in {src}", file=sys.stderr)
        return 1
    if len({e["id"] for e in errata}) != len(errata):
        print("duplicate erratum ids", file=sys.stderr)
        return 1
    # keep the found date of an item already recorded
    old = {e.get("id"): e for e in node.get("errata", []) if isinstance(e, dict)}
    for e in errata:
        if e["id"] in old and "found" in old[e["id"]]:
            e["found"] = old[e["id"]]["found"]
    nsusp = sum(e["status"] == "suspected" for e in errata)
    nset = sum(e["status"] == "settled" for e in errata)
    meta = {
        "rule": "owner ruling 2026-11-28, docs/coordination/owner-rulings.md",
        "source": str(src.relative_to(ROOT)),
        "generatedBy": "scripts/sync-reference-errata.py",
        "count": len(errata),
        "suspected": nsusp,
        "settled": nset,
    }
    parts = [f"{len(errata)} recorded"]
    if nset:
        parts.append(f"{nset} settled by the author's delegated ruling of 2026-11-29")
    if nsusp:
        parts.append(f"{nsusp} suspected and put to the author")
    sentence = (f"ERRATA ({', '.join(parts)}): "
                f"each deviation of qou from the printed text, with its nature and reason, "
                f"is listed in {meta['source']} and in the errata field of this entry.")
    note = re.sub(r"\s*ERRATA \(\d+ recorded.*?entry\.", "", node.get("note", "")).rstrip()
    note = (note + " " + sentence).strip()
    if a.check:
        if node.get("errata") != errata or node.get("errataSource") != meta or node.get("note") != note:
            print(f"{ref.relative_to(ROOT)}: errata out of date; re-run without --check", file=sys.stderr)
            return 1
        print(f"{ref.relative_to(ROOT)}: errata current ({len(errata)})")
        return 0
    node["errata"] = errata
    node["errataSource"] = meta
    node["note"] = note
    ref.write_text(json.dumps(node, ensure_ascii=False, indent=2) + "\n")
    print(f"{ref.relative_to(ROOT)}: wrote {len(errata)} errata ({nsusp} suspected)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
