#!/usr/bin/env python3
"""Flag changed witnesses that DROP a provenance key their committed version had.

Bean qou-4un2. The q0 migration re-ran bare producers that write a witness
without top-level provenance, and the regeneration deleted `scriptFile`,
`commitSha`, `engine` and `auditOnly` from 17 of 122 witnesses it touched. No
gate saw it, because the provenance audits count over witnesses that HAVE the
fields: deleting one moves a witness out of the denominator instead of failing
anything. The in-writer guard (`_check_producer_takeover`, bean qou-okl8) is
not reached by producers that `json.dump` directly, and by design skips the
owning producer dropping a field.

This check keys on the FILE, not on the producer: for every changed
`*.witness.json`, it compares the working-tree copy against the version at
HEAD and at the merge-base with origin/main, and reports any of the four keys
present in either reference but absent now. A witness new on this branch has
no reference and is not reported.

ADVISORY (blocking=no in scripts/precision-gates.sh). Exit 1 when a drop is
found, so the runner lists it under advisory reds; it never gates.

Usage:
    python3 scripts/witness-provenance-drop-check.py [path ...]
    python3 scripts/witness-provenance-drop-check.py --self-test

With no paths, the changed set is the working tree plus the commits since the
merge-base with origin/main (same scope as scripts/lib/changed-files.sh).
Restore a dropped key by JSON-merging it back from git, not by re-running the
producer: the re-run is what deleted it.
"""
from __future__ import annotations

import json
import os
import subprocess
import sys
import tempfile

PROVENANCE_KEYS = ("scriptFile", "commitSha", "engine", "auditOnly")


def _git(*args: str, cwd: str | None = None) -> tuple[int, str]:
    p = subprocess.run(["git", *args], cwd=cwd, capture_output=True, text=True)
    return p.returncode, p.stdout


def dropped_keys(reference: dict, current: dict) -> list[str]:
    """Provenance keys present at the top level of `reference` but not `current`."""
    return [k for k in PROVENANCE_KEYS if k in reference and k not in current]


def merge_base(cwd: str | None = None) -> str | None:
    upstream = os.environ.get("CHANGED_FILES_BASE_REF", "origin/main")
    for ref in (upstream, "main"):
        rc, out = _git("merge-base", "HEAD", ref, cwd=cwd)
        if rc == 0 and out.strip():
            return out.strip()
    return None


def changed_witnesses(base: str | None, cwd: str | None = None) -> list[str]:
    names: set[str] = set()
    for args in (("diff", "--name-only", "HEAD"), ("diff", "--cached", "--name-only")):
        names.update(_git(*args, cwd=cwd)[1].split())
    if base:
        names.update(_git("diff", "--name-only", f"{base}...HEAD", cwd=cwd)[1].split())
    return sorted(n for n in names if n.endswith(".witness.json"))


def _load_at(ref: str, path: str, cwd: str | None = None) -> dict | None:
    rc, out = _git("show", f"{ref}:{path}", cwd=cwd)
    if rc != 0:
        return None
    try:
        doc = json.loads(out)
    except json.JSONDecodeError:
        return None
    return doc if isinstance(doc, dict) else None


def check(paths: list[str], base: str | None, cwd: str | None = None) -> list[tuple[str, str, list[str]]]:
    """Return (path, reference, dropped keys) for every witness that dropped one."""
    root = cwd or "."
    findings = []
    for path in paths:
        full = os.path.join(root, path)
        if not os.path.isfile(full):
            continue                    # deleted outright: not a key drop
        try:
            with open(full, encoding="utf8") as fh:
                current = json.load(fh)
        except (OSError, json.JSONDecodeError):
            continue
        if not isinstance(current, dict):
            continue
        for ref in ("HEAD", base):
            if not ref:
                continue
            reference = _load_at(ref, path, cwd=cwd)
            if reference is None:
                continue
            lost = dropped_keys(reference, current)
            if lost:
                findings.append((path, "HEAD" if ref == "HEAD" else "merge-base", lost))
                break
    return findings


def self_test() -> int:
    ok = True

    def expect(label: str, got, want) -> None:
        nonlocal ok
        good = got == want
        ok &= good
        print(f"  [{'ok  ' if good else 'FAIL'}] {label}" + ("" if good else f"\n       want {want!r}\n       got  {got!r}"))

    expect("drop of two keys detected",
           dropped_keys({"scriptFile": "a.py", "engine": "mpmath", "x": 1}, {"x": 1}),
           ["scriptFile", "engine"])
    expect("no drop when keys kept", dropped_keys({"commitSha": "abc"}, {"commitSha": "def"}), [])
    expect("adding a key is not a drop", dropped_keys({}, {"auditOnly": True}), [])

    with tempfile.TemporaryDirectory() as d:
        def run(*a: str) -> None:
            subprocess.run(["git", *a], cwd=d, check=True, capture_output=True)
        run("init", "-q", "-b", "main", ".")
        run("config", "user.email", "t@t")
        run("config", "user.name", "t")
        w, n = "a.witness.json", "b.witness.json"
        with open(os.path.join(d, w), "w") as fh:
            json.dump({"scriptFile": "p.py", "commitSha": "c", "engine": "mpmath", "v": "1"}, fh)
        run("add", "-A")
        run("commit", "-qm", "base")
        with open(os.path.join(d, w), "w") as fh:
            json.dump({"engine": "mpmath", "v": "2"}, fh)      # bare re-run
        with open(os.path.join(d, n), "w") as fh:
            json.dump({"v": "new"}, fh)                        # new: no reference
        run("add", n)
        paths = changed_witnesses(None, cwd=d)
        expect("changed set sees modified and staged-new witness", paths, [w, n])
        expect("end-to-end: bare re-run flagged, new witness ignored",
               check(paths, None, cwd=d), [(w, "HEAD", ["scriptFile", "commitSha"])])
        run("checkout", "--", w)
        expect("end-to-end: restored witness is clean", check(changed_witnesses(None, cwd=d), None, cwd=d), [])

    print("self-test", "passed" if ok else "FAILED")
    return 0 if ok else 1


def main(argv: list[str]) -> int:
    if "--self-test" in argv:
        return self_test()
    base = merge_base()
    targets = [a for a in argv if not a.startswith("--")]
    paths = targets or changed_witnesses(base)
    scope = f"{len(paths)} changed witness(es) vs HEAD" + (
        f" and merge-base {base[:10]}" if base else " ONLY (origin/main unresolved: committed work NOT examined)")
    findings = check(paths, base)
    for path, ref, lost in findings:
        print(f"DROPPED  {path}  (vs {ref}): {', '.join(lost)}")
    print(f"witness provenance drop: {len(findings)} of {scope}")
    if findings:
        print("Restore the keys from git by JSON merge; do not re-run the producer (bean qou-4un2).")
    return 1 if findings else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
