#!/usr/bin/env python3
"""Keep each QA attestation store's subject in step with where the store lives.

A store at test/attestations/<family>/<subject path>.attestations.json must
name that same <subject path> in subject.id and subject.path. Moving a block
with `git mv` moves its store but leaves the old path inside it, and the QA
writer then refuses the store as corrupt ("names block-qa:<old path>").

  scripts/attestation-subject-paths.py --check [--paths FILE ...]  # exit 1 and list mismatches
  scripts/attestation-subject-paths.py --fix   [--paths FILE ...]  # rewrite subject.id/path
  scripts/attestation-subject-paths.py --selftest                  # run unit tests

Only the subject is rewritten, and only when the old and new paths end in the
same file name (a move, not a different block). Judgements are untouched.
"""
import argparse
import glob
import json
import os
import sys
import tempfile
from pathlib import Path

ROOT = "test/attestations/"
SUFFIX = ".attestations.json"


def iter_store_files(root: str = ROOT, paths: list[str] | None = None):
    root_norm = root.rstrip("/") + "/"
    if paths is not None:
        for p in sorted(set(paths)):
            p_norm = p.replace("\\", "/")
            if p_norm.startswith("./"):
                p_norm = p_norm[2:]
            if p_norm.startswith(root_norm) and p_norm.endswith(SUFFIX) and os.path.isfile(p_norm):
                yield p_norm
        return
    for p in sorted(glob.glob(root_norm + "*/**/*" + SUFFIX, recursive=True)):
        yield p.replace("\\", "/")


def mismatches(root: str = ROOT, paths: list[str] | None = None):
    root_norm = root.rstrip("/") + "/"
    for p in iter_store_files(root=root_norm, paths=paths):
        rel = p[len(root_norm):]
        if "/" not in rel:
            continue
        family, rest = rel.split("/", 1)
        want = rest[: -len(SUFFIX)]
        try:
            with open(p, encoding="utf-8") as fh:
                d = json.load(fh)
        except (OSError, json.JSONDecodeError):
            continue
        s = d.get("subject")
        if not isinstance(s, dict) or s.get("kind") != "block":
            continue
        if s.get("id") != want or s.get("path") != want:
            yield p, family, want, s


def fix_mismatches(root: str = ROOT, paths: list[str] | None = None) -> tuple[int, int]:
    fixed = 0
    skipped = 0
    for p, _, want, s in mismatches(root=root, paths=paths):
        old_id, old_path = s.get("id"), s.get("path")
        if str(old_id).rsplit("/", 1)[-1] != want.rsplit("/", 1)[-1]:
            print(f"SKIP {p}: {old_id} is not a moved copy of {want}")
            skipped += 1
            continue
        with open(p, encoding="utf-8") as fh:
            t = fh.read()
        t = t.replace(f'"id": "{old_id}"', f'"id": "{want}"', 1)
        t = t.replace(f'"path": "{old_path}"', f'"path": "{want}"', 1)
        d = json.loads(t)
        assert d["subject"]["id"] == want and d["subject"]["path"] == want, p
        with open(p, "w", encoding="utf-8") as fh:
            fh.write(t)
        fixed += 1
    return fixed, skipped


def selftest() -> int:
    with tempfile.TemporaryDirectory() as td:
        root = Path(td) / "test" / "attestations"
        # 1. Matching store -> 0 mismatches
        ok_store = root / "block-qa" / "folio" / "qou" / "ch1" / "alpha.attestations.json"
        ok_store.parent.mkdir(parents=True, exist_ok=True)
        ok_doc = {
            "$schema": "qa-attestations/v1",
            "family": "block-qa",
            "subject": {"kind": "block", "id": "folio/qou/ch1/alpha", "path": "folio/qou/ch1/alpha"},
            "criteria": {"proof-narrative-lean-equiv": [{"result": "pass", "field_hash": {"md": "abc123"}}]},
        }
        ok_store.write_text(json.dumps(ok_doc, indent=2) + "\n", encoding="utf-8")

        # 2. Moved store (same stem, different chapter) -> detected & fixed preserving judgements
        moved_store = root / "block-qa" / "folio" / "qou" / "ch2" / "beta.attestations.json"
        moved_store.parent.mkdir(parents=True, exist_ok=True)
        moved_doc = {
            "$schema": "qa-attestations/v1",
            "family": "block-qa",
            "subject": {"kind": "block", "id": "folio/qou/ch1/beta", "path": "folio/qou/ch1/beta"},
            "criteria": {"proof-narrative-lean-equiv": [{"result": "pass", "field_hash": {"md": "def456"}}]},
        }
        moved_store.write_text(json.dumps(moved_doc, indent=2) + "\n", encoding="utf-8")

        # 3. Different-stem mismatch -> detected, NOT rewritten by --fix
        diff_store = root / "block-qa" / "folio" / "qou" / "ch2" / "gamma.attestations.json"
        diff_doc = {
            "$schema": "qa-attestations/v1",
            "family": "block-qa",
            "subject": {"kind": "block", "id": "folio/qou/ch1/other-name", "path": "folio/qou/ch1/other-name"},
            "criteria": {},
        }
        diff_store.write_text(json.dumps(diff_doc, indent=2) + "\n", encoding="utf-8")

        root_str = str(root) + "/"
        all_bad = list(mismatches(root=root_str))
        assert len(all_bad) == 2, f"expected 2 mismatches, got {len(all_bad)}"

        # --paths scoping sees only requested files
        scoped_ok = list(mismatches(root=root_str, paths=[str(ok_store)]))
        assert scoped_ok == [], f"expected 0 scoped mismatches on ok_store, got {scoped_ok}"
        scoped_moved = list(mismatches(root=root_str, paths=[str(moved_store)]))
        assert len(scoped_moved) == 1, f"expected 1 scoped mismatch on moved_store, got {scoped_moved}"

        # --fix rewrites moved_store, skips diff_store, and preserves criteria verbatim
        fixed, skipped = fix_mismatches(root=root_str)
        assert fixed == 1 and skipped == 1, f"expected fixed=1 skipped=1, got {fixed}, {skipped}"
        after_moved = json.loads(moved_store.read_text(encoding="utf-8"))
        assert after_moved["subject"] == {
            "kind": "block",
            "id": "folio/qou/ch2/beta",
            "path": "folio/qou/ch2/beta",
        }
        assert after_moved["criteria"] == moved_doc["criteria"]
        assert list(mismatches(root=root_str, paths=[str(moved_store)])) == []
        assert len(list(mismatches(root=root_str))) == 1  # diff_store still flagged

    print("attestation-subject-paths: selftest ok (4 checks)")
    return 0


def main(argv):
    ap = argparse.ArgumentParser(description=__doc__)
    mode = ap.add_mutually_exclusive_group()
    mode.add_argument("--check", action="store_true", help="exit 1 and list mismatches (default)")
    mode.add_argument("--fix", action="store_true", help="rewrite subject.id/path for moved stores")
    mode.add_argument("--selftest", action="store_true", help="run unit tests")
    ap.add_argument("--root", default=ROOT, help="attestations root directory (default: test/attestations/)")
    ap.add_argument("--paths", nargs="*", default=None, help="optional list of attestation files to check/fix")
    args = ap.parse_args(argv[1:])

    if args.selftest:
        return selftest()

    if args.fix:
        fixed, _ = fix_mismatches(root=args.root, paths=args.paths)
        print(f"attestation-subject-paths: rewrote {fixed} store subject(s)")
        return 0

    bad = list(mismatches(root=args.root, paths=args.paths))
    for p, _, want, s in bad:
        print(f"{p}: subject {s.get('id')} != {want}")
    print(f"attestation-subject-paths: {len(bad)} store(s) name a path other than their own")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
