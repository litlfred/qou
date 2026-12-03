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
import re
import shutil
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
CRATES = ROOT / "tool-defs" / "crates.json"


def esc(s: str) -> str:
    return html.escape(s, quote=True)


def ident(name: str) -> str:
    """The directory rustdoc writes a crate's pages to: its name with - as _."""
    return name.replace("-", "_")


def default_members() -> set[str]:
    """Paths in the root Cargo.toml's `default-members`: what `cargo doc` builds."""
    text = (ROOT / "Cargo.toml").read_text(encoding="utf-8")
    m = re.search(r"^default-members\s*=\s*\[(.*?)\]", text, re.S | re.M)
    return set(re.findall(r'"([^"]+)"', m.group(1))) if m else set()


def no_pages_reason(c: dict, defaults: set[str]) -> str:
    """Why a crate the graph registers has no API pages."""
    if not c.get("workspaceMember", True):
        return "outside the workspace: a binding built for its own target"
    if c.get("path") not in defaults:
        return "not a default workspace member: a binding built for its own target"
    return "binary only, no library"


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("--out", required=True, help="the page directory, e.g. SITE/en/rust-api")
    ap.add_argument("--doc", help="rustdoc output (target/doc); omitted: hub only")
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

    repo = json.loads((ROOT / "qou.json").read_text(encoding="utf-8")).get("repository", "")
    defaults = default_members()
    rows, documented = [], 0
    for c in sorted(crates, key=lambda c: c["name"]):
        name = c["name"]
        page = out / ident(name) / "index.html"
        src = f"https://github.com/{repo}/tree/main/{c['path']}" if repo else ""
        if page.is_file():
            documented += 1
            link = f'<a href="{esc(ident(name))}/index.html"><code>{esc(name)}</code></a>'
            status = "API"
        else:
            link = f"<code>{esc(name)}</code>"
            status = esc(no_pages_reason(c, defaults))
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

    page = f"""<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Rust API</title>
<style>
body {{ font-family: system-ui, sans-serif; max-width: 72rem; margin: 2rem auto; padding: 0 1rem; line-height: 1.5; }}
table {{ border-collapse: collapse; width: 100%; }}
th, td {{ border-bottom: 1px solid #ccc; padding: .4rem .6rem; text-align: left; vertical-align: top; }}
th {{ font-weight: 600; }}
</style>
</head>
<body>
<h1>Rust API</h1>
<p>The Rust crates of this repository, as the <code>tools</code> knowledge graph registers them
(<code>tool-defs/crates.json</code>). Each library crate links to its API pages, built by
<code>cargo doc --no-deps --lib</code> at publish. {documented} of {len(crates)} crates have pages;
the others are listed with the reason they have none.</p>
<p>Search across every documented crate from any crate's page.</p>
<table>
<thead><tr><th>Crate</th><th>Version</th><th>Description</th><th>Default features</th><th>Pages</th><th>Source</th></tr></thead>
<tbody>
{chr(10).join(rows)}
</tbody>
</table>
</body>
</html>
"""
    (out / "index.html").write_text(page, encoding="utf-8")
    print(f"build-rust-api-site: {documented} of {len(crates)} crate(s) with API pages, hub at {out / 'index.html'}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
