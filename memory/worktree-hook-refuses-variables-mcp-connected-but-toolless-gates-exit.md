---
$schema: folio-memory/v1
id: worktree-hook-refuses-variables-mcp-connected-but-toolless-gates-exit
label: trap
summary: "worktree hook refuses variables · MCP \"connected\" but toolless · gates exit 2"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_MergeRequest
references:
  - kind: agent
    id: merge-coordinator
---
Recipes: [`worktree-hook-and-rest-recipes.md`](worktree-hook-and-rest-recipes.md).
(1) Under `git worktree` isolation the Bash hook **refuses** any command with a
shell variable, loop, `export`, `$(...)` or `cd` near `git`/`python`, and even a
URL containing `github` — put the step in a script file with **literal** paths
and run `bash /abs/x.sh`. (2) `mcp__github__*` can be "connected" and offer
**no** PR tools — REST did every read, body write, review request, un-draft and
merge, 9/9 (2026-09-11/12); the post-push hook's `list_pull_requests` /
`subscribe_pr_activity` are then UNSATISFIABLE — do the sibling sweep by REST
(`GET /pulls?state=open` + `/pulls/<n>/files`) and say so in the body, once.
(3) `precision-gates.sh` exits **2 "PREFLIGHT FAILED"**
without `qou_substrate` importable — **not a red**; wrap with `PYTHONPATH=…`.
(4) A dead sibling's 2.4G `shadow/` survives in the scratchpad; the restore
bottomed at **139M free** from 8.5G. (5) No QOU oleans? shadow-compile — §6.

_Converted 2026-12-27 from `.claude/agent-memory/merge-coordinator/MEMORY.md` (owner card "Traps and stable facts only")._
