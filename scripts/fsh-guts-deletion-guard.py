#!/usr/bin/env python3
"""fsh-guts-deletion-guard.py: no file leaves the repository unless it is in
the Recycle Bin (fsh-guts) or the owner explicitly consented to deleting it.

Owner, 2026-12-03 (verbatim): "Fsh-guts =Recycle Bin, default for getting rid
of old content.  do not delte.  used to put stuff likeyly not usablem but not
worth throwing away.   also agent should not delte anything from a KG w/o
epxliect conseng of user". Ruling row: docs/coordination/owner-rulings.md.
Skill: skills/local/fsh-guts-recycle-bin.md.

WHAT IT CHECKS
--------------
Every path a change DELETES (git status D; a move inside the repository is a
rename, not a deletion, and passes) must satisfy one of:

  1. RECYCLED: a byte-identical copy (same git blob) exists anywhere on the
     fsh-guts branch store `cat/cat-harness/fsh-guts`, or in a local mount of
     it at `fsh-guts/`. scripts/retire-to-fsh-guts.sh produces exactly this.
  2. CONSENTED: the path matches an entry in
     docs/coordination/deletion-consent.json (its `paths`, and none of its
     optional `exclude` globs) that records the date and the owner's own
     words. Agents add an entry only after the owner said yes to
     deleting THAT content; an agent's own judgement is not consent.
  3. EXEMPT: the path matches an `exempt` glob in the same file (machine
     output with no content of its own, e.g. bytecode). Keep that list short.

MODES
-----
  --base REF     check deletions in REF...HEAD (a branch or PR). Default
                 base: origin/main.
  --staged       check deletions staged for the next commit (against HEAD).
  --hook         --staged, but WARN only and always exit 0 (the PreToolUse
                 dispatcher runs this on `git commit`; AGENTS.md keeps commit
                 hooks warn-only).
  --selftest     plant a deletion in a throwaway repository and confirm each
                 rule fires and clears.

EXIT (non-hook): 0 clean, 1 unrecycled deletion, 2 could not run (no git, or
the fsh-guts branch could not be read; never read as clean).
"""
from __future__ import annotations

import argparse
import fnmatch
import json
import os
import subprocess
import sys
import tempfile

FSH_BRANCH = os.environ.get("FSH_GUTS_BRANCH", "cat/cat-harness/fsh-guts")
CONSENT_REL = "docs/coordination/deletion-consent.json"


def git(*args: str, cwd: str | None = None, check: bool = True) -> str:
    r = subprocess.run(["git", *args], cwd=cwd, capture_output=True, text=True)
    if check and r.returncode != 0:
        raise RuntimeError(f"git {' '.join(args)}: {r.stderr.strip()}")
    return r.stdout


def deletions(root: str, base: str | None, staged: bool) -> list[tuple[str, str]]:
    """(path, blob-sha-before) for every deleted path. Renames are not deletions."""
    if staged:
        out = git("diff", "--cached", "-M", "--name-status", "--diff-filter=D", "-z", cwd=root)
        before = "HEAD"
    else:
        mb = git("merge-base", base, "HEAD", cwd=root).strip()
        out = git("diff", "-M", "--name-status", "--diff-filter=D", "-z", mb, "HEAD", cwd=root)
        before = mb
    parts = [p for p in out.split("\0") if p]
    paths = [parts[i + 1] for i in range(0, len(parts) - 1, 2) if parts[i].startswith("D")]
    res = []
    for p in paths:
        sha = git("rev-parse", f"{before}:{p}", cwd=root, check=False).strip()
        res.append((p, sha))
    return res


def recycle_bin_blobs(root: str) -> set[str]:
    """Blob shas on the fsh-guts branch tip, plus any local fsh-guts/ mount."""
    blobs: set[str] = set()
    tip = None
    r = subprocess.run(["git", "fetch", "-q", "--depth=1", "origin", FSH_BRANCH],
                       cwd=root, capture_output=True, text=True)
    if r.returncode == 0:
        tip = git("rev-parse", "FETCH_HEAD", cwd=root).strip()
    else:
        local = git("rev-parse", "--verify", "-q", f"refs/remotes/origin/{FSH_BRANCH}",
                    cwd=root, check=False).strip()
        tip = local or None
    if tip:
        for line in git("ls-tree", "-r", tip, cwd=root).splitlines():
            meta = line.split("\t", 1)[0].split()
            if len(meta) == 3 and meta[1] == "blob":
                blobs.add(meta[2])
    mount = os.path.join(root, "fsh-guts")
    if os.path.isdir(mount):
        files = []
        for d, _, fs in os.walk(mount):
            files += [os.path.join(d, f) for f in fs]
        if files:
            r = subprocess.run(["git", "hash-object", "--stdin-paths", "--no-filters"], cwd=root,
                               input="\n".join(files), capture_output=True, text=True)
            blobs.update(r.stdout.split())
    if tip is None and not blobs:
        raise RuntimeError(f"could not read the Recycle Bin branch {FSH_BRANCH}")
    return blobs


def load_consent(root: str) -> tuple[list[dict], list[dict]]:
    path = os.path.join(root, CONSENT_REL)
    if not os.path.exists(path):
        return [], []
    data = json.load(open(path))
    entries = []
    for e in data.get("entries", []):
        if e.get("date") and str(e.get("owner_words", "")).strip() and e.get("paths"):
            entries.append(e)
    return entries, data.get("exempt", [])


def match(path: str, globs: list[str]) -> bool:
    return any(fnmatch.fnmatchcase(path, g) or path == g.rstrip("/") or
               (g.endswith("/") and path.startswith(g)) for g in globs)


def check(root: str, base: str | None, staged: bool) -> tuple[list[str], int]:
    dels = deletions(root, base, staged)
    if not dels:
        return [], 0
    entries, exempt = load_consent(root)
    bin_blobs = recycle_bin_blobs(root)
    bad = []
    for p, sha in dels:
        if sha and sha in bin_blobs:
            continue
        if any(match(p, e["paths"]) and not match(p, e.get("exclude", [])) for e in entries):
            continue
        if match(p, [x["glob"] for x in exempt if x.get("glob")]):
            continue
        bad.append(p)
    return bad, len(dels)


def report(bad: list[str], n: int) -> str:
    head = (f"{len(bad)} of {n} deleted path(s) are NOT in the Recycle Bin (fsh-guts) "
            f"and have no recorded owner consent:")
    lines = [head] + [f"  - {p}" for p in bad[:40]]
    if len(bad) > 40:
        lines.append(f"  ... and {len(bad) - 40} more")
    lines += [
        "Fix: move them with  scripts/retire-to-fsh-guts.sh --dest <subdir> --reason '<why>' <path>...",
        f"or, only if the owner explicitly said to delete them, record their words in {CONSENT_REL}.",
        "Never delete KG content on an agent's own judgement (owner ruling 2026-12-03).",
    ]
    return "\n".join(lines)


def selftest() -> int:
    with tempfile.TemporaryDirectory() as t:
        origin, work = os.path.join(t, "origin.git"), os.path.join(t, "work")
        git("init", "-q", "--bare", origin)
        git("clone", "-q", origin, work)
        env = ["-c", "user.name=t", "-c", "user.email=t@t"]
        os.makedirs(os.path.join(work, "docs/coordination"))
        for name, body in (("keep.md", "kept\n"), ("binned.md", "binned\n"), ("ok.md", "ok\n")):
            open(os.path.join(work, name), "w").write(body)
        git("add", "-A", cwd=work)
        git(*env, "commit", "-qm", "seed", cwd=work)
        git("push", "-q", "origin", "HEAD:refs/heads/main", cwd=work)
        # Recycle Bin branch holding a byte-identical copy of binned.md only.
        blob = git("rev-parse", "HEAD:binned.md", cwd=work).strip()
        tree = subprocess.run(["git", "mktree"], cwd=work, capture_output=True, text=True,
                              input=f"100644 blob {blob}\tbinned.md\n").stdout.strip()
        sub = subprocess.run(["git", "mktree"], cwd=work, capture_output=True, text=True,
                             input=f"040000 tree {tree}\tfsh-guts\n").stdout.strip()
        c = git(*env, "commit-tree", sub, "-m", "bin", cwd=work).strip()
        git("push", "-q", "origin", f"{c}:refs/heads/{FSH_BRANCH}", cwd=work)
        git("rm", "-q", "keep.md", "binned.md", cwd=work)
        bad, n = check(work, None, True)
        if bad != ["keep.md"] or n != 2:
            print(f"SELFTEST FAIL: expected only keep.md flagged, got {bad} of {n}")
            return 1
        json.dump({"entries": [{"paths": ["keep.md"], "date": "2026-12-03",
                                "owner_words": "delete keep.md"}]},
                  open(os.path.join(work, CONSENT_REL), "w"))
        bad, _ = check(work, None, True)
        if bad:
            print(f"SELFTEST FAIL: consent entry not honoured: {bad}")
            return 1
        json.dump({"entries": [{"paths": ["keep.md"], "date": "2026-12-03", "owner_words": ""}]},
                  open(os.path.join(work, CONSENT_REL), "w"))
        bad, _ = check(work, None, True)
        if bad != ["keep.md"]:
            print(f"SELFTEST FAIL: consent without owner words was accepted: {bad}")
            return 1
        git("reset", "-q", "--hard", cwd=work)
        git("mv", "ok.md", "moved.md", cwd=work)
        bad, n = check(work, None, True)
        if bad or n:
            print(f"SELFTEST FAIL: a rename was treated as a deletion: {bad} of {n}")
            return 1
    print("SELFTEST PASS: unrecycled deletion flagged; recycled copy, owner consent and rename pass;"
          " consent without owner words refused.")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    g = ap.add_mutually_exclusive_group()
    g.add_argument("--base")
    g.add_argument("--staged", action="store_true")
    g.add_argument("--hook", action="store_true")
    g.add_argument("--selftest", action="store_true")
    a = ap.parse_args()
    if a.selftest:
        return selftest()
    try:
        root = git("rev-parse", "--show-toplevel").strip()
    except Exception:
        return 0 if a.hook else 2
    staged = a.staged or a.hook
    try:
        bad, n = check(root, None if staged else (a.base or "origin/main"), staged)
    except Exception as e:  # noqa: BLE001
        if a.hook:
            print(f"fsh-guts-deletion-guard could not run ({e}); the deletions in this commit are UNCHECKED.")
            return 0
        print(f"fsh-guts-deletion-guard: could not run: {e}", file=sys.stderr)
        return 2
    if not bad:
        if not a.hook:
            print(f"fsh-guts-deletion-guard: OK ({n} deletion(s), all recycled, consented or exempt)")
        return 0
    print(report(bad, n))
    return 0 if a.hook else 1


if __name__ == "__main__":
    sys.exit(main())
