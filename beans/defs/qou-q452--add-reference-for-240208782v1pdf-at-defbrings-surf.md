---
# qou-q452
$schema: bean/1.0.0
title: 'Add reference for 2402.08782v1.pdf at def:brings-surface'
status: completed
type: task
priority: normal
created_at: 2026-08-08T23:37:26Z
updated_at: 2026-08-21T17:03:52Z
---

Deep-read and fact-extracted into an audit doc in July, driving an open idea, with no bibliography entry.

**From the source**
- Thm. 3.2 — Bring's surface is the compactification of H / H_4(5) for the Hecke group H_4 = C_2 * C_4 over Z[sqrt 2], of index 120, carrying the regular map of type {5,4} with 30 vertices, 60 edges and 24 faces, together with the 20-sided polygon and its side pairings.
  Use here: Gives def:brings-surface and rem:brings-realisations the hyperbolic/uniformization description they lack, and supplies an independent Euler count 30 - 60 + 24 = -6 for the chi = -6 ledger that ex:chi-minus-six-derivation currently derives only from the Frobenius-Hopf six-branch-point argument.
- Ex. 5.1 — The Farey map reduced mod 5, M_3(5), is the icosahedron (and M_4(3) is the cube).
  Use here: The level-5 reduction parallel (icosahedron = M_3(5), Bring = M_4(5)) is the structural leg of the still-open idea A7 supporting the corpus's icosahedral 1/sqrt 5 bridge on the Delta_lambda magnitude scalar.

Source: `library/arxiv-2402.08782v1/2402.08782v1.pdf` — no `references.ts` entry yet
Relevance: **core** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

RESOLVED 2026-08-21 (bean qou-kqbk, PR #5384). This bean's task was to add the reference; it exists.

  library/arxiv-2402.08782v1/  ->  [kattan2024]
  Hecke–Farey coordinates for Bring’s surface

The library registration backlog is drained to zero — every library document now has a references.ts entry, and 351 entries name the copy they point at. The 'no `references.ts` entry yet' line in the body above is stale and was true when paper-relevance-triage raised this.

Closing only because adding the reference WAS the whole task. Sibling beans titled 'Cite X at Y' (81), 'Remark interpreting X' (70) and 'Cross-check' (33) carry that same stale line and are NOT closed: the entry existing is necessary for them and not sufficient — the citation site, the remark, or the check is still to be written.
