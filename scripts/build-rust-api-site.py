#!/usr/bin/env python3
"""build-rust-api-site — the Rust API pages of qou's site, /en/rust-api/.

    python3 -I scripts/build-rust-api-site.py --out SITE/en/rust-api [--doc DIR]

Called by `scripts/site-step.sh rust-api`, which runs `cargo doc --no-deps --lib`
over the workspace's default members first and passes its output as --doc.

What is written under --out:

  <crate_ident>/...   rustdoc's own pages for each library crate, copied as built
  static.files/ ...   rustdoc's shared assets (search index, styles, scripts)
  index.html          a hub listing EVERY crate the `tools` graph registers
                      (tool-defs/crates.json, generated from crates/*/Cargo.toml
                      by scripts/gen-crate-tools.ts), each linked to its pages
                      when rustdoc wrote them, and otherwise with the reason it
                      has none (binary only, or a binding built for its own
                      target and not a default workspace member).

The hub reads the crate list from the knowledge graph, not from a list kept
here, so a crate added under crates/ appears once gen-crate-tools.ts is re-run.
A crate with no pages is listed with its reason, never left out: leaving it out
would make a missing page look like a missing crate.

The landing page links here because qou.json declares this page as the `crates`
directory's visualiser (`coverage.visualiser`), and the platform lists every
declared visualiser whose writer exists under "Also on this site".

Exit: 0 written · 2 bad arguments or no crate list.
"""
from __future__ import annotations

import argparse
import html
import json
import os
import urllib.parse
import shutil
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
CRATES = ROOT / "tool-defs" / "crates.json"


RUSTDOC_CHROME_MARK = "/* qou: site chrome in rustdoc */"
RUSTDOC_CHROME_CSS = (
    "\n" + RUSTDOC_CHROME_MARK + "\n"
    "body.rustdoc{flex-wrap:wrap}\n"
    "body.rustdoc>.fa-page-bar{flex:0 0 100%;max-width:100%}\n"
    # With wrapping on, <main> must not keep its content width as flex basis,
    # or it wraps onto a row below the sidebar and the page looks empty.
    "body.rustdoc>main{flex:1 1 0;min-width:0}\n"
    "@media (min-width:701px){body.rustdoc>.sidebar{"
    "top:calc(var(--fa-staging-offset,0px) + var(--fa-page-bar-h,0px));"
    "height:calc(100vh - var(--fa-staging-offset,0px) - var(--fa-page-bar-h,0px))}}\n"
)

# Doc comments write maths as $...$ and $$...$$, as the paper does, but
# rustdoc prints it as raw text (owner, 2026-12-04: "latex render issues").
# Appended to rustdoc's main script, which every page loads, this pulls in the
# KaTeX the rest of the site uses and renders the doc text. Code spans are
# skipped by auto-render, so `$` in code stays as written.
RUSTDOC_KATEX_MARK = "/* qou: KaTeX in rustdoc */"
KATEX = "https://cdn.jsdelivr.net/npm/katex@0.16.11/dist/"
RUSTDOC_KATEX_JS = (
    "\n" + RUSTDOC_KATEX_MARK + "\n"
    "(function(){if(window.__qouKatex)return;window.__qouKatex=1;"
    "var B=" + json.dumps(KATEX) + ";"
    "function s(u,f){var e=document.createElement('script');e.src=u;e.defer=true;e.onload=f;document.head.appendChild(e);}"
    "var l=document.createElement('link');l.rel='stylesheet';l.href=B+'katex.min.css';document.head.appendChild(l);"
    "function go(){var m=document.querySelector('main')||document.body;"
    "renderMathInElement(m,{delimiters:[{left:'$$',right:'$$',display:true},{left:'$',right:'$',display:false}],"
    "ignoredClasses:['code-header','src-line-numbers'],throwOnError:false});}"
    "s(B+'katex.min.js',function(){s(B+'contrib/auto-render.min.js',function(){"
    "if(document.readyState==='loading')document.addEventListener('DOMContentLoaded',go);else go();});});"
    "})();\n"
)

# rustdoc keeps its own theme (light/dark by system setting), so crate pages
# ignored the site's light/dark switch (owner, 2026-12-04: "crate not
# folowing lihgt dark"). The site's inline head script sets data-fa-scheme on
# <html> before rustdoc's storage.js runs. Prepended to storage.js, this
# copies that choice into rustdoc's own settings before it picks a theme;
# appended, it follows later toggles of the site switch.
RUSTDOC_SCHEME_MARK = "/* qou: rustdoc follows the site scheme */"
RUSTDOC_SCHEME_PRE = (
    RUSTDOC_SCHEME_MARK + "\n"
    "(function(){try{var s=document.documentElement.getAttribute('data-fa-scheme');"
    "if(s==='light'||s==='dark'){localStorage.setItem('rustdoc-use-system-theme','false');"
    "localStorage.setItem('rustdoc-theme',s);}}catch(e){}})();\n"
)
RUSTDOC_SCHEME_POST = (
    "\n(function(){var d=document.documentElement;if(!window.MutationObserver)return;"
    "new MutationObserver(function(){var s=d.getAttribute('data-fa-scheme');"
    "if((s==='light'||s==='dark')&&typeof switchTheme==='function'){"
    "try{localStorage.setItem('rustdoc-use-system-theme','false');}catch(e){}switchTheme(s,true);}})"
    ".observe(d,{attributes:true,attributeFilter:['data-fa-scheme']});})();\n"
)


def lean_linker(lean_site: Path | None, out: Path):
    """name -> href into the site's Lean render, from its own index (names.json
    [name, moduleIdx, kindIdx, stem?] and index.json modules[].page), the
    addressing its viewer uses; None when the render or the name is absent."""
    tables = {}
    def link(ref: str) -> str | None:
        pkg, _, name = ref.partition(":")
        if lean_site is None or not name:
            return None
        if pkg not in tables:
            data = lean_site / pkg / "data"
            try:
                names = json.loads((data / "names.json").read_text(encoding="utf-8"))
                mods = json.loads((data / "index.json").read_text(encoding="utf-8"))["modules"]
                tables[pkg] = ({n[0]: n for n in names}, mods)
            except (OSError, ValueError, KeyError):
                tables[pkg] = None
        t = tables[pkg]
        if not t or name not in t[0]:
            return None
        row, mods = t[0][name], t[1]
        base = os.path.relpath(lean_site / pkg, out).replace(os.sep, "/")
        if len(row) > 3 and row[3]:
            return f"{base}/d/{row[3]}/"
        return f"{base}/{mods[row[1]]['page']}#{urllib.parse.quote(name, safe='')}"
    return link


SOURCE_KINDS = ("lean-ref", "defined-in", "term", "cite", "satisfies", "data-ref")
CAT_HARNESS_REQ = "https://github.com/litlfred/cat-harness/blob/main/skills/requirements/{}.json"


def chip_href(r: dict, link, repo: str) -> str | None:
    """Where one source-link chip points: the Lean render for lean-ref, the
    requirement node for satisfies, else the repository file the check resolved."""
    kind = "lean-ref" if r["kind"] in ("tag", "schema") else r["kind"]
    if kind == "lean-ref":
        return link(r["ref"])
    if kind == "satisfies":
        rid = r["ref"].removeprefix("req:").partition("#")[0]
        return CAT_HARNESS_REQ.format(urllib.parse.quote(rid))
    target = r.get("target")
    if not target or not repo:
        return None
    path, _, line = target.partition(":")
    anchor = f"#L{line}" if line.isdigit() else ""
    return f"https://github.com/{repo}/blob/main/{path}{anchor}"


def chip_html(r: dict, link, repo: str) -> str:
    """One source-link chip; also used by build-python-api-site.py."""
    kind = "lean-ref" if r["kind"] in ("tag", "schema") else r["kind"]
    ok = r.get("resolves") not in ("missing", "name-only")
    label = r["ref"].partition(":")[2] if kind == "lean-ref" and ":" in r["ref"] else r["ref"]
    role = f" ({r['role']})" if r.get("role") else ""
    body = f'<span class="fa-chip-kind">{esc(kind)}</span> <code>{esc(label)}</code>{esc(role)}'
    href = chip_href(r, link, repo)
    cls = "fa-chip" + ("" if ok else " fa-chip-unresolved")
    title = esc(f"{kind}: {r['ref']} — {r.get('resolves', '')}")
    return (f'<a class="{cls}" href="{esc(href)}" title="{title}">{body}</a>' if href
            else f'<span class="{cls}" title="{title}">{body}</span>')


def source_rows(report: Path, link, repo: str) -> list[str]:
    """One row per tagged API item: its source-link tags as chips (issue #11069).

    Tags on neighbouring lines of one file (within 3 lines, as the bare
    one-kind-per-line tags are written) belong to one item."""
    refs = [r for r in json.loads(report.read_text(encoding="utf-8")).get("references", [])
            if r.get("kind") in ("tag", "schema", *SOURCE_KINDS[1:])]

    def key(r):
        path, _, line = r["where"].partition(":")
        return path, int(line) if line.isdigit() else 0

    groups: list[list[dict]] = []
    for r in sorted(refs, key=key):
        path, line = key(r)
        if groups and key(groups[-1][-1])[0] == path and 0 <= line - key(groups[-1][-1])[1] <= 3:
            groups[-1].append(r)
        else:
            groups.append([r])
    rows = []
    for g in groups:
        path, line = key(g[0])
        src = f"https://github.com/{repo}/blob/main/{path}" + (f"#L{line}" if line else "")
        chips = [chip_html(r, link, repo) for r in g]
        rows.append(f'<tr><td><a href="{esc(src)}"><code>{esc(path)}:{line}</code></a></td>'
                    f'<td class="fa-chips">{" ".join(chips)}</td></tr>')
    return rows


def esc(s: str) -> str:
    return html.escape(s, quote=True)


def ident(name: str) -> str:
    """The directory rustdoc writes a crate's pages to: its name with - as _."""
    return name.replace("-", "_")


def page_dirs(c: dict) -> list[str]:
    """Where rustdoc writes a crate's pages: its library, else each binary."""
    dirs = [ident(c.get("libName") or c["name"])]
    dirs += [ident(b["name"]) for b in c.get("bins", []) if b.get("name")]
    return list(dict.fromkeys(dirs))


def no_pages_reason(c: dict) -> str:
    """Why a crate the graph registers has no API pages: rustdoc wrote none for
    it at publish (every crate is documented, so this is a failed build)."""
    where = "outside the workspace" if not c.get("workspaceMember", True) else "a workspace member"
    return f"rustdoc failed for this crate at publish ({where}); see the Site publish log"


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("--out", required=True, help="the page directory, e.g. SITE/en/rust-api")
    ap.add_argument("--doc", help="rustdoc output (target/doc); omitted: hub only")
    ap.add_argument("--lean-refs", help="scripts/lean-ref-check.py's report (lean-ref-check/v1); "
                    "its tag and schema references become the hub's 'Tied to Lean' table")
    ap.add_argument("--lean-site", help="the site's Lean render root (SITE/en/lean), to link each declaration")
    ap.add_argument("--python-packages", help="build-python-api-site.py's --hub-json rows; they become the hub's "
                    "'Python packages' table, so Rust and Python share one API hub (issue #11252)")
    a = ap.parse_args()

    if not CRATES.is_file():
        print(f"build-rust-api-site: {CRATES} not found (bun run scripts/gen-crate-tools.ts)", file=sys.stderr)
        return 2
    crates = json.loads(CRATES.read_text(encoding="utf-8")).get("crates", [])
    out = Path(a.out)
    out.mkdir(parents=True, exist_ok=True)

    doc = Path(a.doc) if a.doc else None
    if doc is not None and doc.is_dir():
        for entry in doc.iterdir():
            dest = out / entry.name
            if entry.is_dir():
                shutil.copytree(entry, dest, dirs_exist_ok=True)
            else:
                shutil.copy2(entry, dest)

    # The site's chrome lands in rustdoc's own body, which is a flex ROW
    # (sidebar | main). Injected there, the full-width site bar became a third
    # column and took half the window, squeezing the docs (owner, 2026-12-04:
    # "bad render"). Give the bar a line of its own, and keep rustdoc's sticky
    # sidebar below the bar once the bar sticks. Appended to rustdoc's own
    # stylesheet so it reaches every page; the general fix belongs in the
    # platform's page-layout.css, which does not yet know rustdoc's body.
    for css in out.glob("static.files/rustdoc-*.css"):
        text = css.read_text(encoding="utf-8")
        if RUSTDOC_CHROME_MARK not in text:
            css.write_text(text + RUSTDOC_CHROME_CSS, encoding="utf-8")
    for js in out.glob("static.files/storage-*.js"):
        text = js.read_text(encoding="utf-8")
        if RUSTDOC_SCHEME_MARK not in text:
            js.write_text(RUSTDOC_SCHEME_PRE + text + RUSTDOC_SCHEME_POST, encoding="utf-8")
    for js in out.glob("static.files/main-*.js"):
        text = js.read_text(encoding="utf-8")
        if RUSTDOC_KATEX_MARK not in text:
            js.write_text(text + RUSTDOC_KATEX_JS, encoding="utf-8")

    repo = json.loads((ROOT / "qou.json").read_text(encoding="utf-8")).get("repository", "")
    rows, documented = [], 0
    for c in sorted(crates, key=lambda c: c["name"]):
        name = c["name"]
        found = [d for d in page_dirs(c) if (out / d / "index.html").is_file()]
        src = f"https://github.com/{repo}/tree/main/{c['path']}" if repo else ""
        if found:
            documented += 1
            link = f'<a href="{esc(found[0])}/index.html"><code>{esc(name)}</code></a>'
            status = f'<a href="{esc(found[0])}/index.html">API</a>'
            more = found[1:]
            if more:
                bins = ", ".join(f'<a href="{esc(d)}/index.html">{esc(d)}</a>' for d in more)
                status += f"<details><summary>{len(more)} binar{'y' if len(more) == 1 else 'ies'}</summary>{bins}</details>"
        else:
            link = f"<code>{esc(name)}</code>"
            status = esc(no_pages_reason(c))
        feats = ", ".join(c.get("defaultFeatures", []))
        rows.append(
            "<tr>"
            f"<td>{link}</td>"
            f"<td>{esc(c.get('version', ''))}</td>"
            f"<td>{esc(c.get('description', ''))}</td>"
            f"<td>{esc(feats) or '—'}</td>"
            f"<td>{status}</td>"
            f"<td>{f'<a href={chr(34)}{esc(src)}{chr(34)}>source</a>' if src else ''}</td>"
            "</tr>"
        )

    lean_html = ""
    if a.lean_refs and Path(a.lean_refs).is_file():
        srows = source_rows(Path(a.lean_refs), lean_linker(Path(a.lean_site) if a.lean_site else None, out), repo)
        lean_html = f"""<h2 id="lean">Source links</h2>
<p>Each API item, function or schema field that names where it comes from, as chips: the Lean
declaration (<code>lean-ref:</code> or <code>x-leanRef</code>), the content block that defines it
(<code>defined-in:</code>), a glossary entry (<code>term:</code>), a reference (<code>cite:</code>), a
requirement it satisfies (<code>satisfies:</code>) and a library value (<code>data-ref:</code>). An item
inherits the links of its module and type. Read from the <code>lean-ref-check/v1</code> report
(<code>scripts/lean-ref-check.py</code>), which resolves every link; a dashed chip did not resolve.
{len(srows)} item(s).</p>
<div class="fa-hub-table"><table>
<thead><tr><th>Where</th><th>Links</th></tr></thead>
<tbody>
{chr(10).join(srows)}
</tbody>
</table></div>"""

    py_html = ""
    if a.python_packages and Path(a.python_packages).is_file():
        prows = []
        for p in json.loads(Path(a.python_packages).read_text(encoding="utf-8")).get("packages", []):
            src = f"https://github.com/{repo}/tree/main/{p['path']}" if repo else ""
            if p.get("pages"):
                first = p["pages"][0]
                name = f'<a href="../python-api/{esc(first)}"><code>{esc(p["name"])}</code></a>'
                status = ", ".join(f'<a href="../python-api/{esc(pg)}">{esc(pg[:-5])}</a>' for pg in p["pages"])
            else:
                name, status = f"<code>{esc(p['name'])}</code>", esc(p.get("reason", ""))
            prows.append("<tr>"
                         f"<td>{name}</td><td>{esc(p.get('version', ''))}</td><td>{esc(p.get('description', ''))}</td>"
                         f"<td>{status}</td><td>{f'<a href={chr(34)}{esc(src)}{chr(34)}>source</a>' if src else ''}</td>"
                         "</tr>")
        py_html = f"""<h2 id="python">Python packages</h2>
<p>The Python packages of this repository, as the <code>tools</code> knowledge graph registers them
(<code>tool-defs/python-packages.json</code>, generated from every <code>pyproject.toml</code>). Each links to
its pages, built by <code>pdoc</code> at publish; a package without pages is listed with the reason.</p>
<div class="fa-hub-table"><table>
<thead><tr><th>Package</th><th>Version</th><th>Description</th><th>Pages</th><th>Source</th></tr></thead>
<tbody>
{chr(10).join(prows)}
</tbody>
</table></div>"""

    page = f"""<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Rust API</title>
<style>
/* The page sits in the platform's own .fa-page-main, which gives it the
   gutter beside the rail and the light/dark colours (--fa-pl-* tokens). */
.fa-page-main {{ max-width: 76rem; }}
.fa-hub-table {{ overflow-x: auto; }}
.fa-hub-table table {{ border-collapse: collapse; width: 100%; }}
.fa-hub-table th, .fa-hub-table td {{ border-bottom: 1px solid var(--fa-pl-line, #ccc); padding: .4rem .6rem; text-align: left; vertical-align: top; }}
.fa-hub-table th {{ font-weight: 600; }}
.fa-chips {{ line-height: 2; }}
.fa-chip {{ display: inline-block; margin: 0 .3rem .2rem 0; padding: 0 .5rem; border: 1px solid var(--fa-pl-line, #ccc); border-radius: 999px; text-decoration: none; white-space: nowrap; }}
.fa-chip-kind {{ font-size: .8em; opacity: .75; }}
.fa-chip-unresolved {{ border-style: dashed; opacity: .7; }}
</style>
</head>
<body>
<main class="fa-page-main">
<h1>Rust API</h1>
<p>The Rust crates of this repository, as the <code>tools</code> knowledge graph registers them
(<code>tool-defs/crates.json</code>). Every crate links to its API pages, built by
<code>cargo doc</code> at publish, libraries and binaries alike, including the bindings the workspace builds for their own targets. {documented} of {len(crates)} crates have pages;
a crate without pages is listed with the reason.</p>
<p>Search across every documented crate from any crate's page. Local build &amp; verification instructions: <a href="../../how-to-build/">How to build &amp; verify</a>.</p>
<div class="fa-hub-table"><table>
<thead><tr><th>Crate</th><th>Version</th><th>Description</th><th>Default features</th><th>Pages</th><th>Source</th></tr></thead>
<tbody>
{chr(10).join(rows)}
</tbody>
</table></div>
{py_html}
{lean_html}
</main>
</body>
</html>
"""
    (out / "index.html").write_text(page, encoding="utf-8")
    print(f"build-rust-api-site: {documented} of {len(crates)} crate(s) with API pages, hub at {out / 'index.html'}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
