---
$schema: folio-memory/v1
id: the-library-three-tiers
label: stable
summary: "the library, three tiers"
createdAt: 2026-12-26
processes:
  - Process_QouEvidenceGatheringAndProvenance
references:
  - kind: agent
    id: corpus-grepper
---
```sh
grep -in <topic> library/INDEX.md              # 320 one-line briefs, ~14k tokens total
scripts/summarize-library.py --show <doc-id>   # ~300 tokens: worth opening? (manifest narrative since 2026-11-24)
grep -rln <topic> library/<doc-id>/sections/   # the text itself
```

Full-text fallback: `grep -rln <topic> library/*/sections/`. Do not grep
straight into that when a line of `INDEX.md` will do. **But see the `ocr/`
TRAP below — `sections/` is not always the text.**

A section file's YAML front-matter names document, section and page range,
so a hit is immediately citable. `library/<doc-id>/candidates.json` holds
that document's extracted theorems and definitions.

Briefs and summaries are **extractive** — assembled from each document's own
abstract and section titles, nothing model-written — so a brief is only as
good as the abstract behind it.

_Converted 2026-12-27 from `.claude/agent-memory/corpus-grepper/library-and-staleness-traps.md` (owner card "Traps and stable facts only")._
