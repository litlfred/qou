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
    python3 scripts/strangler-ratchet-diff.py --selftest

The ratchets run in a pool of `--jobs` worker processes (default 4; 2026-12-26).
Head and base runs of every ratchet are independent jobs, started longest first;
the findings are assembled in the registry order afterwards, so the output and
the verdict are the same text as a serial run. A ratchet that fails (exit other
than 0/1, timeout) fails the whole run exactly as before.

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


def _git_renamed_from(k: str, dropped: set[str]) -> str | None:
    """If baseline key `k` corresponds to a tracked file renamed in git history
    from a dropped baseline key `old_k in dropped`, return `old_k`."""
    if not dropped:
        return None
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
    ap.add_argument("-j", "--jobs", type=int, default=4,
                    help="ratchet processes at once (default 4; 1 = serial, as before 2026-12-26)")
    a = ap.parse_args()
    if a.selftest:
        return selftest()
    sha = resolve_base(a.base)
    broot = base_tree(sha) if sha else None
    if broot is None:
        if a.quiet:
            return 0
        print("strangler-ratchet-diff: UNKNOWN — merge base not available (fetch origin/main)")
        return 0 if a.warn else 3
    bad = []
    rs = ratchets()
    try:
        bad = check_all(rs, broot, sha, jobs=max(1, a.jobs))
    except RuntimeError as e:
        print(f"strangler-ratchet-diff: UNKNOWN — {e}")
        return 0 if a.warn else 3
    for bl in sorted([*(ROOT / "docs/audits").glob("*baseline*.json"),
                      *(ROOT / "scripts").glob("*baseline*.json")]):
        bad += [f"baseline: {x}  (baselines only shrink)"
                for x in baseline_growth(broot, str(bl.relative_to(ROOT)))]
    return report(bad, sha, rs, a)


def renames_since(sha: str | None) -> dict:
    """{new path: old path} for files git sees as renamed between `sha` and
    HEAD. A ratchet prints a finding under the file's current path, so a block
    moved to another chapter would otherwise read as a new crossing even when
    the base carried the same finding under the old path."""
    if not sha:
        return {}
    r = git("diff", "-M", "--name-status", "--diff-filter=R", sha, "HEAD")
    out = {}
    for line in r.stdout.splitlines() if r.returncode == 0 else []:
        parts = line.split("\t")
        if len(parts) == 3 and parts[0].startswith("R"):
            out[parts[2]] = parts[1]
    return out


def new_findings(gid: str, head: dict, base: dict, renamed: dict) -> list:
    bad = []
    for key, n in sorted(head.items()):
        prev = base.get(key)
        if prev is None and key[0] in renamed:
            prev = base.get((renamed[key[0]], key[1]))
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


def check_all(rs: dict, broot: Path, sha: str | None = None, jobs: int = 1) -> list:
    renamed = renames_since(sha)
    work = {}
    for gid, script in rs.items():
        if not (ROOT / script).exists():
            continue  # absent at head: not run at all, as before
        work[(gid, "head")] = (lambda s=script: run_ratchet(ROOT, s))
        work[(gid, "base")] = (lambda g=gid, s=script: _base_findings(broot, g, s))
    res = _run_pool(work, jobs)
    bad = []
    for gid in rs:
        h = res.get((gid, "head"))
        if h is None:
            continue
        bad += new_findings(gid, h[0], res[(gid, "base")], renamed)
    return bad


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
