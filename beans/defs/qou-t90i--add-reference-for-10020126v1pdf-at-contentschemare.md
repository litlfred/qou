---
# qou-t90i
$schema: bean/1.0.0
title: Add reference for 1002.0126v1.pdf at content/schema/references.ts
status: completed
type: task
priority: normal
created_at: 2026-08-08T23:35:15Z
updated_at: 2026-08-21T17:03:55Z
---

The document is in the folio's core subject area and would be a reasonable single-pointer survey for the volume-conjecture chapter, but it must first exist in references.ts under its own key. Until then the ledger row must carry id null so the false join to the quantum-dilogarithm key is not propagated.

Source: `library/arxiv-1002.0126v1/1002.0126v1.pdf` — no `references.ts` entry yet
Relevance: **supporting** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

RESOLVED 2026-08-21 (bean qou-kqbk, PR #5384). This bean's task was to add the reference; it exists.

  library/arxiv-1002.0126v1/  ->  [murakami-h2010]
  An introduction to the volume conjecture

The library registration backlog is drained to zero — every library document now has a references.ts entry, and 351 entries name the copy they point at. The 'no `references.ts` entry yet' line in the body above is stale and was true when paper-relevance-triage raised this.

Closing only because adding the reference WAS the whole task. Sibling beans titled 'Cite X at Y' (81), 'Remark interpreting X' (70) and 'Cross-check' (33) carry that same stale line and are NOT closed: the entry existing is necessary for them and not sufficient — the citation site, the remark, or the check is still to be written.
