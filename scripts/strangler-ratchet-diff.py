#!/usr/bin/env python3
"""strangler-ratchet-diff — fail only on strangler growth that THIS change adds.

WHY THIS EXISTS (2026-12-04)
----------------------------
qou has four drain-only Lean ratchets (`scripts/lean-qa.py --fast`):
transcendental boundary, divided powers, base ring (§7c), MathlibExt namespace.
Each strangler was driven to zero (or to a frozen baseline) and then quietly
regrew, because nothing runs the ratchets when a PR merges. Measured on main
673c10b84, 2026-12-04: three of the four were red — 11 analytic modules outside
`QOU/Transcendental/`, 21 new MathlibExt files in a `QOU.*` namespace, and 806
new base-ring files. A whole-tree `--check` cannot be a merge gate while a
backlog exists (it would block every PR on someone else's debt), so it was
never run at all.

This script is the diff-scoped form. It runs every strict ratchet on the
working tree and on the merge base, and reports only findings that are new or
larger here than there. Existing backlog never fails it; a PR that adds a file
across a drain-only line always does. It also refuses a PR that GROWS a
ratchet's baseline JSON, which is the other way a regression hides.

    python3 scripts/strangler-ratchet-diff.py               # vs merge-base with origin/main
    python3 scripts/strangler-ratchet-diff.py --base <ref>
    python3 scripts/strangler-ratchet-diff.py --base HEAD --warn   # commit hook: this commit's delta
    python3 scripts/strangler-ratchet-diff.py --jobs 1      # serial, as before 2026-12-26
    python3 scripts/strangler-ratchet-diff.py --fast        # small-tree mode (opt-in, 2026-12-26)
    python3 scripts/strangler-ratchet-diff.py --selftest

The ratchets run in a pool of `--jobs` worker processes (default 4; 2026-12-26).
Head and base runs of every ratchet are independent jobs, started longest first;
the findings are assembled in the registry order afterwards, so the output and
the verdict are the same text as a serial run. A ratchet that fails (exit other
than 0/1, timeout) fails the whole run exactly as before.

`--full` (the default until the owner approves the flip) runs every ratchet on
the whole working tree and the whole merge-base tree. `--fast` (opt-in) gives
the same verdict in a few minutes: the per-file ratchets run on two small trees
(scripts/, docs/audits/ and the changed files, at base and at head), the
cross-file ratchets run on the full trees only when a path they scan changed,
and a ratchet whose script, helper, registry or config file changed runs on the
full trees. See FAST MODE below. A full run on main stays the backstop.

Exit 0 clean, 1 growth found, 3 base unavailable (UNKNOWN, never PASS).
Skill: skills/local/strangler-guard.md.
"""
from __future__ import annotations

import argparse
import concurrent.futures as cf
import io
import json
import os
import re
import shutil
import subprocess
import sys
import tarfile
import tempfile
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent

# The strict ratchets come from scripts/lean-qa.py (every `strict` gate whose
# command is `python3 scripts/<x>.py --check`), so a ratchet registered there is
# guarded here with no edit. Baselines are any docs/audits/*baseline*.json.
def ratchets() -> dict:
    import importlib.util
    spec = importlib.util.spec_from_file_location("lean_qa", ROOT / "scripts/lean-qa.py")
    m = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(m)
    return {g["id"]: g["cmd"][1] for g in m.GATES
            if g["mode"] == "strict" and g["cmd"][-1] == "--check" and g["cmd"][0] == "python3"}


# Paths a ratchet reads. Only these are extracted for the merge base. The base
# must hold everything a ratchet reads at head, or the ratchet sees an empty
# base and every finding main already has reads as new on every PR: the
# result-completeness ratchet reads every folio block (.ts/.md/.lean/.qa.json)
# and the block-QA attestation store (2026-12-15).
TREE = ["folio", "scripts", "docs/audits", "test/results/block-qa",
        "test/attestations/block-qa",
        # nonexact-compute-audit.py scans python under computations/, qou-mass/,
        # tools/ and rust under crates/. Without them the base had no python
        # files, so every head finding read as NEW on every PR (2026-12-25).
        "computations", "qou-mass", "tools", "crates"]

FINDING = re.compile(r"^(NEW|GREW)\s+(\S+)\s*(.*)$")
COUNT = re.compile(r"^(?:(?P<cls>[\w-]+):\s*)?\(?(?P<old>\d+)\s*->\s*(?P<new>\d+)\)?")
# A stage finding (`post-transcription: T4`): the stage is the count, so a module
# that moves from T4 to T3 is a drain, not a new crossing.
STAGE = re.compile(r"^(?P<cls>[\w-]+):\s*T(?P<stage>\d+)\s*$")


def git(*a, cwd=ROOT):
    return subprocess.run(["git", *a], cwd=cwd, capture_output=True, text=True)


def parse(out: str) -> dict:
    """NEW/GREW lines -> {(path, class): current count}. Lines without counts
    (transcendental, namespace) count as 1 per (path, rest-of-line)."""
    found = {}
    for line in out.splitlines():
        m = FINDING.match(line.strip())
        if not m:
            continue
        _, path, rest = m.groups()
        c = COUNT.match(rest)
        st = STAGE.match(rest.strip())
        if c:
            found[(path, c["cls"] or "count")] = int(c["new"])
        elif st:
            found[(path, st["cls"])] = int(st["stage"])
        else:
            # Drop a trailing "| <line>: <source>" excerpt: line numbers move
            # between base and head and must not make an old finding look new.
            rest = rest.split("|", 1)[0]
            found[(path, re.sub(r"\s+", " ", rest).strip())] = 1
    return found


def run_ratchet(root: Path, script: str) -> tuple[dict, str] | None:
    p = root / script
    if not p.exists():
        return None
    r = subprocess.run([sys.executable, str(p), "--check"], cwd=root,
                       capture_output=True, text=True,
                       timeout=int(os.environ.get("STRANGLER_RATCHET_TIMEOUT", "1800")))
    if r.returncode not in (0, 1):
        # The ratchet itself failed (traceback, missing tool). Its silence is
        # not "no findings": an empty base would make every head finding new.
        raise RuntimeError(f"{script} exited {r.returncode} in {root}: {r.stderr.strip()[-300:]}")
    return parse(r.stdout + r.stderr), r.stdout


STALE_BASE_CACHE_SECONDS = 1800


def _prune_stale_base_caches(
    tmp_roots: list[Path],
    keep_name: str,
    max_age_s: int = STALE_BASE_CACHE_SECONDS,
    now: float | None = None,
) -> int:
    """Best-effort GC of stale `strangler-ratchet-base-*` archives (>30m idle)
    before extracting a new ~587 MB base tree, preventing multi-GB $TMPDIR leaks
    across swarm waves while leaving recently active sibling caches untouched."""
    cutoff = (time.time() if now is None else now) - max_age_s
    removed = 0
    seen_roots: set[Path] = set()
    for root in tmp_roots:
        try:
            resolved = root.resolve()
        except OSError:
            continue
        if resolved in seen_roots:
            continue
        seen_roots.add(resolved)
        try:
            candidates = list(root.glob("strangler-ratchet-base-*"))
        except OSError:
            continue
        for entry in candidates:
            try:
                if entry.name == keep_name or entry.is_symlink() or not entry.is_dir():
                    continue
                freshest = entry.stat().st_mtime
                done_marker = entry / ".done"
                if done_marker.exists():
                    freshest = max(freshest, done_marker.stat().st_mtime)
                for memo in entry.glob(".findings-*.json"):
                    freshest = max(freshest, memo.stat().st_mtime)
                if freshest < cutoff:
                    shutil.rmtree(entry, ignore_errors=True)
                    removed += 1
            except OSError:
                continue
    return removed


def base_tree(sha: str) -> Path | None:
    """Extract the ratchet inputs at `sha` once, cached per sha."""
    tmp_dir = Path(os.environ.get("TMPDIR", tempfile.gettempdir()))
    cache_name = f"strangler-ratchet-base-v5-{sha[:12]}"
    cache = tmp_dir / cache_name
    if (cache / ".done").exists():
        return cache
    _prune_stale_base_caches([tmp_dir, Path(tempfile.gettempdir())], keep_name=cache_name)
    # git archive fails on a path the commit does not have: pass only those it has.
    tree = [p for p in TREE if git("cat-file", "-e", f"{sha}:{p}").returncode == 0]
    r = subprocess.run(["git", "archive", "--format=tar", sha, *tree], cwd=ROOT,
                       capture_output=True)
    if r.returncode != 0:
        return None
    cache.mkdir(parents=True, exist_ok=True)
    with tarfile.open(fileobj=io.BytesIO(r.stdout)) as t:
        t.extractall(cache, filter="data") if sys.version_info >= (3, 12) else t.extractall(cache)
    # Some ratchets list files with `git ls-files` (divided-power-survey.py):
    # give the extracted tree an index, or they fail and read as empty.
    for cmd in (["git", "init", "-q"], ["git", "add", "-A"]):
        if subprocess.run(cmd, cwd=cache, capture_output=True).returncode != 0:
            return None
    (cache / ".done").write_text(sha)
    return cache


def _baseline_key_candidates(k: str) -> list[str]:
    if k.startswith("QOU/"):
        return [f"folio/quantum-observable-universe/lean/{k}", k]
    if k.startswith("lean/"):
        return [f"folio/quantum-observable-universe/{k}", k]
    # Paper-relative keys (e.g. local-classical-baseline.json:
    # "<chapter>/<stem>.lean") name files under the paper folder.
    return [k, f"folio/quantum-observable-universe/{k}"]


# {new path: old path} since the base, filled by main() from renames_since().
# Read before falling back to `git log --follow`, which costs ~20 s a file on
# this repository and made a 120-module move take most of an hour.
_RENAMES: dict = {}


def _git_renamed_from(k: str, dropped: set[str]) -> str | None:
    """If baseline key `k` corresponds to a tracked file renamed in git history
    from a dropped baseline key `old_k in dropped`, return `old_k`."""
    if not dropped:
        return None
    for cand in _baseline_key_candidates(k):
        old_full = _RENAMES.get(cand)
        if old_full:
            for old_k in sorted(dropped):
                if old_full in _baseline_key_candidates(old_k):
                    return old_k
    # The five-paper split (PR 21664) moved folio/quantum-observable-universe/<chapter>/
    # to folio/meqou-<paper>/<chapter>/. Where the move also rewrote the file's
    # links, a short file can fall under git's rename-similarity threshold, so
    # map the folder directly before asking git.
    for cand in _baseline_key_candidates(k):
        m = re.match(r"folio/meqou-[^/]+/(.+)$", cand)
        if m:
            old_full = f"folio/quantum-observable-universe/{m.group(1)}"
            for old_k in sorted(dropped):
                if old_full in _baseline_key_candidates(old_k):
                    return old_k
    for cand in _baseline_key_candidates(k):
        if not (ROOT / cand).exists():
            continue
        r = git("log", "--follow", "--diff-filter=R", "--name-status", "-n", "5", "--", cand)
        if r.returncode != 0:
            continue
        for line in r.stdout.splitlines():
            parts = line.strip().split("\t")
            if len(parts) == 3 and parts[0].startswith("R") and parts[2] == cand:
                old_full = parts[1]
                for old_k in sorted(dropped):
                    if old_full in _baseline_key_candidates(old_k):
                        return old_k
    return None


def _entry_growth(rel: str, k: str, hv, bv, rename_lookup=None) -> list[str]:
    if isinstance(hv, dict) and isinstance(bv, dict):
        # A scoped baseline ({"paper": {path: n}, ...}) nests path keys one
        # level down: follow a git rename there too, or a moved file's
        # re-keyed entry reads as growth from 0.
        dropped = set(bv) - set(hv)
        out = []
        for c, n in hv.items():
            if not isinstance(n, int):
                continue
            prev = bv.get(c)
            if prev is None and rename_lookup is not None:
                old_c = rename_lookup(c, dropped)
                if old_c is not None:
                    dropped.remove(old_c)
                    prev = bv[old_c]
            prev = prev if isinstance(prev, int) else 0
            if n > prev:
                out.append(f"{rel}: {k} {c} raised {prev} -> {n}")
        return out
    if isinstance(hv, int) and isinstance(bv, int) and hv > bv:
        return [f"{rel}: {k} raised {bv} -> {hv}"]
    return []


def baseline_growth(base_root: Path, rel: str, rename_lookup=_git_renamed_from) -> list[str]:
    head, base = ROOT / rel, base_root / rel
    if not head.exists() or not base.exists():
        return []
    h, b = json.loads(head.read_text()), json.loads(base.read_text())

    def entries(d):
        for k in ("files", "modules", "outside", "baseline"):
            v = d.get(k) if isinstance(d, dict) else None
            if isinstance(v, (dict, list)):
                return v
        return d

    he, be = entries(h), entries(b)
    if isinstance(he, dict) and isinstance(be, dict):
        out = []
        dropped = set(be) - set(he)
        for k in sorted(set(he) - set(be)):
            old_k = rename_lookup(k, dropped)
            if old_k is not None:
                dropped.remove(old_k)
                out += _entry_growth(rel, k, he[k], be[old_k], rename_lookup)
            else:
                out.append(f"{rel}: baseline gained {k}")
        for k in sorted(set(he) & set(be)):
            out += _entry_growth(rel, k, he[k], be[k], rename_lookup)
        return out
    if isinstance(he, list) and isinstance(be, list):
        return [f"{rel}: baseline gained {k}" for k in sorted(set(map(str, he)) - set(map(str, be)))]
    return []


def resolve_base(ref: str | None) -> str | None:
    """Merge base with origin/main. A shallow clone has no merge base until it
    is deepened; never fall back to origin/main itself, which may be AHEAD of
    HEAD and would make every module main has since moved read as new here."""
    if ref:
        r = git("rev-parse", ref)
        return r.stdout.strip() if r.returncode == 0 else None
    git("fetch", "--quiet", "--no-tags", "origin", "main")
    for deepen in (None, "200", "2000"):
        if deepen:
            git("fetch", "--quiet", "--no-tags", f"--deepen={deepen}", "origin", "main")
        r = git("merge-base", "HEAD", "FETCH_HEAD")
        if r.returncode == 0 and r.stdout.strip():
            return r.stdout.strip()
    return None


def selftest() -> int:

    # a move that left a shim at the old path: followed through the commit that
    # renamed it, under whichever root the ratchet prints paths from
    mv = {"f/lean/Theme/K.lean": "f/lean/Ext/Elec/K.lean"}
    assert _renamed_from("Theme/K.lean", mv) == "Ext/Elec/K.lean"
    assert _renamed_from("lean/Theme/K.lean", mv) == "lean/Ext/Elec/K.lean"
    assert new_findings("g", {("Theme/K.lean", "t"): 2}, {("Ext/Elec/K.lean", "t"): 2}, mv) == []
    assert new_findings("g", {("Theme/K.lean", "t"): 3}, {("Ext/Elec/K.lean", "t"): 2}, mv)
    sample = ("NEW  QOU/A.lean  ['analysis']\nGREW X/B.lean  field-class: 3 -> 6\n"
              "STALE Y.lean field-class: 1 -> 0\nnoise\n")
    got = parse(sample)
    assert got == {("QOU/A.lean", "['analysis']"): 1, ("X/B.lean", "field-class"): 6}, got
    dp = parse("  NEW   a/Z.lean  | 67: def s := b n / n !\n  GREW  a/T.lean  (10 -> 11)\n")
    assert dp == {("a/Z.lean", ""): 1, ("a/T.lean", "count"): 11}, dp
    sp = parse("NEW  QOU/M.lean  post-transcription: T3\n")
    assert sp == {("QOU/M.lean", "post-transcription"): 3}, sp
    assert _entry_growth("b.json", "QOU/N.lean", {"stage": 4}, {"stage": 4}) == []
    assert _entry_growth("b.json", "QOU/N.lean", {"stage": 4}, {"stage": 3}) == [
        "b.json: QOU/N.lean stage raised 3 -> 4"
    ]
    moved = {"f/new/x.ts": "f/old/x.ts"}
    assert new_findings("g", {("f/new/x.ts", "agreement:stale"): 1},
                        {("f/old/x.ts", "agreement:stale"): 1}, moved) == []
    assert new_findings("g", {("f/new/x.ts", "agreement:stale"): 1}, {}, moved) == [
        "g: f/new/x.ts  agreement:stale"
    ]
    r = ratchets()
    assert {"transcendental-boundary", "base-ring", "mathlibext-namespace"} <= set(r), r
    # FAST MODE plan: conservative fallbacks.
    L = PAPER_LEAN
    tba = "scripts/transcendental-boundary-audit.py"
    deps = ({tba}, {"matrix-use-baseline.json", "transcendental-boundary-baseline.json"})
    assert plan("matrix-use", "scripts/matrix-use-ratchet.py", {L + "QOU/A.lean"}, *deps)[0] == "sparse"
    for c in (tba, "scripts/lean-qa.py", "scripts/matrix-use-ratchet.py",
              "docs/audits/matrix-use-baseline.json", "docs/audits/transcendental-boundary-baseline.json"):
        assert plan("matrix-use", "scripts/matrix-use-ratchet.py", {c}, *deps)[0] == "full", c
    assert plan("new-ratchet", "scripts/x.py", set(), set(), set())[0] == "full"
    ptt = ("transcendental-per-theorem", "scripts/transcendental-per-theorem-audit.py")
    assert plan(*ptt, {L + "QOU/A.lean"}, set(), set())[0] == "sparse"
    assert plan(*ptt, {L + "QOU/Transcendental/B.lean"}, set(), set())[0] == "full"
    assert plan("coev-routing", "s", {"folio/p/ch/x.md"}, set(), set())[0] == "skip"
    assert plan("coev-routing", "s", {L + "QOU/A.lean"}, set(), set())[0] == "full"
    assert plan("result-completeness", "s", {"docs/x.md"}, set(), set())[0] == "skip"
    assert plan("result-completeness", "s", {"test/attestations/block-qa/a.json"}, set(), set())[0] == "full"
    h, n = script_deps(['_s = importlib.util.spec_from_file_location(\n "t", ROOT / "scripts/h.py")\n'
                        'B = ROOT / "docs/audits/m-baseline.json"  # see scripts/prose.py'],
                       lambda rel: 'X = "h-exclusions.json"' if rel == "scripts/h.py" else "")
    assert h == {"scripts/h.py"} and {"m-baseline.json", "h-exclusions.json", "prose.py"} <= n, (h, n)
    with tempfile.TemporaryDirectory() as td:
        tdp = Path(td)
        stale_dir = tdp / "strangler-ratchet-base-v5-000000000000"
        fresh_dir = tdp / "strangler-ratchet-base-v5-111111111111"
        keep_dir = tdp / "strangler-ratchet-base-v5-222222222222"
        for d in (stale_dir, fresh_dir, keep_dir):
            d.mkdir()
            (d / ".done").write_text("ok")
        old_ts = 1_000_000.0
        now_ts = 1_003_600.0
        for p in (stale_dir, stale_dir / ".done", keep_dir, keep_dir / ".done"):
            os.utime(p, (old_ts, old_ts))
        for p in (fresh_dir, fresh_dir / ".done"):
            os.utime(p, (now_ts - 300.0, now_ts - 300.0))
        n_pruned = _prune_stale_base_caches(
            [tdp], keep_name=keep_dir.name, max_age_s=1800, now=now_ts
        )
        assert n_pruned == 1 and not stale_dir.exists(), n_pruned
        assert fresh_dir.exists() and keep_dir.exists()
    print("selftest ok")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--base")
    ap.add_argument("--warn", action="store_true", help="report, always exit 0")
    ap.add_argument("--quiet", action="store_true", help="print nothing when clean (hook)")
    ap.add_argument("--selftest", action="store_true")
    g = ap.add_mutually_exclusive_group()
    g.add_argument("--full", action="store_true",
                   help="whole trees for every ratchet (the default until the owner approves --fast)")
    g.add_argument("--fast", action="store_true",
                   help="small trees for per-file ratchets; skip untouched cross-file ratchets")
    ap.add_argument("-j", "--jobs", type=int, default=4,
                    help="ratchet processes at once (default 4; 1 = serial, as before 2026-12-26)")
    a = ap.parse_args()
    if a.selftest:
        return selftest()
    sha = resolve_base(a.base)
    # FAST MODE extracts the full merge-base tree only if some ratchet needs it.
    fast = a.fast and not a.full
    broot = base_tree(sha) if sha and not fast else None
    if sha is None or (broot is None and not fast):
        if a.quiet:
            return 0
        print("strangler-ratchet-diff: UNKNOWN — merge base not available (fetch origin/main)")
        return 0 if a.warn else 3
    bad = []
    rs = ratchets()
    holder = {"broot": broot}

    def get_broot():
        if holder["broot"] is None:
            holder["broot"] = base_tree(sha)
        return holder["broot"]
    try:
        bad = check_all(rs, broot, sha, jobs=max(1, a.jobs), fast=fast, get_broot=get_broot,
                        log=lambda m: print(m, file=sys.stderr))
    except RuntimeError as e:
        print(f"strangler-ratchet-diff: UNKNOWN — {e}")
        return 0 if a.warn else 3
    # Baseline growth reads only the baseline JSONs. Without the full base tree
    # (fast mode), read the base copies from git.
    bl_root, tmp_bl = holder["broot"], None
    if bl_root is None:
        bl_root = tmp_bl = Path(tempfile.mkdtemp(prefix="strangler-bl-"))
    try:
        for bl in sorted([*(ROOT / "docs/audits").glob("*baseline*.json"),
                          *(ROOT / "scripts").glob("*baseline*.json")]):
            rel = str(bl.relative_to(ROOT))
            if tmp_bl is not None:
                r = git("show", f"{sha}:{rel}")
                if r.returncode != 0:
                    continue
                (tmp_bl / rel).parent.mkdir(parents=True, exist_ok=True)
                (tmp_bl / rel).write_text(r.stdout)
            bad += [f"baseline: {x}  (baselines only shrink)"
                    for x in baseline_growth(bl_root, rel)]
    finally:
        if tmp_bl is not None:
            shutil.rmtree(tmp_bl, ignore_errors=True)
    return report(bad, sha, rs, a)


def renames_since(sha: str | None) -> dict:
    """{new path: old path} for files renamed between `sha` and HEAD. A ratchet
    prints a finding under the file's current path, so a block moved to another
    chapter would otherwise read as a new crossing even when the base carried
    the same finding under the old path.

    Renames are read commit by commit, not only from the net diff: a move that
    leaves an import shim at the old path (the Lean refactor, epic qou-tcvs)
    shows in the net diff as old-path-modified plus new-path-added, and only
    the commit that did the move shows it as a rename."""
    if not sha:
        return {}
    out = {}
    r = git("diff", "-M", "--name-status", "--diff-filter=R", sha, "HEAD")
    for line in r.stdout.splitlines() if r.returncode == 0 else []:
        parts = line.split("\t")
        if len(parts) == 3 and parts[0].startswith("R"):
            out[parts[2]] = parts[1]
    r = git("log", "-M", "--format=", "--name-status", "--diff-filter=R", f"{sha}..HEAD")
    for line in r.stdout.splitlines() if r.returncode == 0 else []:
        parts = line.split("\t")
        if len(parts) == 3 and parts[0].startswith("R"):
            new, old = parts[2], parts[1]
            out.setdefault(new, out.get(old, old))
    return out


def _renamed_from(path: str, renamed: dict) -> str | None:
    """Old path of `path`, written the way the ratchet wrote `path`. Ratchets
    print paths relative to different roots (`lean/X.lean`, `X.lean`), so match
    on a path suffix and carry the same prefix-stripping over to the old path."""
    if path in renamed:
        return renamed[path]
    for new, old in renamed.items():
        if new.endswith("/" + path):
            return _same_depth(old, new, path)
    return None


def _same_depth(old: str, new: str, path: str) -> str:
    """Strip from `old` the leading directories that `path` drops from `new`."""
    drop = new.count("/") - path.count("/")
    return old.split("/", drop)[-1] if drop > 0 else old


def new_findings(gid: str, head: dict, base: dict, renamed: dict) -> list:
    bad = []
    for key, n in sorted(head.items()):
        prev = base.get(key)
        if prev is None:
            old = _renamed_from(key[0], renamed)
            if old is not None:
                prev = base.get((old, key[1]))
        prev = prev or 0
        if n > prev:
            bad.append(f"{gid}: {key[0]}  {key[1]}" + (f"  ({prev} -> {n})" if n > 1 else ""))
    return bad


# Rough serial seconds per tree (measured 2026-12-26): longest jobs start first,
# so the wall time is about the longest single job, not the sum.
WEIGHT = {"transcendental-per-theorem": 341, "proved-result-axiom": 74,
          "transcendental-boundary": 60, "half-power": 37, "divided-power": 31,
          "nonexact-compute": 28, "coev-routing": 23, "local-classical": 23,
          "pre-transcription": 22, "base-ring": 21, "matrix-use": 20, "strangler-dodge": 19,
          "result-completeness": 7, "mathlibext-namespace": 3, "saddle-exactness": 3}


def _base_findings(broot: Path, gid: str, script: str) -> dict:
    memo = broot / f".findings-{gid}.json"
    if memo.exists():
        return {tuple(k.split("\t", 1)): v for k, v in json.loads(memo.read_text()).items()}
    b = (run_ratchet(broot, script) or ({}, ""))[0]  # absent at base: all new
    memo.write_text(json.dumps({"\t".join(k): v for k, v in b.items()}))
    return b


def _run_pool(jobs: dict, workers: int) -> dict:
    """{(gid, side): callable} -> {(gid, side): result}, longest job first.
    The work is in subprocesses, so threads are enough. The first failure is
    re-raised after the pool drains, as the serial loop would have raised it."""
    if workers <= 1:
        return {k: jobs[k]() for k in jobs}  # registry order, as before
    reg = list(jobs)
    order = sorted(reg, key=lambda k: -WEIGHT.get(k[0], 1))
    out, err = {}, {}
    with cf.ThreadPoolExecutor(max_workers=workers) as ex:
        futs = {ex.submit(jobs[k]): k for k in order}
        for f in cf.as_completed(futs):
            try:
                out[futs[f]] = f.result()
            except Exception as e:  # noqa: BLE001 - re-raised below
                err[futs[f]] = e
    if err:
        raise err[min(err, key=reg.index)]  # the one a serial run hits first
    return out


# ---------------------------------------------------------------------------
# FAST MODE (2026-12-26; analysis: strangler-hub-2026-12-26/ratchet-diff-speedup.md)
#
# A ratchet can only report a NEW or GREW line here if its head findings differ
# from its base findings, and they can only differ if one of its inputs changed.
#
# * PER_FILE ratchets: the finding for a file depends only on that file's path
#   and text, plus the ratchet's script, its helpers and its config JSON. Run
#   them on two small trees (scripts/, docs/audits/, and the changed files, at
#   base and at head): every finding on an unchanged file is the same on both
#   sides and could never be NEW or GREW.
# * GATED ratchets read across files (analytic names propagate between modules,
#   importers, the whole-tree declaration index): they keep the full trees, and
#   are skipped only when no path they scan changed.
# * transcendental-per-theorem's debt reads only lean/QOU/Transcendental/**;
#   its other output, bridge leaks, is per file. When nothing under
#   Transcendental/ changed it runs on the small trees (debt empty on both
#   sides, bridge leaks exact); otherwise on the full trees.
# * Any ratchet whose script, a helper it loads, scripts/lean-qa.py, this
#   script, or a file it names (baseline, exclusions, exceptions, the
#   named-choices register) changed runs on the full trees. A ratchet not
#   listed here runs on the full trees. A small-tree run that exits other than
#   0/1 is retried on the full trees. When in doubt, full.
# ---------------------------------------------------------------------------
PAPER_LEAN = "folio/quantum-observable-universe/lean/"
PER_FILE = {"transcendental-boundary", "divided-power", "base-ring", "saddle-exactness",
            "nonexact-compute", "named-choices", "local-classical", "matrix-use",
            "half-power", "strangler-dodge", "mathlibext-namespace", "pre-transcription"}
# gid -> path prefixes whose change forces the full trees (else: skip, or small
# trees for transcendental-per-theorem).
GATED = {
    "transcendental-per-theorem": (PAPER_LEAN + "QOU/Transcendental/",),
    "coev-routing": (PAPER_LEAN,),
    "result-completeness": ("folio/", "test/results/block-qa/", "test/attestations/block-qa/"),
    "proved-result-axiom": ("folio/", "test/results/block-qa/", "test/attestations/block-qa/"),
}
SPARSE_WHEN_UNGATED = {"transcendental-per-theorem"}
ALWAYS_FULL_ON = {"scripts/lean-qa.py", "scripts/strangler-ratchet-diff.py"}
SPARSE_DIRS = ["scripts", "docs/audits"]
NAME_TOKEN = re.compile(r"[\w.+-]+\.(?:json|py|md|txt|toml|ya?ml)\b")
# A helper is a script the ratchet loads: `spec_from_file_location("x", ROOT /
# "scripts/y.py")`, runpy, or a subprocess call. A script that is only named
# in prose is not followed, but its name still counts as an input.
LOADS = re.compile(r"(?:spec_from_file_location|run_path|subprocess\.\w+|import_module)"
                   r"\((?:[^()]|\([^()]*\))*?([\w.+-]+\.py)", re.S)


def script_deps(sources: list[str], read) -> tuple[set, set]:
    """(helper scripts, file basenames) that a ratchet's source names, following
    the helpers it loads. `read(rel)` returns a script's text or None."""
    helpers, names, todo = set(), set(), list(sources)
    while todo:
        text = todo.pop()
        names.update(tok.rsplit("/", 1)[-1] for tok in NAME_TOKEN.findall(text))
        for tok in LOADS.findall(text):
            rel = f"scripts/{tok.rsplit('/', 1)[-1]}"
            if rel not in helpers:
                t = read(rel)
                if t is not None:
                    helpers.add(rel)
                    todo.append(t)
    return helpers, names


def plan(gid: str, script: str, changed: set, helpers: set, names: set) -> tuple[str, str]:
    """('full' | 'sparse' | 'skip', reason) for one ratchet."""
    if gid not in PER_FILE and gid not in GATED:
        return "full", "not classified"
    hit = sorted(c for c in changed if c == script or c in helpers or c in ALWAYS_FULL_ON
                 or c.rsplit("/", 1)[-1] in names)
    if hit:
        return "full", f"input changed: {hit[0]}"
    if gid in PER_FILE:
        return "sparse", "per file"
    pref = GATED[gid]
    hit = sorted(c for c in changed if c.startswith(pref))
    if hit:
        return "full", f"scanned path changed: {hit[0]}"
    if gid in SPARSE_WHEN_UNGATED:
        return "sparse", "no Transcendental/ change: bridge leaks only"
    return "skip", "no scanned path changed"


def changed_paths(sha: str) -> tuple[set, set]:
    """(tracked paths that differ between `sha` and the working tree, both
    sides of a rename; untracked files under the ratchet tree)."""
    r = git("diff", "--no-renames", "--name-only", "-z", sha)
    if r.returncode != 0:
        raise RuntimeError(f"git diff {sha[:10]} failed: {r.stderr.strip()[-200:]}")
    tracked = {p for p in r.stdout.split("\0") if p}
    u = git("ls-files", "--others", "--exclude-standard", "-z", "--", *TREE)
    untracked = {p for p in u.stdout.split("\0") if p} if u.returncode == 0 else set()
    return tracked, untracked


def _git_add(root: Path, paths: list[str] | None) -> None:
    for cmd, inp in ((["git", "init", "-q"], None),
                     (["git", "add", "-A"] if paths is None
                      else ["git", "add", "-f", "--pathspec-from-file=-", "--pathspec-file-nul"],
                      None if paths is None else "\0".join(paths))):
        r = subprocess.run(cmd, cwd=root, capture_output=True, text=True, input=inp)
        if r.returncode != 0:
            raise RuntimeError(f"{' '.join(cmd)} in {root}: {r.stderr.strip()[-200:]}")


def sparse_trees(sha: str, tracked: set, untracked: set, work: Path) -> tuple[Path, Path]:
    """Two small trees: scripts/, docs/audits/ and the changed files, at `sha`
    (from git) and at the working tree (as the full-mode head run sees it:
    untracked files on disk, but only tracked files in the index)."""
    base, head = work / "base", work / "head"
    base.mkdir(parents=True)
    head.mkdir(parents=True)
    in_dirs = lambda p: any(p == d or p.startswith(d + "/") for d in SPARSE_DIRS)
    # Base: the commit's files under SPARSE_DIRS plus the changed files it has.
    ls = git("ls-tree", "-r", "-z", "--name-only", sha)
    if ls.returncode != 0:
        raise RuntimeError(f"git ls-tree {sha[:10]} failed")
    want = [p for p in ls.stdout.split("\0") if p and (in_dirs(p) or p in tracked)]
    env = {**os.environ, "GIT_INDEX_FILE": str(work / "base.idx")}
    for cmd, inp in ((["git", "read-tree", sha], None),
                     (["git", "checkout-index", f"--prefix={base}/", "-z", "--stdin"],
                      "\0".join(want))):
        r = subprocess.run(cmd, cwd=ROOT, env=env, capture_output=True, text=True, input=inp)
        if r.returncode != 0:
            raise RuntimeError(f"{' '.join(cmd[:2])}: {r.stderr.strip()[-200:]}")
    _git_add(base, None)
    # Head: the working tree's SPARSE_DIRS and changed files.
    for d in SPARSE_DIRS:
        if (ROOT / d).is_dir():
            shutil.copytree(ROOT / d, head / d, symlinks=True,
                            ignore=shutil.ignore_patterns("__pycache__"))
    for p in sorted(tracked | untracked):
        src = ROOT / p
        if in_dirs(p) or not (src.is_file() or src.is_symlink()):
            continue
        dst = head / p
        dst.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(src, dst, follow_symlinks=False)
    lsf = git("ls-files", "-z", "--", *SPARSE_DIRS)
    idx = {p for p in lsf.stdout.split("\0") if p} | (tracked - untracked)
    _git_add(head, sorted(p for p in idx if (head / p).is_file() or (head / p).is_symlink()))
    return base, head


class _Failed:
    """A small-tree run that failed: retried on the full trees, never PASS."""
    def __init__(self, err: Exception):
        self.err = err


def _soft(fn):
    def run():
        try:
            return fn()
        except Exception as e:  # noqa: BLE001 - the ratchet is retried on the full trees
            return _Failed(e)
    return run


def check_all(rs: dict, broot: Path | None, sha: str | None = None, jobs: int = 1, *,
              fast: bool = False, get_broot=None, log=None) -> list:
    """NEW/GREW lines over all ratchets, in registry order. Full mode: every
    ratchet on the whole head and base trees. Fast mode: see FAST MODE."""
    renamed = renames_since(sha)
    _RENAMES.update(renamed)
    modes = {gid: ("full", "full mode") for gid in rs}
    tmp = None
    try:
        if fast and sha:
            tracked, untracked = changed_paths(sha)
            changed = tracked | untracked
            cache = {}

            def read(rel):
                if rel not in cache:
                    head = ROOT / rel
                    txt = head.read_text(errors="replace") if head.is_file() else ""
                    r = git("show", f"{sha}:{rel}")
                    txt += "\n" + (r.stdout if r.returncode == 0 else "")
                    cache[rel] = txt if txt.strip() else None
                return cache[rel]
            for gid, script in rs.items():
                helpers, names = script_deps([read(script) or ""], read)
                modes[gid] = plan(gid, script, changed, helpers, names)
            if any(m == "sparse" for m, _ in modes.values()):
                tmp = Path(tempfile.mkdtemp(prefix="strangler-sparse-",
                                            dir=os.environ.get("TMPDIR", tempfile.gettempdir())))
                sbase, shead = sparse_trees(sha, tracked, untracked, tmp)

        def need_broot():
            nonlocal broot
            if broot is None:
                broot = get_broot() if get_broot else None
                if broot is None:
                    raise RuntimeError("merge-base tree not available")

        def jobs_for(gid, script, mode):
            if mode == "full":
                return {(gid, "head"): lambda: run_ratchet(ROOT, script),
                        (gid, "base"): lambda: _base_findings(broot, gid, script)}
            if mode == "sparse":
                return {(gid, "head"): _soft(lambda: run_ratchet(shead, script)),
                        (gid, "base"): _soft(lambda: (run_ratchet(sbase, script) or ({}, ""))[0])}
            return {}

        if any(m == "full" for m, _ in modes.values()):
            need_broot()
        work = {}
        for gid, script in rs.items():
            if not (ROOT / script).exists():
                continue  # absent at head: not run at all, as before
            work.update(jobs_for(gid, script, modes[gid][0]))
        res = _run_pool(work, jobs)
        retry = [gid for gid in rs if any(isinstance(res.get((gid, s)), _Failed)
                                          for s in ("head", "base"))]
        if retry:
            need_broot()
            more = {}
            for gid in retry:
                err = next(res[(gid, s)].err for s in ("head", "base")
                           if isinstance(res.get((gid, s)), _Failed))
                modes[gid] = ("full", f"small-tree run failed, retried: {str(err)[:120]}")
                more.update(jobs_for(gid, rs[gid], "full"))
            res.update(_run_pool(more, jobs))
        bad = []
        for gid in rs:
            h = res.get((gid, "head"))
            if h is None:
                continue
            bad += new_findings(gid, h[0], res[(gid, "base")], renamed)
        if log and fast:
            for m in ("full", "sparse", "skip"):
                g = [f"{gid} ({why})" if m == "full" else gid
                     for gid, (mm, why) in modes.items() if mm == m]
                if g:
                    log(f"strangler-ratchet-diff --fast: {m}: {', '.join(g)}")
        return bad
    finally:
        if tmp is not None:
            shutil.rmtree(tmp, ignore_errors=True)


def report(bad: list, sha: str, rs: dict, a) -> int:
    if not bad:
        if a.quiet:
            return 0
        print(f"strangler-ratchet-diff: clean vs {sha[:10]} ({len(rs)} ratchets: {', '.join(rs)})")
        return 0
    print(f"strangler-ratchet-diff: {len(bad)} new crossing(s) vs {sha[:10]}:")
    for x in bad:
        print("  " + x)
    print("Fix at the source (move behind QOU/Transcendental/, restate over a generic ring,"
          " use the Mathlib namespace). Never grow a baseline. Skill: strangler-guard.")
    return 0 if a.warn else 1


if __name__ == "__main__":
    sys.exit(main())
