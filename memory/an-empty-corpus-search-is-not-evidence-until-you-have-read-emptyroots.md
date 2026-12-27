---
$schema: folio-memory/v1
id: an-empty-corpus-search-is-not-evidence-until-you-have-read-emptyroots
label: trap
summary: "an empty `corpus_search` is not evidence until you have read `emptyRoots`"
createdAt: 2026-12-26
processes:
  - Process_QouEvidenceGatheringAndProvenance
references:
  - kind: agent
    id: corpus-grepper
---
Added 2026-09-03, from the run that generated the graph. Before that day the
qou graph was **empty**: 3595 authored blocks, 576 library documents, **zero**
`.jsonld`. Every graph-backed query returned nothing and returned it in the
shape of "no results" rather than "nothing was indexed". The distinction is the
entire value of the field, so check it before treating an empty answer as an
absence — this is the same failure the tool exists to prevent, one level up.

_Converted 2026-12-27 from `.claude/agent-memory/corpus-grepper/MEMORY.md` (owner card "Traps and stable facts only")._
