#!/usr/bin/env python3
"""preview-index.py — list the live staging previews and retire the closed ones.

    python3 -I scripts/preview-index.py --repo OWNER/NAME --out DIR --retired FILE

Run by .github/workflows/preview-index.yml (qou-uipv, UI milestone qou-ufju).
Needs GH_TOKEN for `gh api`.

The review page (/en/review/) reads `branches/index.jsonld` first and a slow,
rate-limited GitHub listing second. The pinned publisher never wrote the index
(the platform's `staging-index.ts` reads `staging-preview.json` records that
qou previews do not carry; they carry `_build-record.json`), so the page always
fell back and said it could not read it. This writes the index in the platform's
shape (`staging-index.ts` `indexJsonld`), from what gh-pages actually holds.

A preview whose pull request is CLOSED (merged or not) is retired: the caller
removes `branches/<slug>/` and this writes `branches/_retired/<slug>.json`
(its build record, the PR and when it closed), the platform's convention.
A preview with no matching PR at all is kept: absence of evidence is not a
close.

Writes into DIR:
  branches/index.jsonld            every live preview, newest first
  branches/index.html              the same as a page, without JavaScript
  branches/_retired/<slug>.json    one per preview retired by this run
and one slug per line into FILE: the previews the caller must remove.
"""
from __future__ import annotations

import argparse
import html
import json
import pathlib
import re
import subprocess
import sys

SLUG_OK = re.compile(r"^[A-Za-z0-9][A-Za-z0-9._-]*$")


def slug_of(branch: str) -> str:
    """The publisher's slug rule (cat-harness-tools stage-local.ts `slugOf`)."""
    s = re.sub(r"[^a-zA-Z0-9._-]", "-", branch)
    s = re.sub(r"-+", "-", s).strip("-")
    return s


def gh(path: str, raw: bool = False):
    cmd = ["gh", "api", path]
    if raw:
        cmd[2:2] = ["-H", "Accept: application/vnd.github.raw"]
    out = subprocess.run(cmd, capture_output=True, text=True, timeout=120)
    if out.returncode != 0:
        raise RuntimeError(f"gh api {path}: {out.stderr.strip()[:200]}")
    return json.loads(out.stdout)


def pulls(repo: str, state: str, pages: int) -> list[dict]:
    got: list[dict] = []
    for page in range(1, pages + 1):
        batch = gh(f"repos/{repo}/pulls?state={state}&sort=updated&direction=desc&per_page=100&page={page}")
        got.extend(batch)
        if len(batch) < 100:
            break
    return got


def pr_of_commit(repo: str, sha: str, slug: str) -> tuple[dict | None, dict | None]:
    """(open PR, closed PR) whose head branch has this slug and holds `sha`."""
    try:
        found = gh(f"repos/{repo}/commits/{sha}/pulls")
    except (RuntimeError, json.JSONDecodeError):
        return None, None
    for p in found:
        if slug_of(p["head"]["ref"]) != slug:
            continue
        return (p, None) if p.get("state") == "open" else (None, p)
    return None, None


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--repo", required=True)
    ap.add_argument("--out", required=True, type=pathlib.Path)
    ap.add_argument("--retired", required=True, type=pathlib.Path)
    a = ap.parse_args()

    try:
        listing = gh(f"repos/{a.repo}/contents/branches?ref=gh-pages")
    except RuntimeError as e:
        print(f"preview-index: cannot list branches/ on gh-pages: {e}", file=sys.stderr)
        return 1
    slugs = sorted(e["name"] for e in listing if e.get("type") == "dir" and SLUG_OK.match(e["name"]))

    open_by_slug = {slug_of(p["head"]["ref"]): p for p in pulls(a.repo, "open", 5)
                    if p["head"]["repo"] and p["head"]["repo"]["full_name"] == a.repo}
    # Closed PRs, most recently updated first: enough to cover any preview
    # still on gh-pages, since every close triggers this run.
    closed_by_slug: dict[str, dict] = {}
    for p in pulls(a.repo, "closed", 3):
        s = slug_of(p["head"]["ref"])
        closed_by_slug.setdefault(s, p)

    live, retired = [], []
    for slug in slugs:
        try:
            rec = gh(f"repos/{a.repo}/contents/branches/{slug}/_build-record.json?ref=gh-pages", raw=True)
        except (RuntimeError, json.JSONDecodeError):
            rec = {}
        pr = open_by_slug.get(slug)
        closed = closed_by_slug.get(slug)
        if pr is None and closed is None and rec.get("commit"):
            # The closed listing covers only the most recently updated PRs, and
            # this repo closes hundreds a day, so a preview can outlive its PR's
            # place in it (claude-dictionary-open-braids-2026-12-14 stayed live,
            # with no branch, after #14287 merged). The build record's commit
            # names the PR exactly.
            pr, closed = pr_of_commit(a.repo, rec["commit"], slug)
        if pr is None and closed is not None:
            c = closed
            retired.append(slug)
            d = a.out / "branches" / "_retired"
            d.mkdir(parents=True, exist_ok=True)
            (d / f"{slug}.json").write_text(json.dumps({
                "$schema": "qou-retired-preview/v1",
                "slug": slug,
                "branch": c["head"]["ref"],
                "pr": c["number"],
                "prClosedAt": c.get("closed_at"),
                "prMerged": bool(c.get("merged_at")),
                "buildRecord": {k: rec.get(k) for k in ("builtAt", "commit", "base", "builder") if k in rec},
            }, indent=2) + "\n", encoding="utf-8")
            continue
        node = {
            "@id": f"./{slug}/",
            "@type": ["prov:Entity", "PreviewGraph"],
            "prov:wasDerivedFrom": {"@id": f"./{slug}/_build-record.json"},
            "slug": slug,
            "branch": pr["head"]["ref"] if pr else "",
            "commit": rec.get("commit", ""),
            "builtAt": rec.get("builtAt", ""),
        }
        if pr:
            node["pr"] = pr["number"]
            node["title"] = pr.get("title", "")
        live.append(node)
    live.sort(key=lambda n: (n["builtAt"], n["slug"]), reverse=True)

    b = a.out / "branches"
    b.mkdir(parents=True, exist_ok=True)
    (b / "index.jsonld").write_text(json.dumps({
        "@context": {"prov": "http://www.w3.org/ns/prov#",
                     "PreviewGraph": "https://litlfred.github.io/cat-harness/v0/ns/PreviewGraph"},
        "@id": "./index.jsonld",
        "@graph": live,
    }, indent=2) + "\n", encoding="utf-8")

    e = html.escape
    gh_url = f"https://github.com/{a.repo}"
    rows = []
    for n in live:
        pr = f' · <a href="{gh_url}/pull/{n["pr"]}">PR #{n["pr"]}</a> {e(n.get("title", ""))}' if "pr" in n else ""
        rows.append(f'<li><a class="btn" href="{e(n["slug"])}/">{e(n["branch"] or n["slug"])}</a>{pr}'
                    f'<br><span class="sub"><code>{e(n["commit"][:7])}</code> · built {e(n["builtAt"][:16].replace("T", " "))} UTC</span></li>')
    (b / "index.html").write_text(f"""<!DOCTYPE html>
<html lang="en"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Staging previews</title>
<link rel="alternate" type="application/ld+json" href="index.jsonld">
<style>body{{font:1.05rem/1.5 system-ui,sans-serif;max-width:48rem;margin:1rem auto;padding:0 1rem}}
li{{margin:.8rem 0;overflow-wrap:anywhere}} .btn{{display:inline-block;min-height:44px;line-height:44px;font-weight:600}}
.sub{{font-size:.9em;color:#555}}
@media (prefers-color-scheme: dark){{body{{background:#111;color:#eee}} .sub{{color:#aaa}} a{{color:#8bf}}}}</style>
</head><body>
<p><a href="../">← Main site</a> · <a href="../en/review/">Review page</a></p>
<h1>Staging previews</h1>
<p>{len(live)} live. A preview is built when its pull request has the <code>preview</code> label, and is removed when the pull request closes.</p>
<ul>
{chr(10).join(rows)}
</ul>
</body></html>
""", encoding="utf-8")

    a.retired.write_text("".join(s + "\n" for s in retired), encoding="utf-8")
    print(f"preview-index: {len(live)} live, {len(retired)} retired: {' '.join(retired) or 'none'}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
