---
# qou-59e6
$schema: bean/1.0.0
title: Add reference for 0811.1338v1.pdf at content/schema/references.ts
status: completed
type: task
priority: normal
created_at: 2026-08-08T16:12:58Z
updated_at: 2026-08-21T17:03:19Z
---

A live witness and a live probe both cite this paper by bare arXiv id with no ref() entry — the load-bearing literature backing for the GAP-9 four-body bound is unregistered. Suggested id epelbaum-hammer-meissner2009 (Rev. Mod. Phys. 81 (2009) 1773).

Source: `library/arxiv-0811.1338v1/0811.1338v1.pdf` — no `references.ts` entry yet
Relevance: **core** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

RESOLVED 2026-08-21 (bean qou-kqbk, PR #5384). This bean's task was to add the reference; it exists.

  library/arxiv-0811.1338v1/  ->  [epelbaum2008]
  Modern theory of nuclear forces

The library registration backlog is drained to zero — every library document now has a references.ts entry, and 351 entries name the copy they point at. The 'no `references.ts` entry yet' line in the body above is stale and was true when paper-relevance-triage raised this.

Closing only because adding the reference WAS the whole task. Sibling beans titled 'Cite X at Y' (81), 'Remark interpreting X' (70) and 'Cross-check' (33) carry that same stale line and are NOT closed: the entry existing is necessary for them and not sufficient — the citation site, the remark, or the check is still to be written.
