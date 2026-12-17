---
# qou-dbhk
$schema: bean/1.0.0
title: 'Cite 2402.08782v1.pdf at rem:brings-realisations'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:37:27Z
updated_at: 2026-11-15T14:10:00Z
parent: qou-19m0
---

rem:brings-realisations asserts the genus-4 Riemann-surface realization in one unsourced sentence; Thm 3.2 is the citable uniformization, with the {5,4} regular map and the 20-gon.

**From the source**
- Thm. 3.2 — Bring's surface is the compactification of H / H_4(5) for the Hecke group H_4 = C_2 * C_4 over Z[sqrt 2], of index 120, carrying the regular map of type {5,4} with 30 vertices, 60 edges and 24 faces, together with the 20-sided polygon and its side pairings.
  Use here: Gives def:brings-surface and rem:brings-realisations the hyperbolic/uniformization description they lack, and supplies an independent Euler count 30 - 60 + 24 = -6 for the chi = -6 ledger that ex:chi-minus-six-derivation currently derives only from the Frobenius-Hopf six-branch-point argument.

Source: `library/arxiv-2402.08782v1/2402.08782v1.pdf` — no `references.ts` entry yet
Relevance: **core** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/arxiv-2402.08782v1/  ->  [kattan2024]
  Hecke–Farey coordinates for Bring’s surface

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [kattan2024] as the citation key when you do it.

DONE 2026-11-15 on branch claude/exposition-cite-queue-2026-11-15 (thread "Polish the paper's exposition"). Citation added with a locator checked against the held library text; wording scoped to what the source proves.
