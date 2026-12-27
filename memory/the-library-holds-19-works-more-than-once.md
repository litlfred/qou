---
$schema: folio-memory/v1
id: the-library-holds-19-works-more-than-once
label: trap
summary: "the library holds 19 works more than once"
createdAt: 2026-12-26
processes:
  - Process_QouEvidenceGatheringAndProvenance
references:
  - kind: agent
    id: corpus-grepper
---
Extra copies keep their text on disk, so a full-text grep lands in them.
Each carries `duplicate_of` in its section front-matter naming the copy to
prefer. **Two hits on one work are not two sources.** Neumann–Zagier is
present three times. Adjudicated in
`docs/audits/library-duplicate-ledger.json`.
`scripts/library-find-duplicates.py` *proposes*; its same-work and
different-work score ranges overlap, so a proposal is not a verdict — a
sequel sharing its setup sections outscores four true duplicates.

_Converted 2026-12-27 from `.claude/agent-memory/corpus-grepper/MEMORY.md` (owner card "Traps and stable facts only")._
