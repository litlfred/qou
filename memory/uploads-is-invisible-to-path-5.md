---
$schema: folio-memory/v1
id: uploads-is-invisible-to-path-5
label: trap
summary: "`uploads/` is invisible to path 5"
createdAt: 2026-12-26
processes:
  - Process_QouEvidenceGatheringAndProvenance
references:
  - kind: agent
    id: corpus-grepper
---
`uploads/` and `library/` are **two stages of one pipeline, not a rename**.
A PDF sits in `uploads/` until it is processed into `library/<doc-id>/`, and
`uploads/` stays live for the next drop. Path 5 searches `library/` only, so
an un-ingested paper will not be found by any "has the corpus got this?"
check — which is exactly how a held source gets re-derived.
`scripts/migrate-uploads-to-library.py` moves one across.

(`AGENTS.md` said "renamed from uploads/ 2026-08-15" until corrected
2026-08-25; reading it that way makes a live queue look like a dead alias.)

_Converted 2026-12-27 from `.claude/agent-memory/corpus-grepper/MEMORY.md` (owner card "Traps and stable facts only")._
