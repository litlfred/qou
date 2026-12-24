#!/usr/bin/env python3
"""Flag QA sidecar criterion slots that carry contradictory agent verdicts.

The `<block>.qa.json` criterion arrays are append-only by design: entries
append, and the script-kind scanner candidates stay in place as provenance.
Nothing in `block-qa/v1` says which of two entries supersedes the other, so
when one agent records twice on the *same* source with *different* verdicts,
the record is ambiguous — a consumer reading the array gets `fail` from the
first element and `pass` from the last.

Agents do sometimes supersede correctly and say so, in `evidence` free text.
That is not machine-readable, which is exactly the problem this reports.

Three shapes, only one of which is a defect:

  CONTRADICTION  same reviewer.id, same NON-EMPTY field_hash.md,
                 differing `result` -> reported, exit 1
  REDUNDANT      same reviewer.id, same field_hash.md, same `result`
                 -> counted, advisory only
  RE-RECORD      same reviewer.id, DIFFERING field_hash.md
                 -> ignored: this is the prescribed fix-then-re-record, where
                    the later entry certifies the edited `.md`
  UNDETERMINED   entries carry no `field_hash.md` at all -> counted separately.
                 Two hash-less entries are NOT demonstrably on the same source,
                 so calling them contradictory would overstate what is known.

Reviewer ids come in two shapes and only one is suspicious on repeat:

  agent:<batch>  one batch, one pass over the block. A second entry from the
                 same batch means it recorded twice -> this is the finding.
  local/<skill>  a skill re-run across sessions. Entries accumulate as
                 legitimate history; a later verdict differing from an earlier
                 one is a re-audit, not an ambiguity. Reported separately and
                 never counted toward the exit code.

Usage:
    python3 scripts/qa-duplicate-verdict-check.py [path ...] [--json] [--all]

`--all` also lists the redundant and resolved slots. Bean qou-supr.

Supersession (added 2026-12-19). `block-qa/v1` does define which entry wins:
the platform's `newestFirst` (cat-harness-tools `pipeline/qa-utils.ts`) orders
a criterion's entries newest first by date, and on equal or missing dates the
EARLIER array position first; `list[0]` of that order is the effective
verdict. So a contradiction is only a defect when that rule picks the wrong
entry. Each contradictory agent-batch slot is now split three ways:

  STALE         no entry in the slot matches the block's PRESENT `.md` hash.
                Nothing in it is current; the criterion needs a re-audit, and
                choosing between the stale entries would decide nothing.
                Advisory.
  RESOLVED      the effective entry carries `notes`, or every contradicting
                entry is more than 5 s away from it (a deliberate later
                re-record). Advisory.
  DEFAULT_WINS  the effective entry carries no `notes` and a contradicting
                entry WITH notes was written within 5 s of it: the blanket
                default of a batch outranks its own considered finding. This
                is the shape the bean found, and the only one that exits 1.

Freshness here compares the `.md` hash only (12-character SHA-256 prefix of
the file bytes, as `hashFile` writes it); a criterion that also depends on
`.ts` or `.lean` can be stale in ways this script does not see, so STALE is a
lower bound.
"""
from __future__ import annotations

import hashlib
import json
import sys
from datetime import datetime
from collections import defaultdict
from pathlib import Path

CONTENT = Path("folio")
sys.path.insert(0, str(Path(__file__).resolve().parent / "lib"))
import block_qa_store  # noqa: E402


class _Record(type(Path())):
    """A block's composed QA record (store + derived report; story C4), named
    `<block>.qa.json` as the in-tree sidecar was, so the report reads the same."""

    doc: dict


def _records() -> list:
    out = []
    for br, doc in block_qa_store.iter_blocks(str(CONTENT)):
        r = _Record(f"{br}.qa.json")
        r.doc = doc
        out.append(r)
    return out


def slots(path: Path):
    """Yield (criterion, reviewer_id, entries) for every agent group in one sidecar."""
    doc = getattr(path, "doc", None)
    if doc is None:
        try:
            doc = json.loads(path.read_text(encoding="utf8"))
        except (OSError, json.JSONDecodeError):
            return
    for criterion, entries in (doc.get("criteria") or {}).items():
        if not isinstance(entries, list):
            continue
        by_id = defaultdict(list)
        for entry in entries:
            reviewer = entry.get("reviewer") or {}
            if reviewer.get("kind") != "agent":
                continue
            rid = reviewer.get("id")
            if rid:
                by_id[rid].append(entry)
        for rid, group in by_id.items():
            if len(group) > 1:
                yield criterion, rid, group


def _md_hash(path) -> str | None:
    """12-char SHA-256 prefix of the block's present `.md` (None if absent)."""
    md = Path(str(path)[: -len(".qa.json")] + ".md")
    try:
        return hashlib.sha256(md.read_bytes()).hexdigest()[:12]
    except OSError:
        return None


def _when(entry):
    raw = entry.get("reviewed_at")
    if not raw:
        return None
    try:
        return datetime.fromisoformat(raw.replace("Z", "+00:00"))
    except ValueError:
        return None


def effective(group):
    """The platform's `newestFirst(...)[0]`: newest date first, ties and
    missing dates broken by the EARLIER array position."""
    order = sorted(
        enumerate(group),
        key=lambda ie: (-(_when(ie[1]).timestamp()) if _when(ie[1]) else 0.0, ie[0]),
    )
    return order[0][1]


def supersession(group, present_md):
    """STALE / RESOLVED / DEFAULT_WINS for one contradictory slot."""
    if present_md is None or all(
        (e.get("field_hash") or {}).get("md") != present_md for e in group
    ):
        return "STALE"
    win = effective(group)
    if win.get("notes"):
        return "RESOLVED"
    t0 = _when(win)
    for e in group:
        if e is win or e.get("result") == win.get("result") or not e.get("notes"):
            continue
        t1 = _when(e)
        if t0 is None or t1 is None or abs((t1 - t0).total_seconds()) <= 5:
            return "DEFAULT_WINS"
    return "RESOLVED"


def classify(group):
    """CONTRADICTION / REDUNDANT / UNDETERMINED / None."""
    hashes = {(e.get("field_hash") or {}).get("md") for e in group}
    if hashes == {None}:
        return "UNDETERMINED"             # no hash: cannot tell if same source
    if len(hashes) > 1:
        return None                       # fix-then-re-record; the later one wins
    results = {e.get("result") for e in group}
    return "CONTRADICTION" if len(results) > 1 else "REDUNDANT"


def main(argv):
    show_all = "--all" in argv
    as_json = "--json" in argv
    targets = [a for a in argv if not a.startswith("--")]
    paths = (
        [Path(t) for t in targets]
        if targets
        else _records()
    )

    contradictions, redundant, undetermined, reaudits = [], [], [], []
    stale, resolved = [], []
    for path in paths:
        present_md = _md_hash(path)
        for criterion, rid, group in slots(path):
            kind = classify(group)
            if kind is None:
                continue
            row = {
                "file": str(path),
                "criterion": criterion,
                "reviewer": rid,
                "entries": len(group),
                "md_hash": (group[0].get("field_hash") or {}).get("md"),
                "results": [e.get("result") for e in group],
            }
            if kind == "REDUNDANT":
                redundant.append(row)
            elif kind == "UNDETERMINED":
                undetermined.append(row)
            elif rid.startswith("agent:"):
                state = supersession(group, present_md)
                row["supersession"] = state
                win = effective(group)
                row["effective"] = win.get("result")
                if state == "STALE":
                    stale.append(row)           # nothing current: re-audit
                elif state == "RESOLVED":
                    resolved.append(row)        # the platform rule picks the finding
                else:
                    contradictions.append(row)  # the un-noted default wins
            else:
                reaudits.append(row)            # skill re-run: legitimate history

    if as_json:
        json.dump(
            {
                "contradictions": contradictions,
                "stale": stale,
                "resolved": resolved,
                "reaudits": reaudits,
                "undetermined": undetermined,
                "redundant": redundant,
            },
            sys.stdout,
            indent=2,
        )
        print()
        return 1 if contradictions else 0

    for row in contradictions:
        print(f"{row['file']}")
        print(
            f"    {row['criterion']}  [{row['reviewer']}]  "
            f"{row['entries']} entries at md={row['md_hash']}  "
            f"results: {' vs '.join(str(r) for r in row['results'])}"
        )
    if show_all:
        for row in stale + resolved:
            print(f"{row['file']}")
            print(
                f"    {row['criterion']}  [{row['reviewer']}]  "
                f"{row['supersession'].lower()}; effective verdict {row['effective']}"
            )
        for row in redundant:
            print(f"{row['file']}")
            print(
                f"    {row['criterion']}  [{row['reviewer']}]  "
                f"{row['entries']} identical entries (redundant)"
            )

    print(
        f"\nsidecars scanned: {len(paths)}\n"
        f"  contradictory, un-noted default wins (exit 1): "
        f"{len(contradictions)}\n"
        f"  contradictory but STALE (no entry at the present .md; re-audit): "
        f"{len(stale)}\n"
        f"  contradictory but RESOLVED by newest-first: {len(resolved)}\n"
        f"  re-audits (skill re-run across sessions — legitimate history): "
        f"{len(reaudits)}\n"
        f"  undetermined (no field_hash.md — cannot tell): {len(undetermined)}\n"
        f"  redundant (identical verdict recorded twice): {len(redundant)}"
    )
    if contradictions:
        print(
            "In each slot listed, the platform's newest-first rule makes the "
            "batch's blanket default outrank its own noted finding. Re-record "
            "the noted verdict (or re-audit) rather than editing entries by "
            "hand. See bean qou-supr."
        )
    return 1 if contradictions else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
