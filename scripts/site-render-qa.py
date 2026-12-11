#!/usr/bin/env python3
"""site-render-qa.py — render QA over the PUBLISHED site (gh-pages), warn-only.

    python3 -I scripts/site-render-qa.py [--ref origin/gh-pages] \
        [--baseline docs/qa/site-render-baseline.json] \
        [--out-json FILE] [--out-html FILE] [--write-baseline]

qou-uirq, UI milestone qou-ufju (owner card 2026-12-11, "the qou site (all of
it)"). Runs after a main publish (.github/workflows/site-render-qa.yml) and
never blocks a merge (gate rule: only merge:guard, the KG JSON-LD check and a
new strangler crossing block). It reads the gh-pages tree with git plumbing,
so it needs no checkout of the ~360k-file branch.

Counts, each with up to 25 examples:
  missing_block_pages   a block whose KG node (folio/**/<block>.jsonld, @id
                        papers/<doc>/blocks/<id>) has no
                        v0/papers/<doc>/blocks/<id>/index.html (qou-ur83)
  leaked_markers        a heading whose text starts with a margin marker
                        (∀ ∇ ✎ +) (qou-k8q6)
  unresolved_values     a page carrying a raw `:val[` or `{{ qou.` token
                        (qou-h59j)
  dead_internal_links   an href/src inside the site that names no file
                        (each link counted once per page)
  missing_translations  an English page with no counterpart, per locale
                        (ar es fr ru zh), over the sections that have any
                        translation at all

Not covered: pages that fail to hydrate in a browser (needs a browser run).

The ratchet: each count is compared with the committed baseline. A count
above its baseline prints a GitHub `::warning::`; a count below says the
baseline can be lowered (`--write-baseline`, committed by a person or agent).
The exit status is 0 unless the script itself cannot run.
"""
from __future__ import annotations

import argparse
import html
import json
import pathlib
import posixpath
import re
import subprocess
import sys
from urllib.parse import unquote, urlsplit

LOCALES = ("ar", "es", "fr", "ru", "zh")
SKIP_PREFIXES = ("branches/", "STAGING/", "drafts/", "_render-log/")
SITE_HOSTS = ("litlfred.github.io",)
SITE_BASE = "/qou/"
CHECKS = ("missing_block_pages", "leaked_markers", "unresolved_values",
          "dead_internal_links", "missing_translations")
EXAMPLES = 25

HREF_RE = re.compile(rb"""\s(?:href|src)\s*=\s*["']([^"'#?][^"']*)["']""", re.I)
HEAD_RE = re.compile(rb"<h([1-6])\b[^>]*>(.*?)</h\1>", re.I | re.S)
TAG_RE = re.compile(r"<[^>]+>")
SCRIPT_RE = re.compile(rb"<(script|style)\b.*?</\1>", re.I | re.S)
MARKER_RE = re.compile(r"^\s*[∀∇✎+]\s")
# Pages whose prose QUOTES the tokens and markers (the work plan, the
# platform's own documentation, the directory): not leaks, so not counted.
PROSE_SECTIONS = {"beans", "rust-api", "python-api", "cat-harness", "cat-harness-tools", "folio-assistant-core", "folio-assistant-sci"}


def is_prose(page: str) -> bool:
    parts = page.split("/")
    if parts[0] == "directory":
        return True
    return len(parts) > 2 and parts[0] in ("en",) + LOCALES and parts[1] in PROSE_SECTIONS
VALUE_RE = re.compile(rb":val\[|\{\{\s*qou\.")
# An unresolved cross-document ref published as a link: `<doc-slug>:<kind>:<label>`.
XREF_RE = re.compile(r"^[a-z0-9]+(?:-[a-z0-9]+)+:[a-z]+[:-]")


def tree(ref: str) -> dict[str, str]:
    out = subprocess.run(["git", "ls-tree", "-r", "-z", ref], capture_output=True, check=True).stdout
    files: dict[str, str] = {}
    for ent in out.split(b"\0"):
        if not ent:
            continue
        meta, path = ent.split(b"\t", 1)
        _mode, typ, sha = meta.split()
        if typ == b"blob":
            files[path.decode("utf-8", "replace")] = sha.decode()
    return files


def blobs(shas: list[str]):
    """Yield blob bytes in order, over one `git cat-file --batch`."""
    p = subprocess.Popen(["git", "cat-file", "--batch"], stdin=subprocess.PIPE, stdout=subprocess.PIPE)
    assert p.stdin and p.stdout

    import threading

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
        # A cross-paper ref left as `slug:kind:label` also parses as a scheme,
        # so it is caught before this, in XREF_RE.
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


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--ref", default="origin/gh-pages")
    ap.add_argument("--baseline", type=pathlib.Path, default=pathlib.Path("docs/qa/site-render-baseline.json"))
    ap.add_argument("--out-json", type=pathlib.Path)
    ap.add_argument("--out-html", type=pathlib.Path)
    ap.add_argument("--write-baseline", action="store_true")
    a = ap.parse_args()

    files = tree(a.ref)
    pages = sorted(p for p in files if p.endswith(".html") and not p.startswith(SKIP_PREFIXES))
    found: dict[str, list[str]] = {c: [] for c in CHECKS}
    counts = {c: 0 for c in CHECKS}

    def hit(check: str, example: str, n: int = 1) -> None:
        counts[check] += n
        if len(found[check]) < EXAMPLES:
            found[check].append(example)

    # 1. Block pages, from the KG nodes in this checkout.
    for node in sorted(pathlib.Path("folio").glob("*/**/*.jsonld")):
        try:
            iri = json.loads(node.read_text(encoding="utf-8")).get("@id", "")
        except (OSError, json.JSONDecodeError):
            continue
        if isinstance(iri, str) and iri.startswith("papers/") and "/blocks/" in iri:
            if f"v0/{iri}/index.html" not in files:
                hit("missing_block_pages", f"{iri}  ({node})")

    # 2-4. One pass over every page.
    for page, data in zip(pages, blobs([files[p] for p in pages])):
        body = SCRIPT_RE.sub(b"", data)
        prose = is_prose(page)
        for _lvl, inner in ([] if prose else HEAD_RE.findall(body)):
            text = html.unescape(TAG_RE.sub("", inner.decode("utf-8", "replace"))).strip()
            if MARKER_RE.match(text):
                hit("leaked_markers", f"{page}: {text[:80]}")
        n = 0 if prose else len(VALUE_RE.findall(body))
        if n:
            hit("unresolved_values", f"{page} ({n})", n)
        dead_here: set[str] = set()
        for raw in HREF_RE.findall(data):
            link = html.unescape(raw.decode("utf-8", "replace")).strip()
            if "{" in link or "$" in link:
                continue  # a template in an inline script or attribute
            if link not in dead_here and resolve(page, link, files) is None:
                dead_here.add(link)
                hit("dead_internal_links", f"{page} -> {link}")

    # 5. Translations: only over sections that have at least one translation.
    en = [p for p in pages if p.startswith("en/")]
    translated_sections = {p.split("/")[1] for p in pages if p.split("/")[0] in LOCALES and "/" in p}
    per_locale = {}
    for loc in LOCALES:
        miss = [p for p in en if p.split("/")[1] in translated_sections and f"{loc}/{p[3:]}" not in files]
        per_locale[loc] = len(miss)
        counts["missing_translations"] += len(miss)
        for p in miss[: max(0, EXAMPLES // len(LOCALES))]:
            found["missing_translations"].append(f"{loc}: {p}")

    baseline = {}
    if a.baseline.is_file():
        baseline = json.loads(a.baseline.read_text(encoding="utf-8")).get("counts", {})
    rows = []
    for c in CHECKS:
        b = baseline.get(c)
        state = "new" if b is None else ("worse" if counts[c] > b else "better" if counts[c] < b else "same")
        rows.append({"check": c, "count": counts[c], "baseline": b, "state": state})
        if state == "worse":
            print(f"::warning title=site render QA::{c} rose {b} -> {counts[c]} (warn-only; qou-uirq)")
        elif state == "better":
            print(f"site-render-qa: {c} fell {b} -> {counts[c]}: lower the baseline with --write-baseline")

    sha = subprocess.run(["git", "rev-parse", a.ref], capture_output=True, text=True).stdout.strip()
    result = {"$schema": "qou-site-render-qa/v1", "ghPages": sha, "pages": len(pages),
              "counts": counts, "rows": rows, "missingTranslationsPerLocale": per_locale,
              "examples": found, "notCovered": ["pages that fail to hydrate in a browser"]}
    for r in rows:
        print(f"  {r['check']:22} {r['count']:>7}  (baseline {r['baseline']}, {r['state']})")
    print(f"site-render-qa: {len(pages)} pages at gh-pages {sha[:12]}")

    if a.out_json:
        a.out_json.parent.mkdir(parents=True, exist_ok=True)
        a.out_json.write_text(json.dumps(result, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    if a.out_html:
        a.out_html.parent.mkdir(parents=True, exist_ok=True)
        a.out_html.write_text(render(result), encoding="utf-8")
    if a.write_baseline:
        a.baseline.parent.mkdir(parents=True, exist_ok=True)
        a.baseline.write_text(json.dumps({
            "$schema": "qou-site-render-baseline/v1",
            "_comment": "Counts may only go down (qou-uirq). Lower with scripts/site-render-qa.py --write-baseline.",
            "ghPages": sha, "counts": counts}, indent=2) + "\n", encoding="utf-8")
    return 0


def render(r: dict) -> str:
    e = html.escape
    label = {
        "missing_block_pages": "Blocks with no page at their IRI",
        "leaked_markers": "Headings that start with a margin marker",
        "unresolved_values": "Raw :val[…] or {{ qou.… }} tokens left in pages",
        "dead_internal_links": "Links inside the site that lead nowhere",
        "missing_translations": "English pages with no translation (all five locales)",
    }
    mark = {"worse": "▲ worse", "better": "▼ better", "same": "= same", "new": "new"}
    cards = []
    for row in r["rows"]:
        c = row["check"]
        ex = "".join(f"<li><code>{e(x)}</code></li>" for x in r["examples"][c])
        more = f'<p class="sub">First {len(r["examples"][c])} of {row["count"]}.</p>' if row["count"] > len(r["examples"][c]) else ""
        cards.append(
            f'<section class="card"><h2>{e(label[c])}</h2>'
            f'<p class="num">{row["count"]} <span class="{row["state"]}">{mark[row["state"]]}</span>'
            f'<span class="sub"> baseline {row["baseline"] if row["baseline"] is not None else "–"}</span></p>'
            + (f"<details><summary>Examples</summary><ul>{ex}</ul>{more}</details>" if ex else "")
            + "</section>")
    per = ", ".join(f"{k} {v}" for k, v in r["missingTranslationsPerLocale"].items())
    return f"""<!DOCTYPE html>
<html lang="en"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Site render QA</title>
<style>
body{{font:1.05rem/1.5 system-ui,sans-serif;max-width:60rem;margin:1rem auto;padding:0 1rem}}
.card{{border:1px solid #ccc;border-radius:.5rem;padding:.2rem 1rem;margin:1rem 0}}
.card h2{{font-size:1.15rem}} .num{{font-size:1.6rem;font-weight:700;margin:.2rem 0}}
.worse{{color:#a11;font-size:1rem}} .better{{color:#176b2c;font-size:1rem}} .same,.new,.sub{{color:#555;font-size:1rem}}
summary{{min-height:44px;line-height:44px;cursor:pointer}} li{{overflow-wrap:anywhere;margin:.3rem 0}}
@media (prefers-color-scheme: dark){{body{{background:#111;color:#eee}} .sub,.same,.new{{color:#aaa}} .worse{{color:#f77}} .better{{color:#6d6}}}}
</style></head><body>
<p><a href="../../../">← Main site</a> · <a href="../">QA</a></p>
<h1>Site render QA</h1>
<p>{r["pages"]} pages checked on gh-pages <code>{e(r["ghPages"][:12])}</code>. Warn-only: counts should only go down.</p>
{chr(10).join(cards)}
<p class="sub">Missing translations per locale: {e(per)}. Not checked: {e(", ".join(r["notCovered"]))}.
Machine-readable: <a href="index.json">index.json</a>.</p>
</body></html>
"""


if __name__ == "__main__":
    sys.exit(main())
