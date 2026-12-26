#!/usr/bin/env python3
"""Keep each QA attestation store's subject in step with where the store lives.

A store at test/attestations/<family>/<subject path>.attestations.json must
name that same <subject path> in subject.id and subject.path. Moving a block
with `git mv` moves its store but leaves the old path inside it, and the QA
writer then refuses the store as corrupt ("names block-qa:<old path>").

  scripts/attestation-subject-paths.py --check   # exit 1 and list mismatches
  scripts/attestation-subject-paths.py --fix     # rewrite subject.id/path

Only the subject is rewritten, and only when the old and new paths end in the
same file name (a move, not a different block). Judgements are untouched.
"""
import glob
import json
import sys

ROOT = "test/attestations/"
SUFFIX = ".attestations.json"


def mismatches():
    for p in sorted(glob.glob(ROOT + "*/**/*" + SUFFIX, recursive=True)):
        rel = p[len(ROOT):]
        family, want = rel.split("/", 1)[0], rel.split("/", 1)[1][: -len(SUFFIX)]
        try:
            d = json.load(open(p))
        except (OSError, json.JSONDecodeError):
            continue
        s = d.get("subject")
        if not isinstance(s, dict) or s.get("kind") != "block":
            continue
        if s.get("id") != want or s.get("path") != want:
            yield p, family, want, s


def main(argv):
    mode = argv[1] if len(argv) > 1 else "--check"
    if mode not in ("--check", "--fix"):
        print(__doc__)
        return 2
    bad = list(mismatches())
    if mode == "--check":
        for p, _, want, s in bad:
            print(f"{p}: subject {s.get('id')} != {want}")
        print(f"attestation-subject-paths: {len(bad)} store(s) name a path other than their own")
        return 1 if bad else 0
    fixed = 0
    for p, _, want, s in bad:
        old_id, old_path = s.get("id"), s.get("path")
        if str(old_id).rsplit("/", 1)[-1] != want.rsplit("/", 1)[-1]:
            print(f"SKIP {p}: {old_id} is not a moved copy of {want}")
            continue
        t = open(p).read()
        t = t.replace(f'"id": "{old_id}"', f'"id": "{want}"', 1)
        t = t.replace(f'"path": "{old_path}"', f'"path": "{want}"', 1)
        d = json.loads(t)
        assert d["subject"]["id"] == want and d["subject"]["path"] == want, p
        open(p, "w").write(t)
        fixed += 1
    print(f"attestation-subject-paths: rewrote {fixed} store subject(s)")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
