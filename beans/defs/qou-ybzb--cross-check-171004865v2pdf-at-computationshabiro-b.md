---
# qou-ybzb
$schema: bean/1.0.0
title: Cross-check 1710.04865v2.pdf at computations/habiro_borromean_colored_jones.py
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:35:52Z
updated_at: 2026-12-14T23:48:25Z
parent: qou-mukd
---

The folio computes Habiro cyclotomic expansions for the Borromean rings (computations/habiro_borromean_colored_jones.py, aj_borromean_colored_jones_tower.py). The double-twist formulas here are an independent source of c_n for a family that includes 4_1 (= K(2)), giving a cross-check of the folio's cyclotomic machinery on a knot it already uses. Cross-check only — do not adopt any coefficient because it matches.

Source: `library/arxiv-1710.04865v2/1710.04865v2.pdf` — no `references.ts` entry yet
Relevance: **supporting** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/arxiv-1710.04865v2/  ->  [lovejoy-osburn]
  The colored Jones polynomial and Kontsevich-Zagier series for double twist knots

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [lovejoy-osburn] as the citation key when you do it.

Reconciled 2026-12-14 (milestone drain qou-sfms, batch C): done on main @ba19585. The Lovejoy-Osburn cross-check was run: computations/probes/qbeta_double_twist_lovejoy_osburn_probe.py with witness computations/probes/qbeta-double-twist-lovejoy-osburn.witness.json checks the base case C_{K(1,-1),n} = 1 (4_1) and the double-twist family against the corpus's Habiro machinery, citing [lovejoy-osburn].
