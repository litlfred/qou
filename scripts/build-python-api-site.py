#!/usr/bin/env python3
"""build-python-api-site — the Python API pages of qou's site, /en/python-api/.

    python3 scripts/build-python-api-site.py --out SITE/en/python-api [--hub-json FILE]

Called by `scripts/site-step.sh python-api`. The package list is read from the
tools graph (tool-defs/python-packages.json, generated from every pyproject.toml
by scripts/gen-python-package-tools.py), never from a list kept here.

What is written under --out:

  <module>.html, <module>/...   pdoc's pages for each package's import modules,
                                with NumPy docstrings and the maths typeset by
                                KaTeX (the same KaTeX 0.16.11 the Rust pages load)
  search.js                     pdoc's local search index
  index.html                    a redirect to the API hub's Python table
                                (/en/rust-api/#python)

--hub-json writes the rows the hub's Python table shows (one per package: the
page it links, or the reason it has none). build-rust-api-site.py reads it with
--python-packages, so there is one API hub, not two.

pdoc imports each module to read it. Two packages currently need modules from
computations/ on the path at import time (pyhecke.atom imports `q_parameter`):
a library depending on research scripts. The builder adds those paths and says
so on stderr; removing the dependency is part of the cleanup (issue #11252).
A package that still fails to import is listed by the hub with the error,
never left out.

Exit: 0 written · 2 no package list.
"""
from __future__ import annotations

import argparse
import html
import json
import os
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PACKAGES = ROOT / "tool-defs" / "python-packages.json"
# Import-time dependencies of the libraries on research code; see the docstring.
COMPUTATIONS_PATHS = [ROOT / "computations", ROOT / "computations" / "substrate"]

KATEX = "https://cdn.jsdelivr.net/npm/katex@0.16.11/dist"
KATEX_HEAD = (
    f'<link rel="stylesheet" href="{KATEX}/katex.min.css">'
    f'<script defer src="{KATEX}/katex.min.js"></script>'
    f'<script defer src="{KATEX}/contrib/auto-render.min.js" onload="renderMathInElement(document.body,'
    "{delimiters:[{left:'$$',right:'$$',display:true},{left:'$',right:'$',display:false},"
    "{left:'\\\\(',right:'\\\\)',display:false},{left:'\\\\[',right:'\\\\]',display:true}],"
    "ignoredClasses:['pdoc-code','source']})\"></script>"
)

# The site bar (.fa-page-bar) is injected at the top of every page. pdoc's
# sidebar is position:fixed from the top of the window, so without this it
# sits over the bar, the same bug PR #11250 fixed in the rustdoc pages.
CHROME_MARK = "/* qou: site chrome in pdoc */"
CHROME_CSS = CHROME_MARK + """
@media (min-width:770px){
  nav.pdoc{top:calc(var(--fa-staging-offset,0px) + var(--fa-page-bar-h,0px));
    height:calc(100vh - var(--fa-staging-offset,0px) - var(--fa-page-bar-h,0px))}
}
/* pdoc sets its colours as variables on .pdoc, so dark mode overrides them there. */
@media (max-width:769px){
  main.pdoc{padding-left:max(1.25rem,env(safe-area-inset-left))}
  #navtoggle{top:calc(var(--fa-staging-offset,0px) + var(--fa-page-bar-h,0px) + .5rem)}
}
nav.pdoc .attribution{display:none}
@media (prefers-color-scheme:dark){:root:not([data-theme=light]) .pdoc{
  --pdoc-background:#16181c;--text:#d8dde3;--muted:#9aa3ad;--link:#8fb8e8;--link-hover:#b5d0f0;
  --code:#22262c;--active:#3a3f2a;--accent:#1c1f24;--accent2:#333a44;--nav-hover:#262b33;
  --name:#7fb2ff;--def:#7ad07a;--annotation:#9fd99f}
  :root:not([data-theme=light]) body{background:#16181c;color:#d8dde3}
  :root:not([data-theme=light]) nav.pdoc input[type=search]{background:#22262c;color:#d8dde3;border-color:#333a44}}
:root[data-theme=dark] .pdoc{
  --pdoc-background:#16181c;--text:#d8dde3;--muted:#9aa3ad;--link:#8fb8e8;--link-hover:#b5d0f0;
  --code:#22262c;--active:#3a3f2a;--accent:#1c1f24;--accent2:#333a44;--nav-hover:#262b33;
  --name:#7fb2ff;--def:#7ad07a;--annotation:#9fd99f}
:root[data-theme=dark] body{background:#16181c;color:#d8dde3}
:root[data-theme=dark] nav.pdoc input[type=search]{background:#22262c;color:#d8dde3;border-color:#333a44}
"""


def esc(s: str) -> str:
    return html.escape(s, quote=True)


def postprocess(page: Path) -> None:
    t = page.read_text(encoding="utf-8")
    if CHROME_MARK in t:
        return
    t = re.sub(r'<script id="MathJax-script".*?</script>', "", t, flags=re.S)
    t = re.sub(r"<script>\s*window\.MathJax\s*=.*?</script>", "", t, flags=re.S)
    t = t.replace("</head>", f"{KATEX_HEAD}<style>{CHROME_CSS}</style></head>", 1)
    page.write_text(t, encoding="utf-8")


def with_submodules(p: dict) -> list[str]:
    """A package's import modules and their public submodules, by file layout.

    pdoc hides the submodules of a package whose __init__ declares __all__
    without listing them (qou_substrate, qou_mass), so they are named here.
    Private (_name) modules and tests are left out, as pdoc does.
    """
    root = ROOT / p["importRoot"]
    mods: list[str] = []
    for top in p["modules"]:
        mods.append(top)
        for f in sorted((root / top).rglob("*.py")):
            rel = f.relative_to(root).with_suffix("")
            parts = rel.parts if rel.name != "__init__" else rel.parts[:-1]
            if len(parts) < 2 or any(x.startswith(("_", "test")) for x in parts):
                continue
            mods.append(".".join(parts))
    return list(dict.fromkeys(mods))


def run_pdoc(modules: list[str], roots: list[Path], out: Path) -> tuple[int, str]:
    env = dict(os.environ)
    env["PYTHONPATH"] = os.pathsep.join(str(p) for p in roots + COMPUTATIONS_PATHS)
    r = subprocess.run([sys.executable, "-m", "pdoc", "-d", "numpy", "--math", "-o", str(out), *modules],
                       env=env, cwd=str(out.parent), capture_output=True, text=True)
    tail = (r.stderr.strip().splitlines() or [""])[-1]
    return r.returncode, tail


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("--out", required=True, help="the page directory, e.g. SITE/en/python-api")
    ap.add_argument("--hub-json", help="write the API hub's Python rows here")
    a = ap.parse_args()
    if not PACKAGES.is_file():
        print(f"build-python-api-site: {PACKAGES} not found (python3 scripts/gen-python-package-tools.py)", file=sys.stderr)
        return 2
    pkgs = json.loads(PACKAGES.read_text(encoding="utf-8"))["packages"]
    out = Path(a.out).resolve()
    out.mkdir(parents=True, exist_ok=True)
    print("build-python-api-site: pdoc runs with computations/ on the import path, because "
          "pyhecke imports q_parameter from it (issue #11252)", file=sys.stderr)

    rows = []
    roots = [ROOT / p["importRoot"] for p in pkgs if p.get("importRoot")]
    docable = [p for p in pkgs if not p.get("binding") and p["modules"]]
    # One pdoc run over every package, so the search index covers them all;
    # only if that fails, one run per package, so a failure stays that
    # package's own and the others still get pages.
    all_mods = [m for p in docable for m in with_submodules(p)]
    rc, tail = run_pdoc(all_mods, roots, out)
    failed: dict[str, str] = {}
    if rc != 0:
        print(f"::warning::build-python-api-site: one run over all packages failed ({tail}); retrying one at a time", file=sys.stderr)
        for p in docable:
            prc, ptail = run_pdoc(with_submodules(p), roots, out)
            if prc != 0:
                failed[p["name"]] = ptail
                print(f"::warning::build-python-api-site: {p['name']}: {ptail}", file=sys.stderr)
    for p in pkgs:
        row = {"name": p["name"], "version": p["version"], "description": p["description"],
               "path": p["path"], "pages": [], "reason": ""}
        if p.get("binding"):
            row["reason"] = "a Rust binding (PyO3); its API is on the Rust API page"
        elif not p["modules"]:
            row["reason"] = "no importable package found under its import root"
        elif p["name"] in failed:
            row["reason"] = f"pdoc could not import it at publish: {failed[p['name']]}"
        else:
            row["pages"] = [f"{m}.html" for m in p["modules"] if (out / f"{m}.html").is_file()]
            if not row["pages"]:
                row["reason"] = "pdoc wrote no page for it"
        rows.append(row)

    pages = sorted(out.rglob("*.html"))
    for pg in pages:
        postprocess(pg)
    (out / "index.html").write_text(
        '<!DOCTYPE html><meta charset="utf-8"><title>Python API</title>'
        '<meta http-equiv="refresh" content="0; url=../rust-api/#python">'
        '<p><a href="../rust-api/#python">Python API: see the API hub</a></p>\n', encoding="utf-8")
    if a.hub_json:
        Path(a.hub_json).write_text(json.dumps({"packages": rows}, indent=2) + "\n", encoding="utf-8")
    documented = sum(1 for r in rows if r["pages"])
    print(f"build-python-api-site: {documented} of {len(rows)} package(s) with API pages, {len(pages)} page(s) under {out}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
