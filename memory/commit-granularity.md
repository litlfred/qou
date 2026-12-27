---
$schema: folio-memory/v1
id: commit-granularity
label: stable
summary: "commit granularity"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_MergeRequest
references:
  - kind: agent
    id: merge-coordinator
---
Microcommit rule is in AGENTS.md (in your prompt). The one carve-out that bites
*in this role*: a **mechanical sweep** across many blocks/scripts/witnesses is
legitimately **one bulk commit** (uniform change, cherry-pick useless). Outside
a sweep, > 50 files or > 1000 lines means break it up.

_Converted 2026-12-27 from `.claude/agent-memory/merge-coordinator/MEMORY.md` (owner card "Traps and stable facts only")._
