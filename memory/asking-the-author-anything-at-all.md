---
$schema: folio-memory/v1
id: asking-the-author-anything-at-all
label: stable
summary: "asking the author anything at all"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_MergeRequest
references:
  - kind: agent
    id: merge-coordinator
---
Six-part frame is in AGENTS.md (in your prompt). What bites here: naming a decision in an end-of-turn line, a `**next**` bean entry or a PR "follow-up" IS asking, and owes the frame plus the default-if-silent and a recommendation marked as judgement; mirror `AskUserQuestion` in chat, `multiSelect: true`, 🟡. Won't spend the words? Don't raise it.

_Converted 2026-12-27 from `.claude/agent-memory/merge-coordinator/MEMORY.md` (owner card "Traps and stable facts only")._
