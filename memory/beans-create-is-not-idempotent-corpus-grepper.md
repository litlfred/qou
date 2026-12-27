---
$schema: folio-memory/v1
id: beans-create-is-not-idempotent-corpus-grepper
label: trap
summary: "`beans create` is not idempotent"
createdAt: 2026-12-26
processes:
  - Process_QouEvidenceGatheringAndProvenance
references:
  - kind: agent
    id: corpus-grepper
---
Exact-title check before every create; an unguarded re-run made 14,688
duplicates and corrupted a later corpus-grep. Detail: `library-and-staleness-traps.md`.

_Converted 2026-12-27 from `.claude/agent-memory/corpus-grepper/memory-traps.md` (owner card "Traps and stable facts only")._
