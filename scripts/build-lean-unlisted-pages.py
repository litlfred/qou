#!/usr/bin/env python3
"""build-lean-unlisted-pages: the Lean modules no content block names, by subject.

    python3 -I scripts/build-lean-unlisted-pages.py --out SITE/en/lean/without-blocks
        [--lean-site SITE/en/lean] [--ref COMMIT] [--ledger FILE]

Owner ruling 2026-12-22 (DR-1177, issue #17304): Lean files with no block are
listed on a generated page; a block is still written topic by topic when asked
for. Called by `scripts/site-step.sh lean`, after the Lean sub-KGs are in place.

The list is `scripts/lean-kg-coverage.py --json`, computed at publish, so a
module leaves the page once a block names it. `--ledger FILE` reads a saved
copy instead. Written under --out:

  index.html       the subjects, with the number of modules in each
  <subject>.html   one row per module: its name, linked to the published Lean
                   render when that holds it and to the source file otherwise,
                   the heading of its module comment, and its theorem count

The subject is the module's directory. `QOU.Transcendental.<Subject>` holds the
analytic half of a subject, so those modules are listed with it and marked; the
rest of `QOU.Transcendental` is the subject "Analysis".

Exit: 0 written · 2 no coverage list.
"""
from __future__ import annotations

import argparse
import html
import json
import re
import subprocess
import sys
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
HEADING = re.compile(r"/-!\s*#+[ \t]*(.+(?:\n(?!\s*\n|\s*[#*-]|\s*-/).+)*)")
CAMEL = re.compile(r"(?<=[a-z0-9])(?=[A-Z])")
TITLES = {  # where splitting the directory name does not give the subject's name
    "QOU": "General",
    "Transcendental": "Analysis",
    "BraidKnotOctonion": "Braids, knots and octonions",
    "BringsSurface": "Bring's surface",
    "FieldWithOneElement": "The field with one element",
    "GaussManin": "Gauss–Manin connection",
    "GrobnerShirshov": "Gröbner–Shirshov bases",
    "HeckeTemperleyLieb": "Hecke and Temperley–Lieb algebras",
    "MathlibExt": "General mathematics (extensions of Mathlib)",
    "PreTranscription": "Pre-transcription",
    "QBeta": "q-beta",
    "QCalculus": "q-calculus",
    "QGeometricLanglands": "q-geometric Langlands",
    "ToricConicOpt": "Toric and conic optimisation",
    "TwistedFrobeniusHopf": "Twisted Frobenius and Hopf algebras",
    "UGB": "Unital Gröbner bases",
}
KATEX = "https://cdn.jsdelivr.net/npm/katex@0.16.11/dist"  # the KaTeX the Rust and Python API pages load
KATEX_HEAD = (
    f'<link rel="stylesheet" href="{KATEX}/katex.min.css">'
    f'<script defer src="{KATEX}/katex.min.js"></script>'
    f'<script defer src="{KATEX}/contrib/auto-render.min.js" onload="renderMathInElement(document.body,'
    "{delimiters:[{left:'$$',right:'$$',display:true},{left:'$',right:'$',display:false}],throwOnError:false})\"></script>"
)


def subject(module: str, algebraic: set[str]) -> tuple[str, bool]:
    """(subject, analytic?) of a module: its directory below QOU, or its library."""
    parts = module.split(".")
    if parts[0] != "QOU":
        return parts[0], False
    if parts[1:2] == ["Transcendental"]:
        return (parts[2] if parts[2:3] and parts[2] in algebraic else "Transcendental"), True
    return (parts[1] if len(parts) > 2 else "QOU"), False


def title(subj: str) -> str:
    if subj in TITLES:
        return TITLES[subj]
    first, *rest = CAMEL.split(subj)
    return " ".join([first, *(w.lower() for w in rest)])


def heading(text: str) -> str:
    m = HEADING.search(text)
    if not m:
        return ""
    text = " ".join(m.group(1).split()).removesuffix("-/").strip()
    return re.sub(r"^`?[A-Z]\w*(?:\.\w+)+`?\s*[—–:-]+\s*(?=\S)", "", text)  # the module column has the name


def inline(text: str) -> str:
    return re.sub(r"`([^`]+)`", r"<code>\1</code>", html.escape(text))


def page(name: str, body: str) -> str:
    katex = KATEX_HEAD if "$" in body else ""
    return ('<!doctype html>\n<html lang="en"><head><meta charset="utf-8">'
            '<meta name="viewport" content="width=device-width, initial-scale=1">'
            f"<title>{html.escape(name)} | Quantum Observable Universe</title>"
            "<style>table{border-collapse:collapse;width:100%}th,td{text-align:left;vertical-align:top;"
            "padding:.35em .6em;border-bottom:1px solid #8884}td{overflow-wrap:anywhere}"
            "td.n,th.n{text-align:right;white-space:nowrap}</style>"
            f"{katex}</head>\n"
            f'<body><main class="fa-page-main"><h1>{html.escape(name)}</h1>\n{body}\n</main></body></html>\n')


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("--out", required=True)
    ap.add_argument("--lean-site", help="the published sub-KGs' directory; without it every link goes to the source")
    ap.add_argument("--ref", default="main", help="commit the source links point at")
    ap.add_argument("--ledger", help="a saved `lean-kg-coverage.py --json` output")
    a = ap.parse_args()

    if a.ledger:
        text = Path(a.ledger).read_text(encoding="utf-8")
    else:
        run = subprocess.run([sys.executable, "-I", str(ROOT / "scripts" / "lean-kg-coverage.py"), "--json"],
                             cwd=ROOT, capture_output=True, text=True)
        if run.returncode:
            sys.stderr.write(run.stderr)
            return 2
        text = run.stdout
    entries = json.loads(text)["entries"]
    if not entries:
        print("build-lean-unlisted-pages: the coverage list is empty", file=sys.stderr)
        return 2

    rendered: dict[str, str] = {}
    for index in sorted(Path(a.lean_site).glob("*/data/index.json")) if a.lean_site else []:
        for m in json.loads(index.read_text(encoding="utf-8"))["modules"]:
            rendered.setdefault(m["name"], index.parent.parent.name)

    repo = json.loads((ROOT / "qou.json").read_text(encoding="utf-8"))["repository"]
    groups: dict[str, list[tuple[str, bool, dict]]] = defaultdict(list)
    algebraic = {subject(m, set())[0] for m in entries if not m.startswith("QOU.Transcendental.")}
    for module, e in entries.items():
        if e["status"] == "needs-block":
            subj, analytic = subject(module, algebraic)
            groups[subj].append((module, analytic, e))

    out = Path(a.out)
    out.mkdir(parents=True, exist_ok=True)
    total = sum(map(len, groups.values()))
    listing = []
    for subj in sorted(groups, key=lambda s: title(s).lower()):
        rows = []
        for module, analytic, e in sorted(groups[subj]):
            href = (f"../{rendered[module]}/#/m/{module}" if module in rendered
                    else f"https://github.com/{repo}/blob/{a.ref}/{e['file']}")
            about = inline(heading((ROOT / e["file"]).read_text(encoding="utf-8", errors="replace")))
            if analytic and subj != "Transcendental":
                about += " <em>(analytic)</em>"
            if e.get("disposition"):
                about += f" <em>({html.escape(e['disposition'])}: {inline(e.get('reason', ''))})</em>"
            rows.append(f'<tr><td><a href="{html.escape(href)}"><code>{html.escape(module)}</code></a></td>'
                        f'<td>{about}</td><td class="n">{e["theorems"]}</td></tr>')
        n = len(rows)
        (out / f"{subj}.html").write_text(page(
            f"Lean modules without a block: {title(subj)}",
            f'<p><a href="./">All subjects</a>. {n:,} module{"s" * (n != 1)} that no block of the paper names.</p>\n'
            '<table><thead><tr><th>Module</th><th>About</th><th class="n">Theorems</th></tr></thead><tbody>\n'
            + "\n".join(rows) + "\n</tbody></table>"), encoding="utf-8")
        listing.append(f'<tr><td><a href="{subj}.html">{html.escape(title(subj))}</a></td><td class="n">{n:,}</td></tr>')
    (out / "index.html").write_text(page(
        "Lean modules without a block",
        f"<p>{total:,} of the {len(entries):,} Lean library modules are not named by any block of the paper. "
        "They are listed here by subject, each linked to its Lean. A module leaves the list when a block names it. "
        'Reproduce locally: <a href="../../../how-to-build/">How to build &amp; verify</a>.</p>\n'
        '<table><thead><tr><th>Subject</th><th class="n">Modules</th></tr></thead><tbody>\n'
        + "\n".join(listing) + "\n</tbody></table>"), encoding="utf-8")
    print(f"build-lean-unlisted-pages: {total} modules in {len(groups)} subjects -> {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
