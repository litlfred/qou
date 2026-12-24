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
A source marked ~ is a folder of named entries: a change there keeps only the
files of the entries it touches, instead of the whole path. A source marked = is
a folder of files with one page each, at the file's own path below the site path:
a change there keeps the pages of the changed files. A source marked @ is a folder
of content blocks with one page each, named by the @id in the block's .jsonld node:
a change to a block's .ts, .md or .jsonld keeps that block's page. Last, the
navigation files (assets/navbar/rail-<hash>.js) that no remaining page names go too.
The path's own index.html is always kept (with a /* path, every folder's own), so the build's coverage check finds
every declared page. The main site is never touched. When
the branch, its merge base or the live file list is unknown, nothing is removed.
"""
import argparse
import fnmatch
import os
import re
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
RULES = ROOT / "scripts/site-preview-borrow.txt"
MAIN = "main"
BLOCK_ID = re.compile(r'"@id": *"papers/[^/"]+/blocks/([^"/]+)"')
MARKS = "~=@"


def git(*args, cwd=ROOT):
    r = subprocess.run(["git", *args], cwd=cwd, capture_output=True, text=True)
    return r.stdout if r.returncode == 0 else None


def read_text(path):
    return path.read_text() if path.is_file() else ""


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


def entry_name(glob, path):
    """The entry of a ~glob source a changed path belongs to: library/<name>/meta.json, references/<name>.json."""
    head = path[len(glob.split("*", 1)[0]):].split("/", 1)
    return head[0] if len(head) > 1 else head[0].rsplit(".", 1)[0]


def changed_entries(sources, changed):
    return {entry_name(g, c) for g in (s[1:] for s in sources if s[0] == "~") for c in changed if fnmatch.fnmatchcase(c, g)}


def changed_paths(sources, changed):
    """The page folders of the changed files below a =glob source: each file's path without its extension."""
    return {c.rsplit(".", 1)[0] for s in sources if s[0] == "=" for c in changed if fnmatch.fnmatchcase(c, s[1:])}


def changed_flat_stems(sources, changed):
    """The relative stems of changed files below a =glob source, for flat single-page outputs
    such as `attestation/block-qa/<path>.{html,jsonld}` from `test/attestations/block-qa/<path>.attestations.json`."""
    out = set()
    for s in sources:
        if s[0] != "=":
            continue
        glob_pat = s[1:]
        prefix = glob_pat.split("*", 1)[0]
        for c in changed:
            if not fnmatch.fnmatchcase(c, glob_pat):
                continue
            sub = c[len(prefix):] if c.startswith(prefix) else c
            if sub.endswith(".attestations.json"):
                out.add(sub[: -len(".attestations.json")])
            elif "." in sub.rsplit("/", 1)[-1]:
                out.add(sub.rsplit(".", 1)[0])
            else:
                out.add(sub)
    return out


def changed_blocks(sources, changed, read=read_text):
    """The page names of the blocks changed below a @glob source, from the @id of each block's .jsonld node."""
    out = set()
    for stem in {c.rsplit(".", 1)[0] for s in sources if s[0] == "@" for c in changed
                 if fnmatch.fnmatchcase(c, s[1:]) and c.endswith((".ts", ".md", ".jsonld"))}:
        out.update(BLOCK_ID.findall(read(ROOT / f"{stem}.jsonld"))[:1])
    return out


def drop_unused_rails(site, live, dry=False, log=print):
    """Remove navigation files that no remaining page names and the live site lacks; returns the bytes removed."""
    rails = {f.stem: f for f in (site / "assets/navbar").glob("rail-*.js") if f.relative_to(site).as_posix() not in live}
    if not rails:
        return 0
    name = re.compile(rb"rail-[a-z0-9]+")
    for page in site.rglob("*.html"):
        for hit in set(name.findall(page.read_bytes())):
            rails.pop(hit.decode(), None)
    size = sum(f.stat().st_size for f in rails.values())
    if not dry:
        for f in rails.values():
            f.unlink()
    log(f"  removed  assets/navbar: {len(rails)} navigation file(s) no remaining page uses, {size / 1e6:.1f} MB")
    return size


def current_branch():
    return os.environ.get("GITHUB_REF_NAME") or (git("rev-parse", "--abbrev-ref", "HEAD") or "").strip()


def trim(site, rules, changed, live, dry=False, log=print, read=read_text):
    """Remove what `rules` allow from `site`; returns the bytes removed."""
    total = 0
    for pattern, sources in rules:
        hit = changed_source([s for s in sources if s[0] not in MARKS], changed)
        if hit:
            log(f"  kept     {pattern}: the branch changes {hit}")
            continue
        entries = changed_entries(sources, changed) | changed_blocks(sources, changed, read)
        pages = changed_paths(sources, changed)
        flat_stems = changed_flat_stems(sources, changed)
        n_changed = len(entries) + len(pages)
        n = size = kept = 0
        for top in sorted(site.glob(pattern)):
            for f in [top] if top.is_file() else sorted(top.rglob("*")):
                if f.is_symlink() or not f.is_file() or f in (top / "index.html", top.parent / "index.html"):
                    continue
                if f.relative_to(site).as_posix() not in live:
                    continue
                rel = f.relative_to(top).as_posix()
                rel_stem = rel.rsplit(".", 1)[0] if "." in rel.rsplit("/", 1)[-1] else rel
                if ((entries and entries & {*f.relative_to(top).parts, f.stem})
                        or any(f"/{p}/" in f"/{rel}" for p in pages)
                        or (flat_stems and rel_stem in flat_stems)):
                    kept += 1
                    continue
                n, size = n + 1, size + f.stat().st_size
                if not dry:
                    f.unlink()
        log(f"  borrowed {pattern}: {n} file(s), {size / 1e6:.1f} MB"
            + (f"; {kept} kept for {n_changed} changed entr{'y' if n_changed == 1 else 'ies'}" if n_changed else ""))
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
        # A /* path keeps its own index page and that of each folder below it.
        for p in ("t/index.html", "t/q/index.html", "t/q/one/index.html", "t/q/index.json"):
            (site / p).parent.mkdir(parents=True, exist_ok=True)
            (site / p).write_text("x")
        trim(site, [("t/*", [])], [], {"t/index.html", "t/q/index.html", "t/q/one/index.html", "t/q/index.json"}, log=lambda _: None)
        got = {p.relative_to(site).as_posix() for p in (site / "t").rglob("*") if p.is_file()}
        assert got == {"t/index.html", "t/q/index.html"}, got
    with tempfile.TemporaryDirectory() as d:
        site = Path(d)
        pages = ["r/index.html", "r/k1/index.html", "r/k2/index.html", "r/k3.jsonld", "p/index.html"]
        for p in pages:
            (site / p).parent.mkdir(parents=True, exist_ok=True)
            (site / p).write_text("rail-aa" if p == "r/k1/index.html" else "rail-bb")
        (site / "assets/navbar").mkdir(parents=True)
        for r in ("rail-aa", "rail-bb", "rail-cc", "rail-dd"):
            (site / f"assets/navbar/{r}.js").write_text("x")
        rules = [("r", ["~refs/*", "~lib/*", "lock.json"])]
        live = {*pages, "assets/navbar/rail-dd.js"}
        trim(site, rules, ["lock.json"], live, log=lambda _: None)
        assert (site / "r/k1/index.html").exists()
        trim(site, rules, ["refs/k3.json", "lib/k2/meta.json"], live, log=lambda _: None)
        drop_unused_rails(site, live, log=lambda _: None)
        got = {p.relative_to(site).as_posix() for p in site.rglob("*") if p.is_file()}
        # The changed entries k2 and k3 stay, k1 goes and takes its navigation file with it; a file the
        # live site has is never dropped as unused.
        assert got == {"r/index.html", "r/k2/index.html", "r/k3.jsonld", "p/index.html",
                       "assets/navbar/rail-bb.js", "assets/navbar/rail-dd.js"}, got
    with tempfile.TemporaryDirectory() as d:
        site = Path(d)
        pages = ["q/index.html", "q/o/index.html", "q/o/t/a.att/index.html", "q/o/t/b.att/index.html",
                 "v/p/blocks/index.html", "v/p/blocks/prop-x/index.html", "v/p/blocks/def-y/index.html"]
        for p in pages:
            (site / p).parent.mkdir(parents=True, exist_ok=True)
            (site / p).write_text("x")
        # One page per file at the file's path; one page per block at its @id. Only what changed stays.
        rules = [("q/*", ["=t/*"]), ("v/*/blocks", ["@folio/*", "folio/*.lean"])]
        changed = ["t/a.att.json", "folio/ch/one.md"]
        trim(site, rules, changed, set(pages), log=lambda _: None,
             read=lambda p: '{"@id": "papers/p/blocks/prop-x", "uses": []}' if p.name == "one.jsonld" else "")
        got = {p.relative_to(site).as_posix() for p in site.rglob("*") if p.is_file()}
        assert got == {"q/index.html", "q/o/index.html", "q/o/t/a.att/index.html", "v/p/blocks/index.html",
                       "v/p/blocks/prop-x/index.html"}, got
    with tempfile.TemporaryDirectory() as d:
        site = Path(d)
        pages = [
            "attestation/block-qa/folio/qou/ch1/a.html",
            "attestation/block-qa/folio/qou/ch1/a.jsonld",
            "attestation/block-qa/folio/qou/ch1/b.html",
            "attestation/block-qa/folio/qou/ch1/b.jsonld",
            "v0/library/0110001v3/blocks/lem-1/index.html",
            "v0/library/0307092v2/blocks/lem-2/index.html",
            "zh/quantum-observable-universe/index.html",
            "zh/quantum-observable-universe/index.hydrated.html",
        ]
        for p in pages:
            (site / p).parent.mkdir(parents=True, exist_ok=True)
            (site / p).write_text("x")
        rules = [
            ("attestation", ["=test/attestations/*", "index.lock.json"]),
            ("v0/library", ["~library/*", "index.lock.json"]),
            ("zh/*", ["translations/*", "index.lock.json"]),
        ]
        changed = [
            "test/attestations/block-qa/folio/qou/ch1/a.attestations.json",
            "library/0110001v3/meta.json",
        ]
        trim(site, rules, changed, set(pages), log=lambda _: None)
        got = {p.relative_to(site).as_posix() for p in site.rglob("*") if p.is_file()}
        # Flat attestation keeps only a.{html,jsonld}; v0/library keeps only 0110001v3; zh/* keeps index.html
        # for coverage and borrows the large index.hydrated.html when translations/* did not change.
        assert got == {
            "attestation/block-qa/folio/qou/ch1/a.html",
            "attestation/block-qa/folio/qou/ch1/a.jsonld",
            "v0/library/0110001v3/blocks/lem-1/index.html",
            "zh/quantum-observable-universe/index.html",
        }, got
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
    site, live = a.site.resolve(), set(listing.split("\0"))
    total = trim(site, read_rules(a.rules), diff.splitlines(), live, a.dry_run)
    total += drop_unused_rails(site, live, a.dry_run)
    print(f"site-preview-trim: {total / 1e6:.1f} MB left to the live site")
    return 0


if __name__ == "__main__":
    sys.exit(main())
