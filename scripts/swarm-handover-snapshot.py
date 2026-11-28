#!/usr/bin/env python3
"""Fast (< 2 s), strictly read-only Bidirectional Relay Handover Snapshot CLI.

Implements the incoming diagnostic half of `skills/local/epic-continuity-and-stall-handover.md`
(Bean `qou-rlay`) so any cold-start takeover agent or returning agent waking on a
later turn can inspect repository, epic, PR, and worktree state in < 2 seconds
with ZERO mutations:

1. `origin/main` tip SHA + timestamp, plus commits landed since `--since-sha`
   (highlighting newly added `.claude/skills/` or `skills/local/` files).
2. `origin/cat/cat-harness/beans` tip SHA + `--epic` (default `qou-s028`) status,
   recent `checkpoint:` / `handover:` / `triage:` / `reentry:` notes, and
   `in-progress` / `todo` child beans.
3. Open & draft PR classification into four disjoint buckets (`ready-to-merge`,
   `active-external-draft`, `stalled-or-unverified`, `owner-fenced`), cross-checking
   recent `ready: <40-hex-sha>` PR comments against `head.sha` in one parallel
   REST pass.
4. Non-destructive status table of all worktrees under `--worktree-root`
   (default `/Users/litlfred/space_cats/qou-wt`) plus `/tmp/lean-ovl-*` overlays:
   branch, 40-hex HEAD SHA, dirty file count, unpushed/behind commit counts, and
   `.lake` / `Cargo` donor-cache guards.
"""

from __future__ import annotations

import argparse
from concurrent.futures import ThreadPoolExecutor
from datetime import datetime, timezone
import io
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import tarfile
import time
from typing import Any

READY_RE = re.compile(r"\bready:\s*([0-9a-f]{40})\b", re.IGNORECASE)
FENCE_WORDS = ("fenced", "do-not-merge", "do not merge", "hold", "blocked-on-owner", "owner-call")


def _run_ro(cmd: list[str], cwd: Path | None = None, timeout: float = 1.4) -> tuple[int, str, str]:
    try:
        proc = subprocess.run(
            cmd,
            cwd=str(cwd) if cwd else None,
            capture_output=True,
            text=True,
            timeout=timeout,
            check=False,
        )
        return proc.returncode, proc.stdout, proc.stderr
    except Exception as exc:  # noqa: BLE001
        return 1, "", str(exc)


def _find_repo_root(explicit: str | None) -> Path:
    if explicit:
        return Path(explicit).resolve()
    rc, out, _ = _run_ro(["git", "rev-parse", "--show-toplevel"])
    if rc == 0 and out.strip():
        return Path(out.strip()).resolve()
    return Path(__file__).resolve().parents[1]


def _inspect_main_delta(repo: Path, since_sha: str | None, max_commits: int) -> dict[str, Any]:
    rc, tip_out, _ = _run_ro(
        ["git", "log", "-n", "1", "--format=%H|%cI|%s", "origin/main"],
        cwd=repo,
    )
    if rc != 0 or not tip_out.strip():
        return {"error": "origin/main not found locally"}
    tip_sha, tip_date, tip_subj = tip_out.strip().split("|", 2)

    rev_spec = f"{since_sha}..origin/main" if since_sha else f"origin/main~{max_commits}..origin/main"
    rc_cnt, cnt_out, _ = _run_ro(["git", "rev-list", "--count", rev_spec], cwd=repo)
    commit_count = int(cnt_out.strip()) if rc_cnt == 0 and cnt_out.strip().isdigit() else 0

    rc_log, log_out, _ = _run_ro(
        ["git", "log", "-n", str(max_commits), "--format=%h %s", rev_spec],
        cwd=repo,
    )
    recent_commits = [ln for ln in log_out.splitlines() if ln.strip()] if rc_log == 0 else []

    new_skills: list[str] = []
    if since_sha:
        rc_sk, sk_out, _ = _run_ro(
            [
                "git",
                "diff",
                "--name-only",
                "--diff-filter=AM",
                f"{since_sha}..origin/main",
                "--",
                "skills/local/",
                ".claude/skills/",
            ],
            cwd=repo,
        )
        if rc_sk == 0:
            new_skills = [ln.strip() for ln in sk_out.splitlines() if ln.strip()]

    return {
        "origin_main_sha": tip_sha,
        "origin_main_short": tip_sha[:12],
        "origin_main_committed_at": tip_date,
        "origin_main_subject": tip_subj,
        "since_sha": since_sha,
        "commits_in_range": commit_count,
        "recent_commits": recent_commits,
        "touched_skills_since_sha": new_skills,
    }


def _parse_frontmatter(md_text: str) -> tuple[dict[str, Any], str]:
    if not md_text.startswith("---\n"):
        return {}, md_text
    end = md_text.find("\n---\n", 4)
    if end == -1:
        return {}, md_text
    fm_raw = md_text[4:end]
    body = md_text[end + 5 :]
    meta: dict[str, Any] = {}
    current_list_key: str | None = None
    for line in fm_raw.splitlines():
        if line.startswith("# "):
            meta["id"] = line[2:].strip()
            current_list_key = None
        elif re.match(r"^\s+-\s+", line) and current_list_key:
            val = re.sub(r"^\s+-\s+", "", line).strip().strip("'\"")
            meta.setdefault(current_list_key, []).append(val)
        elif ":" in line and not line.startswith(" "):
            k, v = line.split(":", 1)
            k = k.strip()
            v = v.strip().strip("'\"")
            if v == "":
                meta[k] = []
                current_list_key = k
            else:
                meta[k] = v
                current_list_key = None
    return meta, body


def _inspect_beans(repo: Path, epic_id: str) -> dict[str, Any]:
    rc, tip_out, _ = _run_ro(
        ["git", "log", "-n", "1", "--format=%H|%cI|%s", "origin/cat/cat-harness/beans"],
        cwd=repo,
    )
    if rc != 0 or not tip_out.strip():
        return {"error": "origin/cat/cat-harness/beans not found locally"}
    beans_sha, beans_date, beans_subj = tip_out.strip().split("|", 2)

    epic_meta: dict[str, Any] = {}
    in_progress_children: list[dict[str, str]] = []
    todo_children: list[dict[str, str]] = []
    completed_children_count = 0
    relay_notes: list[dict[str, str]] = []

    try:
        proc = subprocess.Popen(
            ["git", "--no-optional-locks", "archive", "--format=tar", "origin/cat/cat-harness/beans", "beans"],
            cwd=str(repo),
            stdout=subprocess.PIPE,
            stderr=subprocess.DEVNULL,
        )
        assert proc.stdout is not None
        raw_tar = proc.stdout.read()
        proc.wait(timeout=1.4)

        if raw_tar:
            with tarfile.open(fileobj=io.BytesIO(raw_tar), mode="r:*") as tf:
                epic_blocked_by: set[str] = set()
                parsed_defs: list[tuple[str, dict[str, Any]]] = []
                for member in tf.getmembers():
                    if not member.isfile() or not member.name.endswith(".md"):
                        continue
                    fobj = tf.extractfile(member)
                    if fobj is None:
                        continue
                    txt = fobj.read().decode("utf-8", errors="replace")
                    meta, _ = _parse_frontmatter(txt)
                    if member.name.startswith("beans/defs/"):
                        bid = meta.get("id") or Path(member.name).name.split("--", 1)[0]
                        meta["id"] = bid
                        parsed_defs.append((member.name, meta))
                        if bid == epic_id:
                            epic_meta = {
                                "id": bid,
                                "path": member.name,
                                "title": str(meta.get("title", "")),
                                "status": str(meta.get("status", "")),
                                "updated_at": str(meta.get("updated_at", "")),
                            }
                            bb = meta.get("blocked_by", [])
                            if isinstance(bb, list):
                                epic_blocked_by.update(bb)
                    elif member.name.startswith("beans/notes/"):
                        title = str(meta.get("title", ""))
                        if any(
                            title.lower().startswith(pfx)
                            for pfx in ("checkpoint:", "handover:", "triage:", "reentry:")
                        ) or epic_id in txt:
                            relay_notes.append(
                                {
                                    "path": member.name,
                                    "title": title or Path(member.name).stem,
                                    "updated_at": str(meta.get("updated_at", meta.get("created_at", ""))),
                                }
                            )

                for path, meta in parsed_defs:
                    bid = meta["id"]
                    if bid == epic_id:
                        continue
                    if meta.get("parent") == epic_id or bid in epic_blocked_by:
                        st = str(meta.get("status", ""))
                        entry = {
                            "id": bid,
                            "status": st,
                            "title": str(meta.get("title", ""))[:90],
                            "updated_at": str(meta.get("updated_at", "")),
                            "path": path,
                        }
                        if st == "in-progress":
                            in_progress_children.append(entry)
                        elif st == "todo":
                            todo_children.append(entry)
                        elif st == "completed":
                            completed_children_count += 1
    except Exception as exc:  # noqa: BLE001
        return {
            "beans_sha": beans_sha,
            "beans_short": beans_sha[:12],
            "beans_committed_at": beans_date,
            "error": str(exc),
        }

    in_progress_children.sort(key=lambda x: x.get("updated_at", ""), reverse=True)
    todo_children.sort(key=lambda x: x.get("updated_at", ""), reverse=True)
    relay_notes.sort(key=lambda x: x.get("updated_at", ""), reverse=True)

    return {
        "beans_sha": beans_sha,
        "beans_short": beans_sha[:12],
        "beans_committed_at": beans_date,
        "beans_subject": beans_subj,
        "epic": epic_meta or {"id": epic_id, "status": "not-found"},
        "child_counts": {
            "in_progress": len(in_progress_children),
            "todo": len(todo_children),
            "completed": completed_children_count,
        },
        "in_progress_children": in_progress_children[:25],
        "todo_children_head": todo_children[:15],
        "recent_relay_notes": relay_notes[:10],
    }


def _inspect_worktrees_and_overlays(repo: Path, wt_root: Path) -> dict[str, Any]:
    # 1. Single 30 ms git call gives exact HEAD SHA + branch for every worktree:
    rc_wt, out_wt, _ = _run_ro(["git", "--no-optional-locks", "worktree", "list", "--porcelain"], cwd=repo)
    wt_meta_by_path: dict[Path, dict[str, str]] = {}
    cur: dict[str, str] = {}
    if rc_wt == 0:
        for ln in out_wt.splitlines() + [""]:
            if not ln.strip():
                if "worktree" in cur:
                    wt_meta_by_path[Path(cur["worktree"]).resolve()] = cur
                cur = {}
            elif ln.startswith("worktree "):
                cur["worktree"] = ln.split(" ", 1)[1].strip()
            elif ln.startswith("HEAD "):
                cur["head_sha"] = ln.split(" ", 1)[1].strip()
            elif ln.startswith("branch "):
                bref = ln.split(" ", 1)[1].strip()
                cur["branch"] = bref.removeprefix("refs/heads/")
            elif ln == "detached":
                cur["branch"] = "(detached)"

    # 2. Single 15 ms git call gives upstream + ahead/behind for all local branches:
    rc_ref, out_ref, _ = _run_ro(
        [
            "git",
            "--no-optional-locks",
            "for-each-ref",
            "--format=%(refname:short)|%(upstream:short)|%(upstream:track)",
            "refs/heads",
        ],
        cwd=repo,
    )
    ref_ab: dict[str, tuple[str, int, int]] = {}
    if rc_ref == 0:
        for ln in out_ref.splitlines():
            parts = ln.split("|", 2)
            if len(parts) != 3:
                continue
            bname, up, track = parts
            m_a = re.search(r"ahead (\d+)", track)
            m_b = re.search(r"behind (\d+)", track)
            ref_ab[bname] = (up, int(m_a.group(1)) if m_a else 0, int(m_b.group(1)) if m_b else 0)

    wt_dirs: list[Path] = []
    if wt_root.is_dir():
        wt_dirs = sorted(p for p in wt_root.iterdir() if p.is_dir() and not p.name.startswith("."))

    def _check_one(wt: Path) -> dict[str, Any]:
        resolved = wt.resolve()
        meta = wt_meta_by_path.get(resolved, {})
        head_sha = meta.get("head_sha", "")
        branch = meta.get("branch", "(unknown)")
        upstream, ahead, behind = ref_ab.get(branch, ("", 0, 0))

        # Fast tracked-dirty check (`-uno --no-optional-locks`), bounded to 0.75 s across all
        # worktrees concurrently so active sibling I/O never pushes wall time past ~1.2 s:
        rc_s, out_s, _ = _run_ro(
            ["git", "--no-optional-locks", "status", "--porcelain=v1", "-uno", "--ignore-submodules=all"],
            cwd=wt,
            timeout=0.75,
        )
        if rc_s == 0:
            lines_s = [ln for ln in out_s.splitlines() if ln.strip()]
            dirty_tracked: int | str = len(lines_s)
            unmerged = sum(1 for ln in lines_s if ln[:2] in {"UU", "AA", "DD", "AU", "UA", "DU", "UD"})
        else:
            dirty_tracked = "io-busy"
            unmerged = 0

        lake_lib = wt / "folio/quantum-observable-universe/lean/.lake/build/lib/lean"
        has_lake_donor = lake_lib.is_dir()
        has_cargo_target = (wt / "crates/target").is_dir()
        rebase_in_progress = False
        git_ptr = wt / ".git"
        if git_ptr.is_dir():
            rebase_in_progress = (git_ptr / "rebase-merge").exists() or (git_ptr / "rebase-apply").exists()
        elif git_ptr.is_file():
            try:
                gd_line = git_ptr.read_text(encoding="utf-8", errors="ignore").strip()
                if gd_line.startswith("gitdir:"):
                    gd = Path(gd_line.split(":", 1)[1].strip())
                    if not gd.is_absolute():
                        gd = (wt / gd).resolve()
                    rebase_in_progress = (gd / "rebase-merge").exists() or (gd / "rebase-apply").exists()
            except Exception:  # noqa: BLE001
                pass

        guards: list[str] = []
        if has_lake_donor:
            guards.append("PROTECTED:.lake-donor")
        if has_cargo_target:
            guards.append("Cargo-cache")
        if rebase_in_progress:
            guards.append("MID-REBASE")
        if unmerged > 0:
            guards.append(f"CONFLICTS:{unmerged}")

        return {
            "name": wt.name,
            "path": str(wt),
            "branch": branch,
            "head_sha": head_sha,
            "head_short": head_sha[:12] if head_sha else "?",
            "upstream": upstream,
            "ahead": ahead,
            "behind": behind,
            "dirty_tracked": dirty_tracked,
            "rebase_in_progress": rebase_in_progress,
            "has_lake_donor": has_lake_donor,
            "has_cargo_target": has_cargo_target,
            "guards": guards,
        }

    with ThreadPoolExecutor(max_workers=max(1, len(wt_dirs))) as ex:
        worktrees = list(ex.map(_check_one, wt_dirs))

    overlays: list[dict[str, Any]] = []
    tmp_dir = Path("/tmp")
    if tmp_dir.is_dir():
        for ovl in sorted(tmp_dir.glob("lean-ovl*")):
            if ovl.is_dir():
                try:
                    top_entries = sorted(p.name for p in ovl.iterdir())[:6]
                except Exception:  # noqa: BLE001
                    top_entries = []
                overlays.append({"path": str(ovl), "top_namespaces": top_entries})

    return {"worktree_root": str(wt_root), "worktrees": worktrees, "tmp_lean_overlays": overlays}


def _inspect_open_prs(gh_repo: str, skip_gh: bool) -> dict[str, Any]:
    if skip_gh:
        return {"skipped": True, "reason": "--no-gh set"}

    with ThreadPoolExecutor(max_workers=2) as ex:
        fut_prs = ex.submit(
            _run_ro,
            ["gh", "api", f"repos/{gh_repo}/pulls?state=open&per_page=100"],
            None,
            1.4,
        )
        fut_comments = ex.submit(
            _run_ro,
            ["gh", "api", f"repos/{gh_repo}/issues/comments?per_page=100&sort=updated&direction=desc"],
            None,
            1.4,
        )
        rc_p, out_p, err_p = fut_prs.result()
        rc_c, out_c, _ = fut_comments.result()

    if rc_p != 0:
        return {"skipped": True, "reason": f"gh api unavailable or timed out: {err_p.strip()[:120]}"}

    try:
        prs = json.loads(out_p)
    except Exception as exc:  # noqa: BLE001
        return {"skipped": True, "reason": f"invalid JSON from gh api: {exc}"}

    ready_shas_by_pr: dict[int, set[str]] = {}
    if rc_c == 0 and out_c.strip():
        try:
            comments = json.loads(out_c)
            for c in comments:
                issue_url = str(c.get("issue_url", ""))
                m_num = re.search(r"/issues/(\d+)$", issue_url)
                if not m_num:
                    continue
                pr_num = int(m_num.group(1))
                for m_sha in READY_RE.finditer(str(c.get("body", ""))):
                    ready_shas_by_pr.setdefault(pr_num, set()).add(m_sha.group(1).lower())
        except Exception:  # noqa: BLE001
            pass

    buckets: dict[str, list[dict[str, Any]]] = {
        "ready_to_merge": [],
        "active_external_draft": [],
        "stalled_or_unverified": [],
        "owner_fenced": [],
    }

    now = datetime.now(timezone.utc)
    for pr in prs:
        num = int(pr["number"])
        title = str(pr.get("title", ""))
        head_ref = str(pr.get("head", {}).get("ref", ""))
        head_sha = str(pr.get("head", {}).get("sha", "")).lower()
        is_draft = bool(pr.get("draft", False))
        labels = [str(lb.get("name", "")).lower() for lb in pr.get("labels", [])]
        updated_str = str(pr.get("updated_at", ""))
        age_min: float | None = None
        if updated_str:
            try:
                dt = datetime.fromisoformat(updated_str.replace("Z", "+00:00"))
                age_min = round((now - dt).total_seconds() / 60.0, 1)
            except Exception:  # noqa: BLE001
                pass

        is_fenced = any(any(fw in lb for fw in FENCE_WORDS) for lb in labels) or any(
            fw in title.lower() for fw in FENCE_WORDS
        )
        has_matching_ready = head_sha in ready_shas_by_pr.get(num, set()) or "ready" in labels

        item = {
            "number": num,
            "title": title[:88],
            "branch": head_ref,
            "head_short": head_sha[:12],
            "head_sha": head_sha,
            "draft": is_draft,
            "ready_sha_verified": has_matching_ready,
            "updated_minutes_ago": age_min,
            "labels": labels,
        }

        if is_fenced:
            buckets["owner_fenced"].append(item)
        elif not is_draft and has_matching_ready:
            buckets["ready_to_merge"].append(item)
        elif is_draft and (age_min is None or age_min <= 120.0):
            buckets["active_external_draft"].append(item)
        else:
            buckets["stalled_or_unverified"].append(item)

    return {
        "skipped": False,
        "total_open": len(prs),
        "counts": {k: len(v) for k, v in buckets.items()},
        "buckets": buckets,
    }


def _render_markdown(payload: dict[str, Any]) -> str:
    lines: list[str] = []
    lines.append(
        f"# Swarm Handover & Re-Entry Snapshot (`{payload['generated_at']}`, `{payload['elapsed_ms']} ms`, read-only)"
    )
    lines.append("")

    m = payload["main"]
    if "error" in m:
        lines.append(f"## 1. `origin/main` — ERROR: {m['error']}")
    else:
        lines.append(
            f"## 1. `origin/main` Tip: `{m['origin_main_sha']}` ({m['origin_main_committed_at']})"
        )
        lines.append(f"- **Latest subject:** {m['origin_main_subject']}")
        rng_lbl = f"since `{m['since_sha']}`" if m.get("since_sha") else "recent window"
        lines.append(f"- **Commits ({rng_lbl}):** `{m['commits_in_range']}`")
        for c in m.get("recent_commits", [])[:8]:
            lines.append(f"  - `{c}`")
        if m.get("touched_skills_since_sha"):
            lines.append(
                "- **Skills added/updated since last SHA:** "
                + ", ".join(f"`{s}`" for s in m["touched_skills_since_sha"])
            )
    lines.append("")

    b = payload["beans"]
    if "error" in b and "epic" not in b:
        lines.append(f"## 2. `origin/cat/cat-harness/beans` — ERROR: {b['error']}")
    else:
        ep = b.get("epic", {})
        cc = b.get("child_counts", {})
        lines.append(
            f"## 2. `origin/cat/cat-harness/beans` Tip: `{b.get('beans_short', '?')}` · Epic `{ep.get('id')}` (`{ep.get('status')}`)"
        )
        lines.append(
            f"- **Child beans of `{ep.get('id')}`:** `in-progress={cc.get('in_progress', 0)}`, "
            f"`todo={cc.get('todo', 0)}`, `completed={cc.get('completed', 0)}`"
        )
        for ch in b.get("in_progress_children", [])[:10]:
            lines.append(f"  - `[in-progress]` `{ch['id']}` — {ch['title']} (`{ch['updated_at']}`)")
        for rn in b.get("recent_relay_notes", [])[:5]:
            lines.append(f"  - `[note]` `{rn['title']}` (`{rn['path']}`, `{rn['updated_at']}`)")
    lines.append("")

    p = payload["pull_requests"]
    if p.get("skipped"):
        lines.append(f"## 3. Open / Draft PR Classification — skipped ({p.get('reason')})")
    else:
        cts = p["counts"]
        lines.append(
            f"## 3. Open / Draft PR Classification (`{p['total_open']}` open: "
            f"`ready={cts['ready_to_merge']}`, `external-draft={cts['active_external_draft']}`, "
            f"`stalled/unverified={cts['stalled_or_unverified']}`, `fenced={cts['owner_fenced']}`)"
        )
        for bucket_key, label in [
            ("ready_to_merge", "Ready-to-Merge (`ready: <sha>` verified)"),
            ("active_external_draft", "Active External Sibling Drafts (hands off)"),
            ("stalled_or_unverified", "Stalled Drafts / Open PRs Needing `ready:` Check or Salvage"),
            ("owner_fenced", "Owner-Fenced / Held PRs"),
        ]:
            items = p["buckets"][bucket_key]
            if not items:
                continue
            lines.append(f"### {label}")
            for it in items[:15]:
                age = f"{it['updated_minutes_ago']}m ago" if it["updated_minutes_ago"] is not None else "?"
                lines.append(
                    f"- **#{it['number']}** (`{it['head_short']}`, `{it['branch']}`, {age}) — {it['title']}"
                )
    lines.append("")

    w = payload["worktrees"]
    lines.append(f"## 4. Local Worktrees (`{w['worktree_root']}`) — Non-Destructive Status")
    lines.append("")
    lines.append("| Worktree | Branch | HEAD | Dirty (tracked) | Ahead/Behind | Guards |")
    lines.append("|---|---|---|---:|---:|---|")
    for wt in w["worktrees"]:
        if "error" in wt:
            lines.append(f"| `{wt['name']}` | — | — | — | — | ERROR: {wt['error']} |")
            continue
        guards = ", ".join(f"`{g}`" for g in wt["guards"]) if wt["guards"] else "—"
        lines.append(
            f"| `{wt['name']}` | `{wt['branch']}` | `{wt['head_short']}` | "
            f"`{wt['dirty_tracked']}` | "
            f"`+{wt['ahead']}/-{wt['behind']}` | {guards} |"
        )
    if w["tmp_lean_overlays"]:
        lines.append("")
        lines.append(
            "- **`/tmp` `.olean` overlays:** "
            + ", ".join(
                f"`{ov['path']}` ({','.join(ov['top_namespaces']) or 'empty'})"
                for ov in w["tmp_lean_overlays"]
            )
        )
    lines.append("")
    lines.append(
        "> **Safety reminder (`qou-rlay`):** NEVER run `git reset --hard` or `lake clean`. "
        "Rescue dirty/ahead stalled work onto `claude/salvage-*`; if returning and superseded "
        "(`holder != self` or remote branch advanced), quarantine unpushed commits onto "
        "`wip/reentry-<bean-id>-<short-session>` and yield."
    )
    return "\n".join(lines)


def main() -> int:
    t0 = time.monotonic()
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--epic", default="qou-s028", help="Parent epic bean ID (default: qou-s028)")
    ap.add_argument("--since-sha", default=None, help="Last known origin/main SHA for delta audit")
    ap.add_argument("--max-commits", type=int, default=12, help="Max recent main commits to list")
    ap.add_argument(
        "--worktree-root",
        default=os.environ.get("QOU_WT_ROOT", "/Users/litlfred/space_cats/qou-wt"),
        help="Directory containing sibling git worktrees",
    )
    ap.add_argument("--repo", default=None, help="Git repository path (defaults to current repo)")
    ap.add_argument("--gh-repo", default="litlfred/qou", help="GitHub owner/repo for PR inspection")
    ap.add_argument("--no-gh", action="store_true", help="Skip GitHub REST PR inspection (offline mode)")
    ap.add_argument("--json", action="store_true", help="Emit machine-readable JSON")
    args = ap.parse_args()

    repo = _find_repo_root(args.repo)
    wt_root = Path(args.worktree_root)

    with ThreadPoolExecutor(max_workers=4) as ex:
        f_main = ex.submit(_inspect_main_delta, repo, args.since_sha, args.max_commits)
        f_beans = ex.submit(_inspect_beans, repo, args.epic)
        f_wt = ex.submit(_inspect_worktrees_and_overlays, repo, wt_root)
        f_prs = ex.submit(_inspect_open_prs, args.gh_repo, args.no_gh)

        main_info = f_main.result()
        beans_info = f_beans.result()
        wt_info = f_wt.result()
        pr_info = f_prs.result()

    elapsed_ms = round((time.monotonic() - t0) * 1000.0, 1)
    payload: dict[str, Any] = {
        "schema": "qou.swarm-handover-snapshot/v1",
        "generated_at": datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"),
        "elapsed_ms": elapsed_ms,
        "read_only": True,
        "main": main_info,
        "beans": beans_info,
        "pull_requests": pr_info,
        "worktrees": wt_info,
    }

    if args.json:
        print(json.dumps(payload, indent=2, sort_keys=False))
    else:
        print(_render_markdown(payload))
    return 0


if __name__ == "__main__":
    sys.exit(main())
