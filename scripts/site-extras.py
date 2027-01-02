#!/usr/bin/env python3
"""site-extras — qou's own pieces of the platform-built site.

qou's site is built by cat-harness-tools' build-instance-site.ts from the
recipe in index.config.json (owner ruling 2026-11-24, "1 qou is platform
later"; the dth-hrh layout). The platform writes the "Documents" landing and
one interactive page per paper (folio-assistant-core build-document-site.ts).
This script writes the few things that are qou's own, each called from
scripts/site-step.sh:

  --landing-source SRC   add CONTRIBUTING, LICENSE and the source repository to
                         the landing's "Also on this site" list in SRC/index.md
                         (the platform lists the declared visualisers there:
                         Accuracy, QA, Work plan, Lean). Idempotent.
  --redirects SITE       SITE/papers/<slug>/index.html -> en/<slug>/ for every
                         paper the site built, keeping ?query#fragment (owner,
                         2026-11-24: ".../papers/quantum-observable-universe/
                         [should be] the interactive paper through the harness,
                         not the PDF view"). Files already on the publish branch
                         under papers/ (the PDFs publish-paper-pdf.sh writes)
                         are not part of this build and are not touched.
  --export-index DIR --paper SLUG
                         DIR/index.html: the paper's exports, every file in DIR
                         with its size, as the platform's export page lists them.
  --contributing MD --out HTML
                         CONTRIBUTING.md as a page (pandoc when present, else
                         preformatted), for the rail pass to frame.
  --relink SITE          the papers' own links that the page cannot serve, made
                         to resolve, on en/<slug>/ and on every translation of it
                         (whose links the platform rebased onto en/<slug>/): a link to a block's .md becomes that block's
                         anchor on the page (its label); an image beside a block is
                         copied next to the page; a simulator page is copied to
                         /simulators/; any other repository file (a witness .json,
                         a .lean, a .py) links to it on GitHub at this commit.
                         What none of these covers is left for the link check.
  --figures SITE         on en/<slug>/ and its translations: the picture of every
                         figure block whose node names an image file (meta.file /
                         meta.altFile), which the platform's page leaves out, and a
                         button that opens the live simulator in a side panel on
                         every such figure made by one and on every sim: block
                         (simulators/lib/sim-side-panel.js). index.html loads a
                         block when the reader reaches it, from <slug>/blocks/*.json
                         (a translation: <slug>/i18n/<loc>/blocks/), so those files
                         get the same as index.hydrated.html. Idempotent.
  --simulators SITE      every tracked file under simulators/ copied to
                         SITE/simulators/ with its directories (so a page's
                         ./pkg/ WebAssembly and ./three.min.js resolve), and
                         SITE/simulators/index.html listing each page by its
                         <title>; then SITE/en/simulations/index.html, the
                         Simulations folder (qou.json `simulators/`), listing
                         the built simulations and every simulator page.
  --lean-roots LAKEFILE  the module roots of one Lake package, comma-separated, for
                         lean-kg-publish --modules (one Lean sub-KG per package).
  --keep-old-root PAGES  a root index.html on the publish checkout that the
                         platform did not write is kept as index-<YYYY-MM>.html
                         before the publish replaces it.

Every link is derived from the checkout; nothing names a page by hand except
the three repository files above.
"""
from __future__ import annotations

import argparse
import html
import json
import re
import shutil
import subprocess
import sys
from datetime import datetime
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
MARK = "<!-- qou site-extras -->"


def esc(s: str) -> str:
    return html.escape(s, quote=True)


def declaration() -> dict:
    return json.loads((ROOT / "qou.json").read_text(encoding="utf-8"))


def landing_source(src: Path) -> int:
    idx = src / "index.md"
    if not idx.is_file():
        print(f"site-extras: {idx} not found (site:document writes it)", file=sys.stderr)
        return 2
    text = idx.read_text(encoding="utf-8")
    if MARK in text:
        return 0
    repo = declaration().get("repository", "")
    items = [
        '<li><a href="how-to-build/">How to build and verify</a></li>',
        '<li><a href="contributing/">Contributing</a></li>',
        '<li><a href="LICENSE.txt">License (CC BY 4.0)</a></li>',
    ]
    if repo:
        items.append(f'<li><a href="https://github.com/{esc(repo)}">Source repository</a></li>')
    block = MARK + "\n" + "\n".join(items) + "\n"
    if "<h2>Also on this site</h2>" in text:
        text = re.sub(r"(<h2>Also on this site</h2>\s*<ul>\n)", lambda m: m.group(1) + block, text, count=1)
    else:
        text = text.replace("{% endraw %}", f"<h2>Also on this site</h2>\n<ul>\n{block}</ul>\n{{% endraw %}}", 1)
    idx.write_text(text, encoding="utf-8")
    print(f"site-extras: {len(items)} link(s) added to the landing")
    return 0


def built_papers(site: Path) -> list[tuple[str, str]]:
    out = []
    for d in sorted((ROOT / "folio").iterdir()):
        s = d.name
        if (d / f"{s}.ts").is_file() and (site / "en" / s / "index.html").is_file():
            page = (site / "en" / s / "index.html").read_text(encoding="utf-8", errors="replace")
            m = re.search(r"<title>(.*?)</title>", page, re.S)
            out.append((s, html.unescape(m.group(1).split("|")[0].strip()) if m else s))
    return out


def redirects(site: Path) -> int:
    n = 0
    for slug, title in built_papers(site):
        out = site / "papers" / slug / "index.html"
        out.parent.mkdir(parents=True, exist_ok=True)
        target = f"../../en/{slug}/"
        out.write_text(f"""<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>{esc(title)}</title>
<link rel="canonical" href="{esc(target)}">
<meta http-equiv="refresh" content="0; url={esc(target)}">
<script>location.replace({json.dumps(target)} + location.search + location.hash);</script>
</head>
<body><p>{esc(title)} is at <a href="{esc(target)}">its page</a>.</p></body>
</html>
""", encoding="utf-8")
        n += 1
    print(f"site-extras: {n} papers/<slug>/ redirect(s) to en/<slug>/")
    return 0


ATTR = re.compile(r'(\s(?:href|src)=")([^"#?]*)([^"]*)(")')


def block_labels(slug: str) -> dict[str, list[str]]:
    """block file stem -> its label(s), from folio/<slug>/**/<stem>.ts."""
    out: dict[str, list[str]] = {}
    for ts in (ROOT / "folio" / slug).rglob("*.ts"):
        m = re.search(r'\blabel:\s*["\']([^"\']+)["\']', ts.read_text(encoding="utf-8", errors="replace"))
        if m:
            out.setdefault(ts.stem, []).append(m.group(1))
    return out


def commit_sha() -> str:
    import os
    sha = os.environ.get("SITE_COMMIT")
    if sha:
        return sha
    return subprocess.run(["git", "-C", str(ROOT), "rev-parse", "HEAD"], capture_output=True, text=True).stdout.strip() or "main"


def relink(site: Path) -> int:
    import os
    import posixpath
    repo = declaration().get("repository", "")
    sha = commit_sha()
    blob = f"https://github.com/{repo}/blob/{sha}/"
    counts = {"anchor": 0, "copied": 0, "github": 0, "left": 0}
    # Every locale the site built: en/ (the source) and each translation
    # (<loc>/<slug>/, folio-assistant-core build-document-site.ts).
    locales = sorted(d.name for d in site.iterdir() if d.is_dir() and re.fullmatch(r"[a-z]{2,3}(?:-[A-Za-z0-9]+)?", d.name))
    for slug, _title in built_papers(site):
        labels = block_labels(slug)
        chapters = [d for d in (ROOT / "folio" / slug).iterdir() if d.is_dir()]
        en_dir = site / "en" / slug

        def resolve(path: str, rest: str) -> str | None:
            """A link written for en/<slug>/ -> what it should be there, or None to leave it."""
            if (en_dir / path).exists():
                return None
            if path.endswith(".md"):
                lab = labels.get(Path(path).stem, [])
                if len(lab) == 1:
                    counts["anchor"] += 1
                    return f"#{lab[0]}"
            for base in [*chapters, ROOT / "folio" / slug]:
                repo_path = Path(os.path.normpath(base / path))
                if not repo_path.is_file():
                    continue
                try:
                    rel = repo_path.relative_to(ROOT).as_posix()
                except ValueError:
                    continue
                if repo_path.suffix.lower() in {".png", ".jpg", ".jpeg", ".gif", ".svg", ".webp"} and ".." not in path:
                    dst = en_dir / path
                    dst.parent.mkdir(parents=True, exist_ok=True)
                    shutil.copyfile(repo_path, dst)
                    counts["copied"] += 1
                    return f"{path}{rest}"
                counts["github"] += 1
                return f"{blob}{rel}{rest}"
            return None

        for loc in locales:
            page_dir = site / loc / slug
            here = f"{loc}/{slug}"
            for page in sorted(page_dir.glob("index*.html")):
                text = page.read_text(encoding="utf-8")

                def fix(m: re.Match) -> str:
                    pre, path, rest, post = m.groups()
                    if not path or re.match(r"^[a-z][a-z0-9+.-]*:", path) or path.startswith("//"):
                        return m.group(0)
                    if path.startswith("/"):
                        name = path.lstrip("/")
                        src = ROOT / "simulators" / name
                        if src.is_file():
                            dst = site / "simulators" / name
                            dst.parent.mkdir(parents=True, exist_ok=True)
                            shutil.copyfile(src, dst)
                            counts["copied"] += 1
                            return f"{pre}../../simulators/{name}{rest}{post}"
                        counts["left"] += 1
                        return m.group(0)
                    if loc == "en":
                        out = resolve(path, rest)
                    else:
                        # A translated page holds the source page's links rebased
                        # onto en/<slug>/ (rebaseHtmlUrls): resolve them as the
                        # source page would, then rebase the result back here.
                        if (page_dir / path).exists():
                            return m.group(0)
                        target = posixpath.normpath(posixpath.join(here, path))
                        if not target.startswith("en/"):
                            return m.group(0)  # another locale's page, or the site's own assets
                        out = resolve(posixpath.relpath(target, f"en/{slug}"), rest)
                        if out is not None and not out.startswith("#") and not re.match(r"^[a-z][a-z0-9+.-]*:", out):
                            out = posixpath.relpath(posixpath.join(f"en/{slug}", out[: len(out) - len(rest)] if rest else out), here) + rest
                    if out is None:
                        if not (page_dir / path).exists():
                            counts["left"] += 1
                        return m.group(0)
                    return f"{pre}{out}{post}"

                new = ATTR.sub(fix, text)
                if new != text:
                    page.write_text(new, encoding="utf-8")
    print(f"site-extras: relinked papers' own links: {counts}")
    return 0


def scene_url(page: str, params: dict) -> str:
    """The simulator page at a view's parameters, as the viewer's simUrl() writes it."""
    from urllib.parse import urlencode
    val = {k: str(v).lower() if isinstance(v, bool) else str(v) for k, v in params.items()}
    return f"../../{page}" + (f"?{urlencode(val)}" if val else "")


def figure_inserts(slug: str) -> dict[str, tuple[str, str | None]]:
    """block label -> (HTML to put in the block, repository path of its picture)."""
    sims = {s["ref"]: s for s in json.loads((ROOT / "simulators/index.json").read_text(encoding="utf-8"))["simulators"]
            if (ROOT / s["page"]).is_file()}

    def button(url: str, title: str) -> str:
        return (f'<p class="qou-sim"><button type="button" class="qou-sim-open" data-sim-open="{esc(url)}" '
                f'data-sim-title="{esc(title)}">Open the simulator</button></p>')

    out: dict[str, tuple[str, str | None]] = {}
    for node in sorted((ROOT / "folio" / slug).rglob("*.jsonld")):
        d = json.loads(node.read_text(encoding="utf-8"))
        label, meta = d.get("label"), d.get("meta") or {}
        if not label:
            continue
        if d.get("kind") == "simulator" and label in sims:
            out[label] = (button("../../" + sims[label]["url"], d.get("title") or label), None)
        elif d.get("kind") == "diagram":
            img = next((p for p in (meta.get("altFile"), meta.get("file"))
                        if p and Path(p).suffix.lower() in {".svg", ".png", ".jpg", ".webp"} and (ROOT / p).is_file()), None)
            if not img:
                continue
            text = (f'<p class="qou-figure"><img src="../../{esc(img)}" alt="{esc(d.get("title") or label)}" loading="lazy" '
                    f'style="display:block;max-width:100%;height:auto;margin:0 auto;background:#fff"></p>')
            rec = ROOT / (meta.get("provenance") or "-")
            if rec.is_file():
                g = json.loads(rec.read_text(encoding="utf-8"))
                if g["generator"].get("ref") in sims:
                    text += button(scene_url(g["generator"]["path"], g["params"]), g["generator"].get("title") or label)
            out[label] = (text, img)
    return out


def figures(site: Path) -> int:
    shown = buttons = 0
    tag = '<script src="../../simulators/lib/sim-side-panel.js" defer></script>'

    def add(label: str, body: str, at: int, inserts: dict) -> str:
        """The block's HTML with its picture and button at `at`, unless it has them."""
        nonlocal shown, buttons
        html_, img = inserts.get(label, ("", None))
        if not html_ or at < 0 or "data-sim-open=" in body or (img and re.search(r'<img [^>]*' + re.escape(Path(img).stem), body)):
            return body
        buttons += "data-sim-open=" in html_
        if img:
            shown += 1
            (site / img).parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(ROOT / img, site / img)
        return body[:at] + "\n" + html_ + body[at:]

    def after_paragraph(body: str) -> int:
        end = body.find("</p>")
        return end + 4 if end >= 0 else -1

    for slug, _title in built_papers(site):
        inserts = figure_inserts(slug)
        for page in sorted(site.glob(f"*/{slug}/index*.html")):
            text = page.read_text(encoding="utf-8")
            # a block runs from its own anchor to the next block's
            parts = re.split(r'(?=<a id="[a-z]+:[^"]+"></a>)', text)
            for i, part in enumerate(parts):
                m = re.match(r'<a id="([^"]+)"></a>', part)
                if m:
                    parts[i] = add(m.group(1), part, after_paragraph(part), inserts)
            new = "".join(parts)
            # every page of the paper needs the panel: its blocks may come later
            if tag not in new:
                at = new.rfind("</body>")
                new = new[:at] + tag + "\n" + new[at:] if at >= 0 else new + tag + "\n"
            if new != text:
                page.write_text(new, encoding="utf-8")
        for file in sorted([*site.glob(f"{slug}/blocks/*.json"), *site.glob(f"{slug}/i18n/*/blocks/*.json")]):
            blocks = json.loads(file.read_text(encoding="utf-8"))
            new_blocks = {}
            for label, body in blocks.items():
                box = re.match(r"\s*<div[^>]*>", body)
                # a figure's picture goes above its text, a simulator's button below its first paragraph
                at = after_paragraph(body) if label.startswith("sim:") else box.end() if box else 0
                new_blocks[label] = add(label, body, at, inserts)
            if new_blocks != blocks:
                file.write_text(json.dumps(new_blocks, ensure_ascii=False, separators=(",", ":")), encoding="utf-8")
    print(f"site-extras: {shown} figure picture(s) and {buttons} simulator button(s) put on the paper pages")
    return 0


def lean_roots(lakefile: Path) -> int:
    """The module roots of one Lake package: every lean_lib name and the first segment of its globs/roots."""
    import tomllib
    d = tomllib.loads(lakefile.read_text(encoding="utf-8"))
    roots: set[str] = set()
    for lib in d.get("lean_lib", []):
        roots.add(lib["name"])
        for g in [*lib.get("globs", []), *lib.get("roots", [])]:
            roots.add(g.split(".")[0].rstrip("+"))
    print(",".join(sorted(roots)))
    return 0


def human(n: int) -> str:
    for unit in ("B", "KB", "MB", "GB"):
        if n < 1024 or unit == "GB":
            return f"{n:.0f} {unit}" if unit == "B" else f"{n:.1f} {unit}"
        n /= 1024
    return str(n)


def export_index(d: Path, slug: str) -> int:
    files = sorted(p for p in d.iterdir() if p.is_file() and p.name != "index.html")
    rows = "\n".join(f'<li><a href="{esc(p.name)}">{esc(p.name)}</a> — {human(p.stat().st_size)}</li>' for p in files)
    (d / "index.html").write_text(f"""<!doctype html>
<html lang="en">
<head><meta charset="utf-8"><title>Exports | {esc(slug)}</title></head>
<body><main>
<h1>Exports</h1>
<p>The PDF is typeset with LaTeX (scripts/build-paper-pdf.sh); the Word file is the platform's export
(document-export.ts). Both are built from the same commit as this site.</p>
<ul>
{rows}
</ul>
<p><a href="../">Back to the paper</a> · <a href="../../../how-to-build/">How to build PDFs locally</a></p>
</main></body>
</html>
""", encoding="utf-8")
    return 0


def contributing(md: Path, out: Path, title: str | None = None) -> int:
    import os
    out.parent.mkdir(parents=True, exist_ok=True)
    body = None
    if shutil.which("pandoc"):
        r = subprocess.run(["pandoc", "-f", "gfm", "-t", "html", str(md)], capture_output=True, text=True)
        if r.returncode == 0:
            body = r.stdout
    if body is None:
        body = f"<pre>{esc(md.read_text(encoding='utf-8'))}</pre>"
    repo = declaration().get("repository", "")
    try:
        base_rel = md.resolve().parent.relative_to(ROOT.resolve()).as_posix()
    except ValueError:
        base_rel = ""

    def gh(m: re.Match) -> str:
        pre, path, rest, post = m.groups()
        if not path or re.match(r"^[a-z][a-z0-9+.-]*:", path) or path.startswith(("/", "//")):
            return m.group(0)
        joined = os.path.normpath(os.path.join(base_rel, path)).replace("\\", "/")
        if joined.startswith(".."):
            return m.group(0)
        is_dir = path.endswith("/") or (ROOT / joined).is_dir()
        kind = "tree" if is_dir else "blob"
        suffix = "/" if (path.endswith("/") and not joined.endswith("/")) else ""
        return f"{pre}https://github.com/{repo}/{kind}/main/{joined}{suffix}{rest}{post}"

    body = ATTR.sub(gh, body)
    is_howto = md.name.upper().startswith("HOW-TO-BUILD")
    page_title = title or ("How to build and verify | qou" if is_howto else "Contributing | qou")
    nav_html = (
        '<p><a href="../">← Home</a> · <a href="../en/lean/">Lean visualizers</a> · '
        '<a href="../en/accuracy/">Accuracy scorecard</a> · '
        '<a href="https://litlfred.github.io/qou/papers/status.html">PDF build status</a> · '
        '<a href="https://litlfred.github.io/mathlib4/how-to-build/">MathlibContrib build guide</a></p>\n'
        if is_howto
        else '<p><a href="../">← Home</a> · <a href="../how-to-build/">How to build &amp; verify locally</a></p>\n'
    )
    out.write_text(f"""<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>{esc(page_title)}</title>
<style>
:root {{ color-scheme: light dark; }}
.fa-page-main {{ max-width: 58rem; margin: 0 auto; padding: 1.25rem 1rem 3rem; font: 16px/1.55 system-ui, sans-serif; }}
.fa-page-main table {{ border-collapse: collapse; width: 100%; margin: 1rem 0; display: block; overflow-x: auto; }}
.fa-page-main th, .fa-page-main td {{ border: 1px solid #8884; padding: 0.4rem 0.65rem; text-align: left; vertical-align: top; }}
.fa-page-main pre {{ padding: 0.75rem 1rem; overflow-x: auto; border: 1px solid #8884; border-radius: 6px; }}
.fa-page-main code {{ font-size: 0.9em; }}
</style>
</head>
<body><main class="fa-page-main">
{nav_html}{body}
</main></body>
</html>
""", encoding="utf-8")
    return 0


def simulators(site: Path) -> int:
    """Copy simulators/ to SITE/simulators/ and write its index page."""
    r = subprocess.run(["git", "-C", str(ROOT), "ls-files", "-z", "simulators"],
                       capture_output=True, check=True)
    files = [f for f in r.stdout.decode().split("\0") if f and not f.lower().endswith(".md")]
    out = site / "simulators"
    for f in files:
        dst = out / Path(f).relative_to("simulators")
        dst.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(ROOT / f, dst)
    rows = []
    for f in sorted(files):
        rel = Path(f).relative_to("simulators")
        # Top-level pages only: a page in its own directory (bach2013-double-slit-sim/)
        # needs files another step builds, and the landing links that page's own route.
        if rel.suffix != ".html" or len(rel.parts) > 1:
            continue
        text = (ROOT / f).read_text(encoding="utf-8", errors="replace")
        # Data a page fetches from the repository root (../computations/<witness>.json)
        # is copied to the same place on the site, so the relative fetch resolves.
        for dep in sorted(set(re.findall(r"\.\./(computations/[A-Za-z0-9_./-]+\.json)", text))):
            if (ROOT / dep).is_file() and ".." not in dep:
                (site / dep).parent.mkdir(parents=True, exist_ok=True)
                shutil.copyfile(ROOT / dep, site / dep)
        m = re.search(r"<title>(.*?)</title>", text, re.S)
        title = html.unescape(m.group(1).strip()) if m else rel.stem.replace("_", " ")
        href = rel.name
        rows.append(f'<li><a href="{esc(href)}">{esc(title)}</a> <span class="muted"><code>{esc(f)}</code></span></li>')
    repo = declaration().get("repository", "")
    src = f' Source: <a href="https://github.com/{esc(repo)}/tree/main/simulators">simulators/</a>.' if repo else ""
    (out / "index.html").write_text(f"""<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Interactive simulators | qou</title>
<style>
:root {{ color-scheme: light dark; --fg: #1d1d1f; --bg: #fff; --muted: #6e6e73; }}
@media (prefers-color-scheme: dark) {{ :root {{ --fg: #f5f5f7; --bg: #1c1c1e; --muted: #a1a1a6; }} }}
body {{ margin: 0; font: 16px/1.5 system-ui, sans-serif; color: var(--fg); background: var(--bg); }}
main {{ box-sizing: border-box; max-width: 48rem; padding: 1.5rem 1rem 3rem; margin: 0 auto; }}
li {{ margin: 0.4rem 0; overflow-wrap: anywhere; }}
.muted {{ color: var(--muted); font-size: 0.85em; }}
</style>
</head>
<body><main>
<p><a href="../">Home</a> · <a href="../how-to-build/">How to build &amp; verify locally</a></p>
<h1>Interactive simulators</h1>
<p>Each page runs in your browser. What a page draws is explained on the page itself.{src}</p>
<ul>
{chr(10).join(rows)}
</ul>
</main></body>
</html>
""", encoding="utf-8")
    print(f"site-extras: {len(files)} simulator file(s) copied, {len(rows)} page(s) listed at simulators/")
    simulations_folder(site, rows)
    return 0


# The simulations built as pages of their own by `site-step.sh simulations`,
# with the line the folder page shows for each.
BUILT_SIMULATIONS = [
    ("double-slit", "Double-slit simulation, with the measured comparison"),
    ("photon-double-slit", "Photon double-slit simulator"),
]


def simulations_folder(site: Path, simulator_rows: list[str]) -> None:
    """Write SITE/en/simulations/index.html, the Simulations folder.

    Owner, 2026-12-27: "make sure there is a Simulations folder for QOU". qou.json
    declares `simulators/` as a `simulations` graph whose visualiser is this
    page, so the navbar lists it under Folders. It lists the built simulations
    under en/simulations/ that this site holds, then every simulator page.
    """
    out = site / "en" / "simulations"
    out.mkdir(parents=True, exist_ok=True)
    built = [
        f'<li><a href="{esc(slug)}/">{esc(title)}</a></li>'
        for slug, title in BUILT_SIMULATIONS
        if (out / slug / "index.html").is_file()
    ]
    # The simulator rows link from simulators/; from here they are two levels down.
    sims = [re.sub(r'<a href="', '<a href="../../simulators/', r, count=1) for r in simulator_rows]
    built_html = f"<h2>Simulations with measured data</h2>\n<ul>\n{chr(10).join(built)}\n</ul>\n" if built else ""
    (out / "index.html").write_text(f"""<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Simulations | qou</title>
<style>
:root {{ color-scheme: light dark; --fg: #1d1d1f; --bg: #fff; --muted: #6e6e73; }}
@media (prefers-color-scheme: dark) {{ :root {{ --fg: #f5f5f7; --bg: #1c1c1e; --muted: #a1a1a6; }} }}
body {{ margin: 0; font: 16px/1.5 system-ui, sans-serif; color: var(--fg); background: var(--bg); }}
main {{ box-sizing: border-box; max-width: 48rem; padding: 1.5rem 1rem 3rem; margin: 0 auto; }}
li {{ margin: 0.4rem 0; overflow-wrap: anywhere; }}
.muted {{ color: var(--muted); font-size: 0.85em; }}
</style>
</head>
<body><main>
<p><a href="../../">Home</a> · <a href="../../how-to-build/">How to build &amp; verify locally</a></p>
<h1>Simulations</h1>
<p>Each page runs in your browser and draws one of the paper's models from computed values. What a page draws is explained on the page itself.</p>
{built_html}<h2>Interactive simulators</h2>
<p>Also listed with their source files at <a href="../../simulators/">simulators/</a>.</p>
<ul>
{chr(10).join(sims)}
</ul>
</main></body>
</html>
""", encoding="utf-8")
    print(f"site-extras: Simulations folder written at en/simulations/ ({len(built)} built, {len(sims)} simulator page(s))")


def keep_old_root(pages: Path) -> int:
    old = pages / "index.html"
    if not old.is_file():
        return 0
    text = old.read_text(encoding="utf-8", errors="replace")
    if "<title>Documents |" in text:
        return 0
    r = subprocess.run(["git", "-C", str(pages), "log", "-1", "--format=%cI", "--", "index.html"],
                       capture_output=True, text=True, check=False)
    stamp = r.stdout.strip()
    when = datetime.fromisoformat(stamp) if stamp else datetime.fromtimestamp(old.stat().st_mtime)
    keep = pages / f"index-{when.strftime('%Y-%m')}.html"
    if not keep.exists():
        shutil.copyfile(old, keep)
        print(f"site-extras: kept the previous root page as {keep.name}")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--landing-source", type=Path)
    ap.add_argument("--redirects", type=Path)
    ap.add_argument("--export-index", type=Path)
    ap.add_argument("--paper")
    ap.add_argument("--contributing", type=Path)
    ap.add_argument("--title")
    ap.add_argument("--out", type=Path)
    ap.add_argument("--keep-old-root", type=Path)
    ap.add_argument("--relink", type=Path)
    ap.add_argument("--figures", type=Path)
    ap.add_argument("--lean-roots", type=Path)
    ap.add_argument("--simulators", type=Path)
    a = ap.parse_args()
    if a.landing_source:
        return landing_source(a.landing_source)
    if a.redirects:
        return redirects(a.redirects)
    if a.export_index:
        return export_index(a.export_index, a.paper or a.export_index.parent.name)
    if a.contributing:
        return contributing(a.contributing, a.out, a.title)
    if a.keep_old_root:
        return keep_old_root(a.keep_old_root)
    if a.relink:
        return relink(a.relink)
    if a.figures:
        return figures(a.figures)
    if a.simulators:
        return simulators(a.simulators)
    if a.lean_roots:
        return lean_roots(a.lean_roots)
    ap.print_help()
    return 2


if __name__ == "__main__":
    sys.exit(main())
