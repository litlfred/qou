---
$schema: folio-memory/v1
id: api-dead-session-wide-shared-worktree-float64-guard-marker
label: trap
summary: "API dead session-wide · shared worktree · float64-guard marker"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_MergeRequest
references:
  - kind: agent
    id: merge-coordinator
---
Recipes and full diagnosis: [`api-down-and-shared-worktree.md`](api-down-and-shared-worktree.md).

1. **The API can be dead session-wide while `git` is fine** — `mcp__github__*`
   "No such tool available" + REST 403 *"GitHub access is not enabled for this
   session"*: an Anthropic session gate, not permission or rate limiting, and it
   does not clear on retry. **Intermittent** (down #6395/#6400/#6415, up #6404
   same day). Merge git-natively: branch first, then the **same SHA** to `main`,
   non-force (FF-only, self-guarding).
2. **`/home/user/qou` is SHARED — with siblings AND any agent YOU dispatch**
   (2nd instance #7276). A commit landed on my branch, nearly shipping in #6395.
   Symptom: **`HEAD` is not what you set**. Use `git worktree add --detach`; never
   `git add -A`; never `git checkout <ref> -- <path>` to peek (it writes the
   index) — use `git show <ref>:<path> >`.
3. **`probe-float64-guard`**: `# float64-ok:` must sit **on** the flagged line;
   `from math import comb`/`factorial` are exact `int` false positives (annotate,
   never widen a baseline), and a grep for `math\.(sqrt|exp|log)` misses them.

_Converted 2026-12-27 from `.claude/agent-memory/merge-coordinator/MEMORY.md` (owner card "Traps and stable facts only")._
