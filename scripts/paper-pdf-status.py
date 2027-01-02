#!/usr/bin/env python3
"""paper-pdf-status.py — record each paper's PDF build state for the site.

    python3 -I scripts/paper-pdf-status.py --stage DIR --results FILE \
        --commit SHA --commit-date ISO --repo OWNER/NAME [--run-url URL]

Called by .github/workflows/paper-pdf.yml after every paper has been built
(qou-uist, UI milestone qou-ufju). A paper whose build fails is not published,
so gh-pages keeps its last good PDF; until now nothing on the site said so
(2026-12-11: the main PDF failed from 13:48Z and the site showed no sign).

FILE has one line per paper: `<slug>\t<published|failed>\t<reason>`.

Writes into DIR (published by the caller in the same gh-pages commit):
  papers/<slug>/<slug>.build.json  the latest attempt and the last good PDF
  papers/status.json               every paper's .build.json, in one list
  papers/status.html               the same, as a page a reader can open

The last good PDF is read from DIR/papers/<slug>/<slug>.json when this run
published it, else from gh-pages (`gh api`, needs GH_TOKEN). If neither is
readable the page says "unknown" rather than guessing.
"""
from __future__ import annotations

import argparse
import html
import json
import pathlib
import subprocess
import sys



def last_good(stage: pathlib.Path, repo: str, slug: str) -> dict | None:
    staged = stage / "papers" / slug / f"{slug}.json"
    if staged.is_file():
        return json.loads(staged.read_text(encoding="utf-8"))
    try:
        out = subprocess.run(
            ["gh", "api", "-H", "Accept: application/vnd.github.raw",
             f"repos/{repo}/contents/papers/{slug}/{slug}.json?ref=gh-pages"],
            capture_output=True, text=True, timeout=60, check=True,
        ).stdout
        return json.loads(out)
    except (subprocess.SubprocessError, OSError, json.JSONDecodeError):
        return None


def page_base(repo: str) -> str:
    owner, name = repo.split("/", 1)
    return f"https://{owner}.github.io/{name}"


def render(rows: list[dict], repo: str, built_at: str) -> str:
    e = html.escape
    base = page_base(repo)
    gh = f"https://github.com/{repo}"

    def commit_link(sha: str | None) -> str:
        if not sha:
            return "unknown"
        return f'<a href="{gh}/commit/{e(sha)}"><code>{e(sha[:9])}</code></a>'

    body = []
    for r in rows:
        slug, lg = r["paper"], r.get("lastGood")
        ok = r["state"] == "published"
        state = ('<span class="ok">✓ built and published</span>' if ok
                 else '<span class="bad">✗ failed: the last good PDF stays published</span>')
        reason = "" if ok or not r.get("reason") else f'<div class="why">{e(r["reason"])}</div>'
        run = f' · <a href="{e(r["runUrl"])}">build log</a>' if r.get("runUrl") else ""
        lg_from = commit_link(lg.get("commit")) if lg else "unknown"
        lg_at = e(lg.get("commitDate", "")) if lg else ""
        pages = f'{lg["pages"]} pages' if lg and isinstance(lg.get("pages"), int) else ""
        body.append(
            f'<section class="card"><h2>{e(slug)}</h2>'
            f'<p class="state">{state}</p>{reason}'
            f'<p><a class="btn" href="{base}/papers/{e(slug)}/{e(slug)}.pdf">Open the PDF</a></p>'
            if lg else
            f'<section class="card"><h2>{e(slug)}</h2><p class="state">{state}</p>{reason}'
            f'<p>No PDF published yet.</p>'
        )
        body.append(
            f'<dl><dt>PDF built from</dt><dd>{lg_from} {lg_at} {pages}</dd>'
            f'<dt>Latest build tried</dt><dd>{commit_link(r["attemptedCommit"])} {e(r["attemptedCommitDate"])}{run}</dd></dl>'
            f'</section>'
        )
    failed = [r["paper"] for r in rows if r["state"] != "published"]
    summary = ("Every paper's PDF built from the latest commit." if not failed else
               f"{len(failed)} paper(s) did not build from the latest commit: "
               + ", ".join(e(s) for s in failed) + ". Their last good PDF is still linked below.")
    return f"""<!DOCTYPE html>
<html lang="en"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>PDF build status</title>
<style>
body{{font:1.05rem/1.5 system-ui,sans-serif;max-width:60rem;margin:1rem auto;padding:0 1rem}}
.card{{border:1px solid #ccc;border-radius:.5rem;padding:.2rem 1rem;margin:1rem 0}}
.card h2{{font-size:1.2rem;overflow-wrap:anywhere}}
.btn{{display:inline-block;min-height:44px;line-height:44px;padding:0 1rem;border:2px solid currentColor;border-radius:.4rem;text-decoration:none;font-weight:600}}
.sub{{font-size:.9em;color:#555}}
dl{{font-size:.9em;color:#555}} dt{{font-weight:600}} dd{{margin:0 0 .5rem 0}}
.ok{{color:#176b2c;font-weight:600}} .bad{{color:#a11;font-weight:600}}
.why{{font-family:monospace;font-size:.85em;white-space:pre-wrap;overflow-wrap:anywhere}}
@media (prefers-color-scheme: dark){{body{{background:#111;color:#eee}} .sub,dl{{color:#aaa}} a{{color:#8bf}}
.ok{{color:#6d6}} .bad{{color:#f77}}}}
</style></head><body>
<p><a href="{base}/">← The Quantum Observable Universe</a> · <a href="{base}/how-to-build/">How to build PDFs locally</a></p>
<h1>PDF build status</h1>
<p>{summary}</p>
<p class="sub">Written by <code>paper-pdf.yml</code> for the main commit dated {e(built_at)}. Machine-readable: <a href="status.json">status.json</a>.</p>
{chr(10).join(body)}
</body></html>
"""


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--stage", required=True, type=pathlib.Path)
    ap.add_argument("--results", required=True, type=pathlib.Path)
    ap.add_argument("--commit", required=True)
    ap.add_argument("--commit-date", required=True)
    ap.add_argument("--repo", required=True)
    ap.add_argument("--run-url", default="")
    a = ap.parse_args()

    rows = []
    for line in a.results.read_text(encoding="utf-8").splitlines():
        if not line.strip():
            continue
        slug, state, *rest = line.split("\t")
        if state not in ("published", "failed"):
            print(f"paper-pdf-status: bad state {state!r} for {slug}", file=sys.stderr)
            return 2
        rows.append({
            "$schema": "folio-paper-pdf-build/v1",
            "paper": slug,
            "state": state,
            "reason": rest[0] if rest else "",
            "attemptedCommit": a.commit,
            "attemptedCommitDate": a.commit_date,
            "runUrl": a.run_url,
            "lastGood": last_good(a.stage, a.repo, slug),
        })
    rows.sort(key=lambda r: r["paper"])

    for r in rows:
        d = a.stage / "papers" / r["paper"]
        d.mkdir(parents=True, exist_ok=True)
        (d / f'{r["paper"]}.build.json').write_text(json.dumps(r, indent=2) + "\n", encoding="utf-8")
    papers = a.stage / "papers"
    papers.mkdir(parents=True, exist_ok=True)
    (papers / "status.json").write_text(
        json.dumps({"$schema": "folio-paper-pdf-status/v1", "commit": a.commit,
                    "commitDate": a.commit_date, "papers": rows}, indent=2) + "\n",
        encoding="utf-8")
    (papers / "status.html").write_text(render(rows, a.repo, a.commit_date), encoding="utf-8")
    bad = [r["paper"] for r in rows if r["state"] != "published"]
    print(f"paper-pdf-status: {len(rows)} paper(s), failed: {' '.join(bad) or 'none'}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
