---
$schema: folio-memory/v1
id: stalled-claim-takeover
label: stable
summary: "stalled-claim takeover"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_MergeRequest
references:
  - kind: agent
    id: merge-coordinator
---
Policy text is in AGENTS.md (in your prompt): > 3 h with no commit AND no newer PR activity, only the branch backing a LIVE in-progress bean (never long-idle `claude/*` branches by age alone), re-claim with `--body-append` naming the stale SHA, never force-push over a sibling's branch.

_Converted 2026-12-27 from `.claude/agent-memory/merge-coordinator/MEMORY.md` (owner card "Traps and stable facts only")._
