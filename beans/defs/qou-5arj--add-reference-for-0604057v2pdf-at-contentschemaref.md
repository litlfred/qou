---
# qou-5arj
$schema: bean/1.0.0
title: Add reference for 0604057v2.pdf at content/schema/references.ts (new id, e.g. li-wang2006)
status: completed
type: task
priority: normal
created_at: 2026-08-08T16:12:51Z
updated_at: 2026-08-21T17:03:20Z
---

No ref() entry; the folio has a Bloch-group/regulator cluster (champanerkar2003 is the nearest, a thesis) and this is the published theorem-level statement.

Source: `library/arxiv-math-0604057v2/0604057v2.pdf` — no `references.ts` entry yet
Relevance: **supporting** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

RESOLVED 2026-08-21 (bean qou-kqbk, PR #5384). This bean's task was to add the reference; it exists.

  library/arxiv-math-0604057v2/  ->  [li-wang2006]
  Volume conjecture, regulator and SL2(C)-character variety of a knot

The library registration backlog is drained to zero — every library document now has a references.ts entry, and 351 entries name the copy they point at. The 'no `references.ts` entry yet' line in the body above is stale and was true when paper-relevance-triage raised this.

Closing only because adding the reference WAS the whole task. Sibling beans titled 'Cite X at Y' (81), 'Remark interpreting X' (70) and 'Cross-check' (33) carry that same stale line and are NOT closed: the entry existing is necessary for them and not sufficient — the citation site, the remark, or the check is still to be written.
