#!/usr/bin/env python3
"""site-render-qa.py — render QA over the PUBLISHED site (gh-pages), warn-only.

    python3 -I scripts/site-render-qa.py --out-dir test/results/site-qa \
        [--git-dir DIR] [--ref origin/gh-pages] [--no-fetch] \
        [--baseline docs/qa/site-render-baseline.json] [--write-baseline] \
        [--hydration N | --no-hydration]

Bean qou-uirq, UI milestone qou-ufju (owner card 2026-12-11, "The qou site
(all of it)"). It is a QA writer (qou.json `qa.writers`, id `site-render-qa`,
axis `site-build`), so it runs after a merge with the other writers
(scripts/qa-publish-local.sh, or compute-qa.yml) and its records are drawn on
the integrated QA page, /en/qa/, in the "Site build" section. It never blocks
a merge (gate rule: only merge:guard, the KG JSON-LD check and a new strangler
crossing block), and it exits 0 whenever it wrote its records.

It reads gh-pages with git plumbing, never a checkout: a depth-1 fetch of the
branch into a bare cache (--git-dir, default ~/.cache/qou-site-qa/gh-pages.git;
about 500 MB and 40 s the first time, an incremental fetch after that). The
published host litlfred.github.io is not needed, and is not reachable from
cloud sessions.

One record per check, `<out-dir>/<check>.json`, in the shared QA vocabulary:
  hydration             a page that, opened in headless Chromium from the
                        gh-pages tree, still shows a "Loading…" placeholder,
                        throws an uncaught error, or asks the site for a file
                        it does not have (the "loading..." the owner saw on
                        2026-12-01). A sample of pages, see --hydration. Needs
                        node and Playwright (scripts/site-hydration-qa.mjs);
                        without them the record says "unknown", never 0.
  missing_block_pages   a block whose KG node (folio/**/<block>.jsonld, @id
                        papers/<doc>/blocks/<id>) has no
                        v0/papers/<doc>/blocks/<id>/index.html (qou-ur83)
  leaked_markers        a heading whose text starts with a margin marker
                        (∀ ∇ ✎ +) (qou-k8q6)
  unresolved_values     a raw `:val[` or `{{ qou.` token left in a page
                        (qou-h59j)
  dead_internal_links   an href/src inside the site that names no file,
                        counted once per page and link
  missing_translations  per locale (ar es fr ru zh): an English page whose
                        directory some locale translates, with no page in this
                        locale. A directory no locale translates is not
                        counted (publishUntranslated is true); the record also
                        gives the translated share of the whole site.

The ratchet: each count is compared with the committed baseline. A count above
its baseline is a `warn` result (and a GitHub `::warning::`); at or below, the
ratchet passes. When a count falls, lower the baseline with --write-baseline
and commit it, so the counts only go down.

Ported from the draft in PR #13495 (branch claude/gallant-cori-jzim8b).
"""
from __future__ import annotations

import argparse
import datetime
import hashlib
import html
import json
import os
import pathlib
import posixpath
import re
import shutil
import subprocess
import sys
import tempfile
import threading
from urllib.parse import unquote, urlsplit

ROOT = pathlib.Path(__file__).resolve().parent.parent
LOCALES = ("ar", "es", "fr", "ru", "zh")
SKIP_PREFIXES = ("branches/", "STAGING/", "drafts/", "_render-log/")
SITE_HOSTS = ("litlfred.github.io",)
SITE_BASE = "/qou/"
SCHEMA = "qou-site-render-qa/v1"
CHECKS = ("hydration", "missing_block_pages", "leaked_markers", "unresolved_values",
          "dead_internal_links", "missing_translations")
TITLES = {
    "hydration": "Pages that do not finish loading in a browser",
    "missing_block_pages": "Blocks with no page at their IRI",
    "leaked_markers": "Headings that start with a margin marker",
    "unresolved_values": "Raw :val[…] or {{ qou.… }} tokens left in pages",
    "dead_internal_links": "Links inside the site that lead nowhere",
    "missing_translations": "Pages missing in a locale that translates their directory",
}
FINDINGS = 200  # examples kept per check, in the record

HREF_RE = re.compile(rb"""\s(?:href|src)\s*=\s*["']([^"'#?][^"']*)["']""", re.I)
HEAD_RE = re.compile(rb"<h([1-6])\b[^>]*>(.*?)</h\1>", re.I | re.S)
TAG_RE = re.compile(r"<[^>]+>")
SCRIPT_RE = re.compile(rb"<(script|style)\b.*?</\1>", re.I | re.S)
MARKER_RE = re.compile(r"^\s*[∀∇✎+]\s")
VALUE_RE = re.compile(rb":val\[|\{\{\s*qou\.")
# An unresolved cross-document ref published as a link: `<doc-slug>:<kind>:<label>`.
XREF_RE = re.compile(r"^[a-z0-9]+(?:-[a-z0-9]+)+:[a-z]+[:-]")
# Pages whose prose QUOTES the tokens and markers (the work plan, the
# platform's own documentation, the directory): not leaks, so not counted.
PROSE_SECTIONS = {"beans", "rust-api", "python-api", "cat-harness", "cat-harness-tools",
                  "folio-assistant-core", "folio-assistant-sci"}


def is_prose(page: str) -> bool:
    parts = page.split("/")
    if parts[0] == "directory":
        return True
    return len(parts) > 2 and parts[0] in ("en",) + LOCALES and parts[1] in PROSE_SECTIONS


def git(gd: str, *args: str, **kw) -> subprocess.CompletedProcess:
    return subprocess.run(["git", "--git-dir", gd, *args], capture_output=True, **kw)


def fetch(gd: str, remote: str) -> bool:
    if not pathlib.Path(gd, "HEAD").is_file():
        pathlib.Path(gd).mkdir(parents=True, exist_ok=True)
        subprocess.run(["git", "init", "-q", "--bare", gd], check=True)
    r = git(gd, "fetch", "-q", "--depth", "1", remote, "+gh-pages:refs/remotes/origin/gh-pages")
    if r.returncode:
        # No record is written, so the page reads the site-build axis as
        # unknown; a missing network is not a failure to compute.
        print(f"site-render-qa: could not fetch gh-pages from {remote}: {r.stderr.decode().strip()}"
              " — no record written, the site-build axis reads unknown")
        return False
    return True


def tree(gd: str, ref: str) -> dict[str, str]:
    out = git(gd, "ls-tree", "-r", "-z", ref, check=True).stdout
    files: dict[str, str] = {}
    for ent in out.split(b"\0"):
        if not ent:
            continue
        meta, path = ent.split(b"\t", 1)
        _mode, typ, sha = meta.split()
        if typ == b"blob":
            files[path.decode("utf-8", "replace")] = sha.decode()
    return files


def blobs(gd: str, shas: list[str]):
    """Yield blob bytes in order, over one `git cat-file --batch`."""
    p = subprocess.Popen(["git", "--git-dir", gd, "cat-file", "--batch"],
                         stdin=subprocess.PIPE, stdout=subprocess.PIPE)
    assert p.stdin and p.stdout

    def feed():
        for s in shas:
            p.stdin.write(s.encode() + b"\n")
        p.stdin.close()

    threading.Thread(target=feed, daemon=True).start()
    for _ in shas:
        header = p.stdout.readline().split()
        size = int(header[2])
        data = p.stdout.read(size)
        p.stdout.read(1)
        yield data
    p.wait()


def resolve(page: str, link: str, files: dict[str, str]) -> str | None:
    """The tree path a link names, '' when it is outside the site, None when dead."""
    u = urlsplit(link)
    if u.scheme and u.scheme not in ("http", "https"):
        # mailto:, javascript:, data:, about:blank (an iframe placeholder), …
        # A cross-paper ref left as `slug:kind:label` also parses as a scheme.
        return None if XREF_RE.match(link) else ""
    if u.scheme in ("http", "https"):
        if u.netloc not in SITE_HOSTS or not u.path.startswith(SITE_BASE):
            return ""
        path = u.path[len(SITE_BASE):]
    elif link.startswith("//"):
        return ""
    elif u.path.startswith("/"):
        if not u.path.startswith(SITE_BASE):
            return ""
        path = u.path[len(SITE_BASE):]
    else:
        path = posixpath.join(posixpath.dirname(page), u.path)
    path = posixpath.normpath(unquote(path)).lstrip("/")
    if path in (".", ""):
        return "index.html"
    if path.startswith(".."):
        return ""  # above the site root: another project's pages
    for cand in (path, path + "/index.html", path + ".html"):
        if cand in files:
            return cand
    return None


def hydration_sample(pages: list[str], files: dict[str, str], n: int) -> list[str]:
    """English landing pages (en/ and each en/<section>/), the root landing
    pages, 25 block pages, each locale's landing pages, then more block pages;
    block pages are chosen by a hash of their path (stable from run to run,
    spread over all papers). n in all."""
    def landing(prefix: str) -> list[str]:
        return [p for p in pages if p.endswith("index.html") and p.startswith(prefix)
                and p.count("/") <= prefix.count("/") + 1]
    root = [p for p in pages if p.endswith("index.html") and p.count("/") <= 1
            and p.split("/")[0] not in ("en",) + LOCALES]
    blocks = sorted((p for p in pages if p.startswith("v0/papers/") and "/blocks/" in p
                     and p.endswith("/index.html")),
                    key=lambda p: hashlib.sha1(p.encode()).hexdigest())
    out: list[str] = []
    order = landing("en/") + root + blocks[:25] + [x for loc in LOCALES for x in landing(loc + "/")] + blocks[25:]
    for p in order:
        if len(out) >= n:
            break
        if p not in out:
            out.append(p)
    return out


def run_hydration(gd: str, ref: str, sample: list[str]) -> dict | None:
    """Run scripts/site-hydration-qa.mjs over the sample; None when node or
    Playwright is missing (the record then reads unknown)."""
    node = shutil.which("node")
    script = ROOT / "scripts" / "site-hydration-qa.mjs"
    if not node or not script.is_file():
        return None
    with tempfile.TemporaryDirectory() as tmp:
        lst = pathlib.Path(tmp, "pages.txt")
        lst.write_text("\n".join(sample) + "\n", encoding="utf-8")
        out = pathlib.Path(tmp, "hydration.json")
        r = subprocess.run([node, str(script), "--git-dir", gd, "--ref", ref,
                            "--pages", str(lst), "--out", str(out)],
                           capture_output=True, text=True, timeout=3600)
        sys.stderr.write(r.stderr[-2000:])
        if r.returncode == 3 or not out.is_file():
            return None  # Playwright not installed here
        return json.loads(out.read_text(encoding="utf-8"))


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--out-dir", type=pathlib.Path, required=True)
    ap.add_argument("--git-dir", default=os.path.expanduser(
        os.environ.get("SITE_QA_GIT_DIR", "~/.cache/qou-site-qa/gh-pages.git")))
    ap.add_argument("--remote", default=os.environ.get("SITE_QA_REMOTE", ""))
    ap.add_argument("--ref", default="refs/remotes/origin/gh-pages")
    ap.add_argument("--no-fetch", action="store_true")
    ap.add_argument("--baseline", type=pathlib.Path, default=ROOT / "docs/qa/site-render-baseline.json")
    ap.add_argument("--write-baseline", action="store_true")
    ap.add_argument("--hydration", type=int, default=int(os.environ.get("SITE_QA_HYDRATION", "100")),
                    help="pages to open in a browser (default 100)")
    ap.add_argument("--no-hydration", action="store_true")
    a = ap.parse_args()

    gd = a.git_dir
    if not a.no_fetch:
        remote = a.remote or (subprocess.run(["git", "-C", str(ROOT), "remote", "get-url", "origin"],
                                             capture_output=True, text=True).stdout.strip()
                              or "https://github.com/litlfred/qou")
        if not fetch(gd, remote):
            return 0
    sha = git(gd, "rev-parse", a.ref, text=True).stdout.strip()
    files = tree(gd, a.ref)
    pages = sorted(p for p in files if p.endswith(".html") and not p.startswith(SKIP_PREFIXES))
    found: dict[str, list[dict]] = {c: [] for c in CHECKS}
    counts: dict[str, int | None] = {c: 0 for c in CHECKS}

    def hit(check: str, where: str, detail: str, n: int = 1) -> None:
        counts[check] += n
        if len(found[check]) < FINDINGS:
            found[check].append({"where": where, "detail": detail})

    # Block pages, from the KG nodes in this checkout.
    for node in sorted((ROOT / "folio").glob("*/**/*.jsonld")):
        try:
            iri = json.loads(node.read_text(encoding="utf-8")).get("@id", "")
        except (OSError, json.JSONDecodeError, AttributeError):
            continue
        if isinstance(iri, str) and iri.startswith("papers/") and "/blocks/" in iri:
            if f"v0/{iri}/index.html" not in files:
                hit("missing_block_pages", f"v0/{iri}/", f"no page for {node.relative_to(ROOT)}")

    # Headings, values and links: one pass over every page.
    for page, data in zip(pages, blobs(gd, [files[p] for p in pages])):
        body = SCRIPT_RE.sub(b"", data)
        prose = is_prose(page)
        for _lvl, inner in ([] if prose else HEAD_RE.findall(body)):
            text = html.unescape(TAG_RE.sub("", inner.decode("utf-8", "replace"))).strip()
            if MARKER_RE.match(text):
                hit("leaked_markers", page, text[:80])
        n = 0 if prose else len(VALUE_RE.findall(body))
        if n:
            hit("unresolved_values", page, f"{n} raw token(s)", n)
        dead_here: set[str] = set()
        for raw in HREF_RE.findall(data):
            link = html.unescape(raw.decode("utf-8", "replace")).strip()
            if "{" in link or "$" in link:
                continue  # a template in an inline script or attribute
            if link not in dead_here and resolve(page, link, files) is None:
                dead_here.add(link)
                hit("dead_internal_links", page, link)

    # Translations, by directory: a directory counts once any locale has a page in it.
    en = [p for p in pages if p.startswith("en/")]
    translated_dirs = {posixpath.dirname(p.split("/", 1)[1]) for p in pages
                       if p.split("/")[0] in LOCALES and "/" in p}
    expected = [p for p in en if posixpath.dirname(p[3:]) in translated_dirs
                or (p.endswith("index.html") and p.count("/") <= 2)]  # every section's landing page
    per_locale: dict[str, int] = {}
    for loc in LOCALES:
        miss = [p for p in expected if f"{loc}/{p[3:]}" not in files]
        per_locale[loc] = len(miss)
        for p in miss:
            hit("missing_translations", f"{loc}/{p[3:]}", f"no {loc} page for {p}")
    translated_share = {loc: sum(1 for p in en if f"{loc}/{p[3:]}" in files) for loc in LOCALES}

    # Hydration, in a browser, over a sample.
    hydration = None
    sample: list[str] = []
    if not a.no_hydration and a.hydration > 0:
        sample = hydration_sample(pages, files, a.hydration)
        hydration = run_hydration(gd, a.ref, sample)
    if hydration is None:
        counts["hydration"] = None
    else:
        # A page counts once, however many problems it has. A request for a
        # file the site does not have is listed on its own (often an optional
        # probe the page survives), and counted only when the page also failed.
        missing_req: dict[str, list[str]] = {}
        for r in hydration["pages"]:
            for prob in r["problems"]:
                hit("hydration", r["page"], prob, 0)
            for m in r.get("missing", []):
                missing_req.setdefault(m, []).append(r["page"])
        counts["hydration"] = sum(1 for r in hydration["pages"] if r["problems"])
        hydration["missingRequests"] = [
            {"where": m, "detail": f"asked for by {len(ps)} page(s), e.g. {ps[0]}"}
            for m, ps in sorted(missing_req.items(), key=lambda kv: -len(kv[1]))]

    # The ratchet.
    baseline: dict = {}
    if a.baseline.is_file():
        baseline = json.loads(a.baseline.read_text(encoding="utf-8")).get("counts", {})
    now = datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
    a.out_dir.mkdir(parents=True, exist_ok=True)
    for c in CHECKS:
        n, b = counts[c], baseline.get(c)
        if n is None:
            state, ratchet = "unknown", {"result": "unknown", "findings": [
                "node or Playwright is not installed where this ran, so no page was opened: unknown, not 0"]}
        elif b is None:
            state, ratchet = "new", {"result": "pass", "findings": [f"{n}: no baseline yet"]}
        elif n > b:
            state, ratchet = "worse", {"result": "warn", "findings": [f"rose {b} -> {n} (warn-only)"]}
            print(f"::warning title=site render QA::{c} rose {b} -> {n} (warn-only; qou-uirq)")
        else:
            state = "better" if n < b else "same"
            ratchet = {"result": "pass", "findings": [f"{n}, baseline {b}" + (
                ": lower the baseline with --write-baseline" if n < b else "")]}
        result = "unknown" if n is None else ("warn" if n else "pass")
        rec = {
            "$schema": SCHEMA,
            "axis": "site-build",
            "check": c,
            # The page labels a row `kind:id`, so the id is the reader's words.
            "subject": {"kind": "site", "id": TITLES[c]},
            "ghPages": sha,
            "written_at": now,
            "count": n,
            "baseline": b,
            "state": state,
            # A defect is a warning, never a failure: this pass is warn-only.
            "counts": {"unknown": 1} if n is None else ({"warn": n} if n else {"pass": 1}),
            "criteria": {
                c: {"result": result, "findings": found[c]},
                "ratchet": ratchet,
            },
        }
        if c == "missing_translations":
            rec["perLocale"] = per_locale
            rec["translatedPages"] = {"english": len(en), **translated_share}
        if c == "hydration":
            rec["pagesOpened"] = len(sample) if hydration is not None else 0
            if hydration is not None:
                rec["notJudged"] = hydration.get("notJudged", [])
                mr = hydration["missingRequests"]
                rec["criteria"]["requests for missing files"] = {
                    "result": "warn" if mr else "pass", "findings": mr[:FINDINGS]}
        (a.out_dir / f"{c}.json").write_text(json.dumps(rec, indent=2, ensure_ascii=False) + "\n",
                                             encoding="utf-8")
        print(f"  {c:22} {'unknown' if n is None else n:>7}  (baseline {b}, {state})")
    print(f"site-render-qa: {len(pages)} pages at gh-pages {sha[:12]} -> {a.out_dir}")

    if a.write_baseline:
        # Only ever lowers a count: a rise stays a warning until it is fixed.
        keep = {}
        for c in CHECKS:
            n, b = counts[c], baseline.get(c)
            vals = [v for v in (n, b) if v is not None]
            if vals:
                keep[c] = min(vals)
        a.baseline.parent.mkdir(parents=True, exist_ok=True)
        a.baseline.write_text(json.dumps({
            "$schema": "qou-site-render-baseline/v1",
            "_comment": "Counts may only go down (qou-uirq). Lower with scripts/site-render-qa.py --write-baseline.",
            "ghPages": sha, "counts": keep}, indent=2) + "\n", encoding="utf-8")
    return 0


if __name__ == "__main__":
    sys.exit(main())
