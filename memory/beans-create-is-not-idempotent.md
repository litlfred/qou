---
$schema: folio-memory/v1
id: beans-create-is-not-idempotent
label: trap
summary: "`beans create` is not idempotent"
createdAt: 2026-12-26
processes:
  - Process_QouEvidenceGatheringAndProvenance
references:
  - kind: agent
    id: corpus-grepper
---
It mints a fresh ID every call and dedupes on nothing. Run the exact-title
existence check in `.claude/skills/local/todo-manager.md` §"Check before you
create" first; on a match, claim the existing bean with
`beans update <id> --status in-progress`.

An unguarded re-run on 2026-08-04 produced **14,688** duplicate beans — 92%
of every open bean — which starved the idle-backlog policy of signal and
corrupted a later agent's corpus-grep badly enough to nearly land a false
correction in a PR body (bean `qou-2ryn`). Your searches read `.beans/`;
that is why this matters to you.

_Converted 2026-12-27 from `.claude/agent-memory/corpus-grepper/library-and-staleness-traps.md` (owner card "Traps and stable facts only")._
