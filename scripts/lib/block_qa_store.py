"""Read and write a block's QA record without the in-tree `<block>.qa.json` sidecar.

Story C4 (bean `qou-6ccl`, issue #14507, owner card M 2026-12-15) moves the
3,884 in-tree sidecars off `main`. A block's QA record then lives in two
places, the platform's split (`schemas/sdlc/qa-attestations.ts` in
cat-harness-tools):

- **judgements** (every entry whose `reviewer.kind` is not `script`) in the
  attestation store on `main`:
  `test/attestations/block-qa/<block root>.attestations.json`;
- **script entries** in the derived report `qa-sweep` writes:
  `test/results/block-qa/<block root>.qa.json` (gitignored, published to the
  qa-reports branch).

`read_block` composes the two the way the platform's `composeCriteria` does:
per criterion, judgements first, then script entries. While a legacy sibling
sidecar is still on disk it is returned as it is, entry order included, with
any store judgement it lacks inserted by review time, so a reader switched to this module
answers exactly as before (plus judgements recorded only in the store).

`append_judgement` is the one writer: it adds an entry to the store file,
creating it with the platform's header, and never rewrites an entry already
there (the store is append-only). Serialisation matches the platform's
`serialiseAttestations`: `JSON.stringify(value, null, 2)` plus a newline,
ASCII-escaped only when the existing file already was.

A block root is the repository-relative path of the block without extension,
e.g. `folio/quantum-observable-universe/braids-and-knots/hoefsmit-ew-cell-content`.
"""

from __future__ import annotations

import json
import re
from pathlib import Path
from typing import Iterator

ROOT = Path(__file__).resolve().parents[2]
STORE_REL = "test/attestations/block-qa"
RESULTS_REL = "test/results/block-qa"
STORE_SUFFIX = ".attestations.json"
SIDECAR_SUFFIX = ".qa.json"
BLOCK_EXTS = ("md", "ts", "lean")


def is_judgement(entry: object) -> bool:
    """The platform's `isAttestation`: anything not recognisably a script entry."""
    reviewer = entry.get("reviewer") if isinstance(entry, dict) else None
    return not (isinstance(reviewer, dict) and reviewer.get("kind") == "script")


def _identity(entry: object) -> str:
    return json.dumps(entry, sort_keys=True, ensure_ascii=False)


def store_path(block_root: str, root: Path = ROOT) -> Path:
    return root / STORE_REL / f"{block_root}{STORE_SUFFIX}"


def results_path(block_root: str, root: Path = ROOT) -> Path:
    return root / RESULTS_REL / f"{block_root}{SIDECAR_SUFFIX}"


def legacy_path(block_root: str, root: Path = ROOT) -> Path:
    return root / f"{block_root}{SIDECAR_SUFFIX}"


def block_root_of(path: str | Path, root: Path = ROOT) -> str:
    """The block root for a block file, a sidecar, a derived report or a store file."""
    p = Path(path)
    p = (root / p) if not p.is_absolute() else p
    rel = p.resolve().relative_to(root.resolve()).as_posix()
    for prefix in (STORE_REL + "/", RESULTS_REL + "/"):
        if rel.startswith(prefix):
            rel = rel[len(prefix):]
    for suffix in (STORE_SUFFIX, SIDECAR_SUFFIX, ".md", ".ts", ".lean", ".jsonld"):
        if rel.endswith(suffix):
            return rel[: -len(suffix)]
    return rel


def _load(path: Path) -> dict | None:
    if not path.exists():
        return None
    try:
        doc = json.loads(path.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError):
        return None
    return doc if isinstance(doc, dict) else None


def iter_block_roots(prefix: str = "folio", root: Path = ROOT) -> Iterator[str]:
    """Every block root with a QA record in any of the three places, sorted."""
    roots: set[str] = set()
    store = root / STORE_REL / prefix
    if store.is_dir():
        roots.update(block_root_of(p, root) for p in store.rglob(f"*{STORE_SUFFIX}"))
    results = root / RESULTS_REL / prefix
    if results.is_dir():
        roots.update(block_root_of(p, root) for p in results.rglob(f"*{SIDECAR_SUFFIX}"))
    legacy = root / prefix
    if legacy.is_dir():
        roots.update(
            block_root_of(p, root)
            for p in legacy.rglob(f"*{SIDECAR_SUFFIX}")
            if "fsh-guts" not in p.parts and "_deprecated" not in p.parts
        )
    yield from sorted(roots)


def read_judgements(block_root: str, root: Path = ROOT) -> dict[str, list]:
    """The store's criteria for one block (judgements only), or `{}`."""
    doc = _load(store_path(block_root, root)) or {}
    crit = doc.get("criteria")
    return crit if isinstance(crit, dict) else {}


def _when(entry: object) -> str:
    return str(entry.get("reviewed_at") or "") if isinstance(entry, dict) else ""


def _insert_by_time(entries: list, entry: dict) -> None:
    """Insert after the last entry reviewed no later than `entry`; first if none."""
    t = _when(entry)
    pos = 0
    for i, e in enumerate(entries):
        if _when(e) <= t:
            pos = i + 1
    entries.insert(pos, entry)


def read_block(block_root: str, root: Path = ROOT) -> dict | None:
    """A sidecar-shaped record for one block, or None when it has no QA record anywhere.

    Header fields (`label`, `kind`, `paths`, `source_hashes`, ...) come from the
    derived report, else the legacy sidecar; `paths` is filled from the block's
    files on disk when neither has it. `criteria` is judgements first, then
    script entries, per criterion.
    """
    derived = _load(results_path(block_root, root))
    legacy = _load(legacy_path(block_root, root))
    judgements = read_judgements(block_root, root)
    if derived is None and legacy is None and not judgements:
        return None
    header_src = derived or legacy or {}
    out = {k: v for k, v in header_src.items() if k != "criteria"}
    if not out.get("label") or not out.get("kind"):
        # The store carries no header: take label and kind from the block's
        # committed KG node (`<block>.jsonld`), as every block has one.
        node = _load(root / f"{block_root}.jsonld") or {}
        for key in ("label", "kind"):
            if not out.get(key) and isinstance(node.get(key), str):
                out[key] = node[key]
    if not out.get("paths"):
        out["paths"] = {
            ext: f"{block_root}.{ext}" for ext in BLOCK_EXTS if (root / f"{block_root}.{ext}").exists()
        }
    if legacy is not None:
        # While the sidecar is still on disk its entry ORDER is kept exactly:
        # readers take the last entry as the latest verdict, and in 14,162
        # criteria the last by position is not the last by time. Store
        # judgements the sidecar lacks go in by review time, after the last
        # sidecar entry that is not later, so an old one never becomes "latest".
        criteria: dict[str, list] = {
            cid: list(v) if isinstance(v, list) else v for cid, v in (legacy.get("criteria") or {}).items()
        }
        for cid, entries in judgements.items():
            cur = criteria.setdefault(cid, [])
            if not isinstance(cur, list):
                continue
            have = {_identity(e) for e in cur}
            for e in entries or []:
                if _identity(e) not in have:
                    _insert_by_time(cur, e)
                    have.add(_identity(e))
        out["criteria"] = criteria
        return out
    # The platform's composeCriteria: judgements first, then script entries.
    script: dict[str, list] = {}
    for cid, entries in ((derived or {}).get("criteria") or {}).items():
        script[cid] = [e for e in (entries or []) if not is_judgement(e)]
    # Store judgements in review-time order (stable), so the last entry is the
    # latest judgement even where the store's append order is not by time.
    att: dict[str, list] = {cid: sorted(v or [], key=_when) for cid, v in judgements.items()}
    criteria = {}
    for cid, entries in script.items():
        criteria[cid] = [*att.get(cid, []), *entries]
    for cid, entries in att.items():
        if cid not in criteria:
            criteria[cid] = list(entries)
    out["criteria"] = criteria
    return out


def iter_blocks(prefix: str = "folio", root: Path = ROOT) -> Iterator[tuple[str, dict]]:
    """(block root, composed record) for every block with a QA record."""
    for br in iter_block_roots(prefix, root):
        rec = read_block(br, root)
        if rec is not None:
            yield br, rec


def _serialise(doc: dict, ascii_escape: bool) -> str:
    text = json.dumps(doc, indent=2, ensure_ascii=False)
    if ascii_escape:
        text = re.sub(r"[^\x00-\x7f]", lambda m: "\\u%04x" % ord(m.group(0)), text)
    return text + "\n"


def _is_ascii_escaped(text: str) -> bool:
    return bool(re.search(r"\\u[0-9a-fA-F]{4}", text)) and not re.search(r"[^\x00-\x7f]", text)


def append_judgement(block_root: str, criterion: str, entry: dict, root: Path = ROOT) -> Path:
    """Append one judgement to the block's store file. Refuses a script entry."""
    if not is_judgement(entry):
        raise ValueError("a script entry is derived: the attestation store holds judgements only")
    path = store_path(block_root, root)
    if path.exists():
        text = path.read_text(encoding="utf-8")
        doc = json.loads(text)
        escaped = _is_ascii_escaped(text)
    else:
        doc = {
            "$schema": "qa-attestations/v1",
            "family": "block-qa",
            "subject": {"kind": "block", "id": block_root, "path": block_root},
            "criteria": {},
        }
        escaped = False
    doc.setdefault("criteria", {}).setdefault(criterion, []).append(entry)
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(_serialise(doc, escaped), encoding="utf-8")
    return path
