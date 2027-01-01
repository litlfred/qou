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
  branches/index.html              every OPEN PR (stage, thread, checks, preview),
                                   readable without JavaScript (issue #20876)
  branches/prs.json                the same rows as data, with the check snapshot
  branches/dashboard.js            filters + live PR-list refresh in the browser
  branches/_retired/<slug>.json    one per preview retired by this run
and one slug per line into FILE: the previews the caller must remove.
"""
from __future__ import annotations

import argparse
import datetime as dt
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


# ── PR dashboard (issue #20876) ───────────────────────────────────────────
# The page lists EVERY open PR, not only the previewed ones: stage, owning
# thread, checks and preview. It is generated here (the static snapshot, with
# the checks) and refreshed live in the browser from the public GitHub API
# (the PR list only, ~2 unauthenticated calls), so state, labels and titles are
# current on every load while the check badges are as of the last snapshot.

OWNER_LABEL = re.compile(r"owner", re.I)
THREAD_RE = re.compile(r"claude\.ai/code/project/(chan_\w+)\?thread=(cmsg_\w+)")
SESSION_RE = re.compile(r"claude\.ai/code/(session_\w+)")


def stage_of(p: dict) -> str:
    labels = [l["name"] for l in p.get("labels", [])]
    if p.get("draft"):
        return "draft"
    if any(OWNER_LABEL.search(l) for l in labels):
        return "owner"
    if "ready-to-merge" in labels:
        return "merge"
    return "ready"


def thread_of(body: str) -> dict:
    m = THREAD_RE.search(body or "")
    if m:
        return {"kind": "thread", "url": f"https://claude.ai/code/project/{m.group(1)}?thread={m.group(2)}"}
    m = SESSION_RE.search(body or "")
    if m:
        return {"kind": "session", "url": f"https://claude.ai/code/{m.group(1)}"}
    return {}


def check_state(runs: list[dict], pick) -> str:
    """'ok' | 'fail' | 'run' | 'skip' | '' (no such check) for the runs `pick` selects."""
    mine = [r for r in runs if pick(r["name"])]
    if not mine:
        return ""
    if any(r["status"] != "completed" for r in mine):
        return "run"
    concl = {r.get("conclusion") for r in mine}
    if concl & {"failure", "timed_out", "cancelled", "action_required", "startup_failure"}:
        return "fail"
    if "success" in concl:
        return "ok"
    return "skip"


def checks_of(repo: str, sha: str) -> dict:
    try:
        runs = gh(f"repos/{repo}/commits/{sha}/check-runs?per_page=100").get("check_runs", [])
    except (RuntimeError, json.JSONDecodeError):
        return {}
    return {
        "preflight": check_state(runs, lambda n: n == "preflight"),
        "qa": check_state(runs, lambda n: n == "qa" or n.endswith("/ qa")),
        "build": check_state(runs, lambda n: n == "publish / publish" or n.endswith("/ publish")),
        "anyFail": check_state(runs, lambda n: True) == "fail",
    }


def previous_board(repo: str) -> dict:
    """The prs.json already on gh-pages, or {} when there is none."""
    try:
        return gh(f"repos/{repo}/contents/branches/prs.json?ref=gh-pages", raw=True)
    except (RuntimeError, json.JSONDecodeError):
        return {}


def previous_checks(old: dict) -> dict:
    """{(number, head): checks} from the board already on gh-pages, for --no-checks."""
    return {(r["number"], r["head"]): r["checks"] for r in old.get("prs", []) if r.get("checks")}


def manager_claim(old: dict, name: str, session: str, since: str, now: str) -> dict | None:
    """The active merge manager's claim shown on the board.

    A run with --manager-session is the active merge manager refreshing: it
    claims the board. activeSince is kept from the previous claim while the
    same session holds it, and restarts when a new session takes over (or
    is given with --active-since). A run without it (the workflow) keeps
    the previous claim untouched, so the board still names the manager."""
    prev = old.get("mergeManager") or None
    if not session:
        return prev
    same = prev and prev.get("session") == session
    return {
        "name": name or (prev or {}).get("name", ""),
        "session": session,
        "activeSince": since or (prev["activeSince"] if same else now),
        "lastRefresh": now,
    }


def newer_than_close(rec: dict, closed: dict) -> bool:
    """True when the preview was built from a commit that is not the closed
    PR's head, after that PR closed: new work on a reused branch."""
    built, closed_at = rec.get("builtAt") or "", closed.get("closed_at") or ""
    commit, head = rec.get("commit") or "", closed["head"]["sha"]
    return bool(built and closed_at and commit and commit != head and built > closed_at)


TRAIN_SCHEMA = pathlib.Path(__file__).resolve().parent.parent / "schemas/merge-train/merge-train.schema.json"
BLOCKER_TEXT = {"owner-tap": "needs owner tap", "red-gate": "red gate", "repin": "needs repin",
                "conflict": "merge conflict", "waiting": "waiting", "other": "blocked"}


def load_train(path: pathlib.Path, repo: str, open_by_number: dict, now: str) -> dict:
    """Read the merge manager's train file (qou-merge-train/v1), check it
    against the schema, and add each PR's title, URL and state. A PR in
    this repository comes from the open-PR list already fetched; one in
    another repository costs one gh call, and when that repository is out
    of the token's reach the entry keeps the title the file gave."""
    data = json.loads(path.read_text(encoding="utf-8"))
    try:
        import jsonschema
        jsonschema.validate(data, json.loads(TRAIN_SCHEMA.read_text(encoding="utf-8")))
    except ImportError:
        if data.get("$schema") != "qou-merge-train/v1" or not isinstance(data.get("entries"), list):
            raise SystemExit(f"preview-index: {path} is not a qou-merge-train/v1 file")
    keys = [f'{x["repo"]}#{x["pr"]}' for x in data["entries"]]
    if len(set(keys)) != len(keys):
        raise SystemExit("preview-index: a PR appears twice in the merge train")
    entries = []
    for i, x in enumerate(data["entries"], 1):
        key = f'{x["repo"]}#{x["pr"]}'
        e_ = {"position": i, "key": key, "repo": x["repo"], "pr": x["pr"],
              "url": f'https://github.com/{x["repo"]}/pull/{x["pr"]}',
              "title": x.get("title", ""), "state": "",
              "dependsOn": x.get("dependsOn", []), "blockers": x.get("blockers", []),
              "note": x.get("note", "")}
        p_ = open_by_number.get(x["pr"]) if x["repo"] == repo else None
        if p_ is None:
            try:
                p_ = gh(f'repos/{x["repo"]}/pulls/{x["pr"]}')
            except (RuntimeError, json.JSONDecodeError):
                p_ = None
        if p_:
            e_["title"] = e_["title"] or p_.get("title", "")
            e_["state"] = "merged" if p_.get("merged_at") else ("draft" if p_.get("draft") else p_.get("state", ""))
        entries.append(e_)
    for e_ in entries:
        unknown = [d for d in e_["dependsOn"] if d not in keys]
        e_["dependsOutside"] = unknown  # waits on a PR that is not itself in the train
    return {"$schema": "qou-merge-train/v1", "note": data.get("note", ""), "updatedAt": now,
            "entries": entries}


def dashboard_rows(repo: str, prs: list[dict], live: list[dict], with_checks: bool, old: dict) -> list[dict]:
    """One row per open PR. Without checks, a PR whose head has not moved keeps
    the badges of the board already published, so a --no-checks run (the
    workflow's) does not wipe the merge manager's snapshot."""
    by_pr = {n["pr"]: n for n in live if "pr" in n}
    carried = {} if with_checks else previous_checks(old)
    rows = []
    for p in prs:
        st = stage_of(p)
        row = {
            "number": p["number"],
            "title": p.get("title", ""),
            "stage": st,
            "labels": [l["name"] for l in p.get("labels", [])],
            "head": p["head"]["sha"],
            "branch": p["head"]["ref"],
            "updatedAt": p.get("updated_at", ""),
            "createdAt": p.get("created_at", ""),
            "author": (p.get("user") or {}).get("login", ""),
            "thread": thread_of(p.get("body") or ""),
        }
        n = by_pr.get(p["number"])
        if n:
            row["preview"] = n["slug"]
        if with_checks and st != "draft":
            row["checks"] = checks_of(repo, row["head"])
        elif (p["number"], row["head"]) in carried:
            row["checks"] = carried[(p["number"], row["head"])]
        rows.append(row)
    rows.sort(key=lambda r: r["updatedAt"], reverse=True)
    return rows


STAGES = [("owner", "Needs your tap"), ("merge", "Ready to merge"),
          ("ready", "Ready, not yet checked"), ("draft", "Draft")]


RAIL_SOURCE = "simulators/index.html"  # a folder page the site build gives the shared rail


def rail_chrome(repo: str) -> tuple[str, str]:
    """The site's left rail and page bar, copied from a railed gh-pages page.

    branches/ is written straight onto gh-pages after the site build, so the
    platform's rail pass never sees it. Reading the tags from a page that
    pass did see keeps the hashed rail file names (rail-<hash>.js,
    row-<hash>.js) right after every Site publish. Both pages sit one folder
    deep, so their ../ prefixes carry over unchanged. Returns (head, body)
    fragments, or two empty strings when the source page has no rail."""
    try:
        out = subprocess.run(["gh", "api", "-H", "Accept: application/vnd.github.raw",
                              f"repos/{repo}/contents/{RAIL_SOURCE}?ref=gh-pages"],
                             capture_output=True, text=True, timeout=120)
    except (OSError, subprocess.TimeoutExpired):
        return "", ""
    src = out.stdout if out.returncode == 0 else ""
    head = re.search(r'(<link rel="stylesheet" href="\.\./assets/css/navbar\.css">.*?)</head>', src, re.S)
    body = re.search(r'<body[^>]*>(.*?)<main>', src, re.S)
    if not head or not body or 'data-fa-rail="pending"' not in body.group(1):
        print(f"preview-index: no rail found in gh-pages {RAIL_SOURCE}; board has no left rail",
              file=sys.stderr)
        return "", ""
    here = "/" + RAIL_SOURCE.rsplit("/", 1)[0] + "/"
    return head.group(1), body.group(1).replace(f'"here":"{here}"', '"here":"/branches/"')


def train_html(train: dict | None) -> str:
    """The merge train section: merge order, what each PR waits on, blockers."""
    if not train or not train.get("entries"):
        return ""
    e = html.escape
    pos = {t["key"]: t["position"] for t in train["entries"]}
    out = []
    for t in train["entries"]:
        deps = []
        for d in t["dependsOn"]:
            url = "https://github.com/" + d.replace("#", "/pull/")
            tag = f"#{pos[d]} " if d in pos else ""
            deps.append(f'<a href="{e(url)}">{e(tag)}{e(d.split("/")[-1])}</a>')
        blk = "".join(f'<span class="b fail">{e(BLOCKER_TEXT.get(b["kind"], b["kind"]))}'
                      f'{": " + e(b["note"]) if b.get("note") else ""}</span>' for b in t["blockers"])
        if not blk and not t["dependsOn"]:
            blk = '<span class="b ok">clear</span>'
        state = f' <span class="sub">({e(t["state"])})</span>' if t["state"] and t["state"] != "open" else ""
        out.append(f'<tr id="train-{t["position"]}"><td>{t["position"]}</td>'
                   f'<td><a href="{e(t["url"])}">{e(t["repo"].split("/")[-1])}#{t["pr"]}</a> '
                   f'{e(t["title"])}{state}'
                   f'{"<br><span class=sub>" + e(t["note"]) + "</span>" if t["note"] else ""}</td>'
                   + (f'<td><span class="sub">waits on</span> {", ".join(deps)}</td>' if deps else "<td></td>")
                   + f'<td>{blk}</td></tr>')
    note = f'<p class="sub">{e(train["note"])}</p>' if train.get("note") else ""
    return (f'<details id="train" open><summary>Merge train · {len(train["entries"])} PRs · '
            f'updated {e(train["updatedAt"][:16].replace("T", " "))} UTC</summary>{note}'
            '<table class="train"><thead><tr><th>#</th><th>Pull request</th><th>Waits on</th>'
            f'<th>Blockers</th></tr></thead><tbody>{"".join(out)}</tbody></table></details>')


# The shared boards-and-visualizers stylesheet, inlined into the board.
UI_CSS_PATH = pathlib.Path(__file__).resolve().parent.parent / "simulators" / "lib" / "qou-ui.css"


def ui_css():
    try:
        return UI_CSS_PATH.read_text(encoding="utf-8")
    except OSError:
        return ""


def dashboard_html(repo: str, rows: list[dict], live: list[dict], generated: str, by: str,
                   claim: dict | None = None, train: dict | None = None,
                   chrome: tuple[str, str] = ("", "")) -> str:
    e = html.escape
    gh_url = f"https://github.com/{repo}"
    previews = {n["slug"]: n for n in live}
    counts = {k: sum(r["stage"] == k for r in rows) for k, _ in STAGES}
    badge_txt = {"ok": "✓", "fail": "✗", "run": "running", "skip": "not run", "": "–"}

    def badges(r):
        c = r.get("checks")
        if c is None:
            return '<span class="sub">–</span>'
        return "".join(f'<span class="b {c.get(k) or "none"}">{lbl} {badge_txt[c.get(k, "")]}</span>'
                       for k, lbl in (("preflight", "Preflight"), ("qa", "QA"), ("build", "Build")))

    def preview_cell(r):
        slug = r.get("preview")
        if not slug:
            return '<span class="miss">no preview</span>'
        n = previews[slug]
        extra = f' · {n["newPages"]} new pages' if n.get("newPages") else ""
        stale = ' <span class="miss">behind PR head</span>' if n["commit"] and n["commit"] != r["head"] else ""
        return f'<a class="pv" href="{e(slug)}/">Open preview</a>{extra}{stale}'

    def thread_cell(r):
        t = r.get("thread") or {}
        if not t:
            return '<span class="miss">no thread</span>'
        return f'<a href="{e(t["url"])}">{e(t["kind"])}</a>'

    body = []
    for key, label in STAGES:
        group = [r for r in rows if r["stage"] == key]
        body.append(f'<tbody data-stage="{key}"><tr class="gh"><td colspan="5"><span class="dot {key}"></span>'
                    f'{e(label)} <span class="n">{len(group)}</span></td></tr>')
        for r in group:
            flags = " ".join(f for f, on in (("preview", "preview" in r), ("fail", (r.get("checks") or {}).get("anyFail")),
                                              ("nothread", not r.get("thread"))) if on)
            body.append(f'<tr data-flags="{flags}" data-updated="{e(r["updatedAt"])}">'
                        f'<td><a href="{gh_url}/pull/{r["number"]}">#{r["number"]}</a> {e(r["title"])}</td>'
                        f'<td>{thread_cell(r)}</td><td>{badges(r)}</td><td>{preview_cell(r)}</td>'
                        f'<td class="sub">{e(r["updatedAt"][:16].replace("T", " "))}</td></tr>')
        body.append("</tbody>")
    tiles = "".join(f'<div class="tile {k}"><b>{counts[k]}</b>{e(l)}</div>' for k, l in STAGES)
    tiles += f'<div class="tile"><b>{len(live)}</b>Previews live</div>'
    by_txt = f" by {e(by)}" if by else ""
    if claim:
        mm = (f'<p class="mm" id="mm">Active merge manager: <a href="{e(claim["session"])}">'
              f'{e(claim.get("name") or "session")}</a>, active since '
              f'{e(claim["activeSince"][:16].replace("T", " "))} UTC, last refresh '
              f'{e(claim["lastRefresh"][:16].replace("T", " "))} UTC.</p>')
    else:
        mm = '<p class="mm" id="mm">No merge manager has claimed this board yet.</p>'
    mm += train_html(train)
    UI_CSS = ui_css()
    return f"""<!DOCTYPE html>
<html lang="en" class="qu"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Pull requests and previews</title>
<link rel="alternate" type="application/ld+json" href="index.jsonld">
<link rel="alternate" type="application/json" href="prs.json">
<script>(function(){{var d=document.documentElement,s=null;try{{s=localStorage.getItem("fa-color-scheme")}}catch(e){{}}if(s!=="light"&&s!=="dark")s=window.matchMedia&&matchMedia("(prefers-color-scheme: dark)").matches?"dark":"light";d.setAttribute("data-fa-scheme",s);addEventListener("storage",function(e){{if(e.key==="fa-color-scheme"&&(e.newValue==="light"||e.newValue==="dark"))d.setAttribute("data-fa-scheme",e.newValue)}})}})();</script>
<style>{UI_CSS}
/* Board layout on the shared tokens (simulators/lib/qou-ui.css, inlined above
   so the board does not depend on a site rebuild). Dark follows the site
   switch: data-fa-scheme on <html>, set by the head script. */
body{{font:15px/1.45 var(--qu-font)}}
main.fa-board{{max-width:76rem;margin:1rem auto;padding:0 1rem}}
h1{{font-size:1.4rem;margin:.2rem 0}} .sub{{color:var(--qu-mute);font-size:.85rem}}
.tiles{{display:flex;flex-wrap:wrap;gap:.6rem;margin:1rem 0}}
.tile{{flex:1 1 9rem;background:var(--qu-surf);border-radius:var(--qu-radius);padding:.7rem .9rem;box-shadow:var(--qu-shadow);border-top:3px solid var(--qu-line)}}
.tile b{{font-size:1.6rem;display:block}} .tile.owner{{border-top-color:var(--qu-owner)}} .tile.merge{{border-top-color:var(--qu-merge)}} .tile.ready{{border-top-color:var(--qu-ready)}}
.mm{{background:var(--qu-surf);border-radius:var(--qu-radius);border-left:4px solid var(--qu-merge);padding:.5rem .8rem;margin:.6rem 0}}
#train summary,#filters summary{{cursor:pointer;min-height:44px;padding:.6rem 0;box-sizing:border-box;font-weight:600}}
.controls{{display:flex;flex-wrap:wrap;gap:.5rem;align-items:end;margin:.5rem 0}} .controls label{{display:flex;flex-direction:column;gap:.2rem;font-size:.8rem;color:var(--qu-mute)}}
.controls select,.controls input{{min-height:44px;max-width:14rem}}
.chips button{{margin:.2rem .3rem .2rem 0;min-height:44px}}
table{{width:100%;font-size:.9rem}} th{{padding:.45rem .4rem}}
td{{padding:.45rem .4rem;vertical-align:top;overflow-wrap:anywhere}}
.gh td{{background:var(--qu-surf2);font-weight:600;padding-top:.7rem}} .n{{color:var(--qu-mute);font-weight:400}}
.dot{{display:inline-block;width:.65rem;height:.65rem;border-radius:50%;margin-right:.4rem;background:var(--qu-mute)}}
.dot.owner{{background:var(--qu-owner)}} .dot.merge{{background:var(--qu-merge)}} .dot.ready{{background:var(--qu-ready)}}
.b{{display:inline-block;border-radius:var(--qu-pill);padding:0 .5rem;margin:1px 3px 1px 0;font-size:.78rem;color:var(--qu-mute);background:var(--qu-surf2);white-space:nowrap}}
.b.ok{{color:var(--qu-ok);background:var(--qu-ok-bg)}} .b.fail{{color:var(--qu-bad);background:var(--qu-bad-bg)}} .b.run{{color:var(--qu-warn);background:var(--qu-warn-bg)}}
.miss{{color:var(--qu-bad);font-size:.8rem}} .pv{{font-weight:600}} #live{{font-weight:600}}
@media (max-width:760px){{thead{{display:none}} tr,td{{display:block}} td{{border:0;padding:.15rem .4rem}} tr{{border-bottom:1px solid var(--qu-line);padding:.4rem 0}} .train td:first-child{{display:inline-block;font-weight:600}} .train td:nth-child(2){{display:inline}} .train td:empty{{display:none}}}}
</style>
{chrome[0]}</head><body>{chrome[1]}<main class="fa-board">
<p><a href="../">← Main site</a> · <a href="../en/review/">Review page</a> · <a href="prs.json">data</a></p>
<h1>Pull requests and previews</h1>
<p class="sub"><span id="live">{len(rows)} open</span> · snapshot {e(generated[:16].replace("T", " "))} UTC{by_txt}.
Stage, labels and titles refresh from GitHub when the page opens; check badges are from the snapshot.
A preview is built when its pull request has the <code>preview</code> label.</p>
{mm}
<div class="tiles">{tiles}</div>
<details id="filters" open><summary>Filters and sort <span id="nactive"></span></summary><div id="controls" class="controls"></div></details>
<p class="sub" id="shown"></p>
<table id="prs"><thead><tr><th style="width:42%">Pull request</th><th>Thread</th><th>Checks</th><th>Preview</th><th>Updated (UTC)</th></tr></thead>
{"".join(body)}
</table>
<script src="dashboard.js" defer></script>
</main></body></html>
"""


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--repo", required=True)
    ap.add_argument("--out", required=True, type=pathlib.Path)
    ap.add_argument("--retired", required=True, type=pathlib.Path)
    ap.add_argument("--no-checks", action="store_true",
                    help="skip the per-PR check-runs calls (one gh api call per ready PR)")
    ap.add_argument("--by", default="",
                    help="who generated the page, shown on it (e.g. the active merge manager's thread)")
    ap.add_argument("--manager-session", default="",
                    help="link to the active merge manager's session or thread; claims the board")
    ap.add_argument("--manager-name", default="",
                    help="name shown for the claim (defaults to --by)")
    ap.add_argument("--active-since", default="",
                    help="ISO time the merge manager became active (default: kept, or now on takeover)")
    ap.add_argument("--train", type=pathlib.Path,
                    help="merge train file (schemas/merge-train, qou-merge-train/v1); "
                         "without it the train already on the board is kept")
    a = ap.parse_args()

    try:
        listing = gh(f"repos/{a.repo}/contents/branches?ref=gh-pages")
    except RuntimeError as e:
        print(f"preview-index: cannot list branches/ on gh-pages: {e}", file=sys.stderr)
        return 1
    slugs = sorted(e["name"] for e in listing if e.get("type") == "dir" and SLUG_OK.match(e["name"]))

    all_open = pulls(a.repo, "open", 5)
    open_by_slug = {slug_of(p["head"]["ref"]): p for p in all_open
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
        if pr is None and closed is not None and newer_than_close(rec, closed):
            # The branch was reused after its PR closed: an agent kept working
            # on it and published a fresh preview with no PR open yet. That
            # preview is not the closed PR's, so it stays (claude/project-
            # thread-recoqi was retired minutes after each publish because
            # #20891 had merged hours before; the owner then saw "build
            # details unavailable" from the service worker's cached page).
            closed = None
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
        try:
            st = gh(f"repos/{a.repo}/contents/branches/{slug}/staging.json?ref=gh-pages", raw=True)
            if isinstance(st.get("newPages"), list):
                node["newPages"] = len(st["newPages"])
        except (RuntimeError, json.JSONDecodeError):
            pass
        if pr:
            node["pr"] = pr["number"]
            node["title"] = pr.get("title", "")
        live.append(node)
    live.sort(key=lambda n: (n["builtAt"], n["slug"]), reverse=True)

    b = a.out / "branches"
    b.mkdir(parents=True, exist_ok=True)
    old = previous_board(a.repo)
    rows = dashboard_rows(a.repo, all_open, live, with_checks=not a.no_checks, old=old)
    generated = dt.datetime.now(dt.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
    claim = manager_claim(old, a.manager_name or a.by, a.manager_session, a.active_since, generated)
    train = (load_train(a.train, a.repo, {p["number"]: p for p in all_open}, generated)
             if a.train else old.get("mergeTrain"))

    # The claim goes on the graph document itself (not inside @graph, whose
    # nodes are preview builds the review page reads): the board was
    # generated by the active merge manager's refresh, an activity carried
    # out by that agent since activeSince.
    doc = {
        "@context": {"prov": "http://www.w3.org/ns/prov#",
                     "PreviewGraph": "https://litlfred.github.io/cat-harness/v0/ns/PreviewGraph",
                     "MergeManager": "https://litlfred.github.io/cat-harness/v0/ns/MergeManager",
                     "ns": "https://litlfred.github.io/cat-harness/v0/ns/",
                     "MergeTrain": "ns:MergeTrain", "PullRequest": "ns:PullRequest",
                     "entries": {"@id": "ns:trainEntries", "@container": "@list"},
                     "position": "ns:trainPosition", "state": "ns:prState", "note": "ns:note",
                     "kind": "ns:blockerKind",
                     "dependsOn": {"@id": "ns:dependsOn", "@type": "@id"},
                     "blockedBy": "ns:blockedBy"},
        "@id": "./index.jsonld",
        "prov:generatedAtTime": generated,  # equals the claim's lastRefresh on a manager run
    }
    if claim:
        # PROV-O: startedAtTime belongs to an activity, not an agent, so the
        # tenure is the activity and the session is the agent carrying it out.
        doc["prov:wasGeneratedBy"] = {
            "@type": ["prov:Activity", "MergeManager"],
            "prov:label": "active merge manager",
            "prov:startedAtTime": claim["activeSince"],
            "prov:wasAssociatedWith": {
                "@id": claim["session"],
                "@type": "prov:SoftwareAgent",
                "prov:label": claim.get("name") or "merge manager",
            },
        }
    if train and train.get("entries"):
        # The train as an ordered list of pull requests. dependsOn and
        # blockedBy are the order constraints; position is the merge order.
        doc["MergeTrain"] = {
            "@type": "MergeTrain",
            "prov:generatedAtTime": train["updatedAt"],
            "note": train.get("note", ""),
            "entries": {"@list": [{
                "@id": t["url"],
                "@type": "PullRequest",
                "position": t["position"],
                "prov:label": t["title"] or t["key"],
                "state": t["state"],
                "dependsOn": [{"@id": "https://github.com/" + d.replace("#", "/pull/")} for d in t["dependsOn"]],
                "blockedBy": [{"kind": b["kind"], "note": b.get("note", "")} for b in t["blockers"]],
            } for t in train["entries"]]},
        }
    doc["@graph"] = live
    (b / "index.jsonld").write_text(json.dumps(doc, indent=2) + "\n", encoding="utf-8")
    (b / "prs.json").write_text(json.dumps({
        "$schema": "qou-pr-dashboard/v1",
        "repo": a.repo,
        "generatedAt": generated,
        "generatedBy": a.by,
        "checksIncluded": not a.no_checks,
        "mergeManager": claim,
        "mergeTrain": train,
        "previews": {n["slug"]: {"commit": n["commit"], "builtAt": n["builtAt"],
                                 "newPages": n.get("newPages")} for n in live},
        "prs": rows,
    }, indent=1) + "\n", encoding="utf-8")
    js = pathlib.Path(__file__).with_name("preview-dashboard.js")
    (b / "dashboard.js").write_text(js.read_text(encoding="utf-8"), encoding="utf-8")
    (b / "index.html").write_text(dashboard_html(a.repo, rows, live, generated, a.by, claim, train, rail_chrome(a.repo)), encoding="utf-8")

    a.retired.write_text("".join(s + "\n" for s in retired), encoding="utf-8")
    print(f"preview-index: {len(live)} live, {len(retired)} retired: {' '.join(retired) or 'none'}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
