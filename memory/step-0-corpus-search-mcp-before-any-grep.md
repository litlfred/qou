---
$schema: folio-memory/v1
id: step-0-corpus-search-mcp-before-any-grep
label: stable
summary: "step 0: `corpus_search` (MCP), before any grep"
createdAt: 2026-12-26
processes:
  - Process_QouEvidenceGatheringAndProvenance
references:
  - kind: agent
    id: corpus-grepper
---
All six paths below are greps, and they share one blind spot: a grep finds
prior work only if it used **your** words. Work written in different words is
the case that actually costs a session — the grep comes back empty and reads
as a clean bill.

`corpus_search` seeds lexically and then expands along the knowledge graph,
across the authored corpus and the ingested library at once. A block that
never says "Temperley-Lieb" but `uses` one that does is one hop from the query.

Read three fields. **`why`** — MATCHED vs REACHED, and by which edge; a `~`
prefix means the edge ran backwards, so that node depends on the seed rather
than the reverse. **`seedsByProvenance`** — many ingested hits with no authored
ones means *cite it*, not *derive it*. **`emptyRoots`** — a directory present
but holding no graph nodes; an ungenerated `.jsonld` corpus answers every query
with a silence indistinguishable from "nobody has done this".

It does not replace the six: it seeds on labels, titles, kinds and tags
(`searchText: true` for companion prose), so a topic named only inside a proof
body is still a grep's job.

_Converted 2026-12-27 from `.claude/agent-memory/corpus-grepper/MEMORY.md` (owner card "Traps and stable facts only")._
