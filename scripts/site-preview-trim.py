#!/usr/bin/env python3
"""site-preview-trim: leave out of a preview the whole-site data its branch did not change.

    python3 -I scripts/site-preview-trim.py --site DIR [--rules FILE] [--branch NAME] [--dry-run]
    python3 -I scripts/site-preview-trim.py --selftest

A preview is published at branches/<slug>/ and stores only the files that differ
from the live site; its service worker reads every other file from the live copy
(cat-harness-tools staging-share.ts). The publisher refuses a preview that stores
more than 200 MB. Whole-site data (the work plan, the bibliography, the API docs,
the Word exports) is rebuilt from main's state on every run, so it differs from
the live copy whatever the branch changed, and by 2026-12-22 it alone took every
preview past the limit.

scripts/site-preview-borrow.txt names that data, each path with the sources it is
built from. This step removes a path from the build when
  - the build is a preview (the branch is not main), and
  - the branch changed none of the path's sources since it left main, and
  - the live site has the same file, so the preview still serves one.
The path's own index.html is always kept, so the build's coverage check finds
every declared page. The main site is never touched. When
the branch, its merge base or the live file list is unknown, nothing is removed.
"""
import argparse
import fnmatch
import os
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
RULES = ROOT / "scripts/site-preview-borrow.txt"
MAIN = "main"


def git(*args, cwd=ROOT):
    r = subprocess.run(["git", *args], cwd=cwd, capture_output=True, text=True)
    return r.stdout if r.returncode == 0 else None


def read_rules(path):
    """[(site path, [source globs])]; a rule with source `-` has no source in the branch."""
    out = []
    for n, line in enumerate(Path(path).read_text().splitlines(), 1):
        line = line.split("#", 1)[0].split()
        if not line:
            continue
        if len(line) < 2:
            raise SystemExit(f"{path}:{n}: a site path needs its sources, or `-` for none")
        out.append((line[0], [s for s in line[1:] if s != "-"]))
    return out


def changed_source(sources, changed):
    return next((c for c in changed for s in sources if fnmatch.fnmatchcase(c, s)), None)


def current_branch():
    return os.environ.get("GITHUB_REF_NAME") or (git("rev-parse", "--abbrev-ref", "HEAD") or "").strip()


def trim(site, rules, changed, live, dry=False, log=print):
    """Remove what `rules` allow from `site`; returns the bytes removed."""
    total = 0
    for pattern, sources in rules:
        hit = changed_source(sources, changed)
        if hit:
            log(f"  kept     {pattern}: the branch changes {hit}")
            continue
        n = size = 0
        for top in sorted(site.glob(pattern)):
            for f in [top] if top.is_file() else sorted(top.rglob("*")):
                if f.is_symlink() or not f.is_file() or f == top / "index.html":
                    continue
                if f.relative_to(site).as_posix() not in live:
                    continue
                n, size = n + 1, size + f.stat().st_size
                if not dry:
                    f.unlink()
        log(f"  borrowed {pattern}: {n} file(s), {size / 1e6:.1f} MB")
        total += size
    return total


def selftest():
    with tempfile.TemporaryDirectory() as d:
        site = Path(d)
        for p in ("a/index.html", "a/sub/index.html", "a/data.json", "a/new.json", "b/x.bib", "c/y.json"):
            (site / p).parent.mkdir(parents=True, exist_ok=True)
            (site / p).write_text("x")
        live = {"a/index.html", "a/sub/index.html", "a/data.json", "b/x.bib", "c/y.json"}
        rules = [("a", []), ("b/*.bib", ["library/*"])]
        trim(site, rules, ["library/k/meta.json"], live, log=lambda _: None)
        got = {p.relative_to(site).as_posix() for p in site.rglob("*") if p.is_file()}
        # a/data.json and the page below a/ go; a/'s own index, a file the live site lacks, a path whose
        # source changed and a path no rule names all stay.
        assert got == {"a/index.html", "a/new.json", "b/x.bib", "c/y.json"}, got
        trim(site, rules, [], live, log=lambda _: None)
        assert not (site / "b/x.bib").exists()
    read_rules(RULES)
    print("site-preview-trim: selftest ok")


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--site", type=Path)
    ap.add_argument("--rules", type=Path, default=RULES)
    ap.add_argument("--branch")
    ap.add_argument("--dry-run", action="store_true")
    ap.add_argument("--selftest", action="store_true")
    a = ap.parse_args()
    if a.selftest:
        return selftest()
    if not a.site:
        ap.error("--site is required")
    branch = a.branch or current_branch()
    if branch in ("", "HEAD", MAIN):
        print(f"site-preview-trim: nothing to do ({branch or 'unknown branch'} is not a preview)")
        return 0
    base = (git("merge-base", "HEAD", f"origin/{MAIN}") or "").strip()
    diff = git("diff", "--name-only", base, "HEAD") if base else None
    listing = git("ls-tree", "-r", "-z", "--name-only", "origin/gh-pages")
    if diff is None or not listing:
        print(f"::warning::site-preview-trim: nothing removed: {'no live file list (origin/gh-pages)' if diff is not None else 'no merge base with main'}")
        return 0
    print(f"site-preview-trim: preview of {branch}; the live site serves what is borrowed")
    total = trim(a.site.resolve(), read_rules(a.rules), diff.splitlines(), set(listing.split("\0")), a.dry_run)
    print(f"site-preview-trim: {total / 1e6:.1f} MB left to the live site")
    return 0


if __name__ == "__main__":
    sys.exit(main())
