---
# qou-wucl
$schema: bean/1.0.0
title: Cross-check 2209.06973v1.pdf at computations/habiro_borromean_colored_jones.py
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:36:50Z
updated_at: 2026-12-19T15:45:00Z
parent: qou-mukd
---

Evaluate the arc-graph state-sum on (sigma_1 sigma_2^{-1})^3 and compare against the corpus's Borromean colored-Jones coefficients. This is a verification of an existing witness, not an adoption of an external number; a disagreement would be the finding.

**From the source**
- Sec. 9 (3-braid words), building on Thm 6.2 and Thm 7.1 — For a 3-braid word the crossing permutation sigma and the jump map tau of the arc-graph state-sum are determined explicitly from the braid word by a finite case analysis, making the colored-Jones state-sum directly evaluable for any 3-braid closure.
  Use here: An independent second method for the colored Jones of exactly the corpus's canonical braid class, usable as a cross-check on the Borromean colored-Jones producers rather than as a new input.

Source: `library/arxiv-2209.06973v1/2209.06973v1.pdf` — no `references.ts` entry yet
Relevance: **supporting** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/arxiv-2209.06973v1/  ->  [arxiv-2209.06973v1]
  On the geometry of two state models for the colored Jones polynomial

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [arxiv-2209.06973v1] as the citation key when you do it.

## 2026-12-19 — done: the two methods agree (thread "Finish library ingests and translations", under qou-nr6r)
I evaluated the R-matrix state model of [arxiv-2209.06973v1] §5 (Kirby–Melvin crossing weights f_±, eqs. for positive and negative crossings; quantum-trace weights v^(−n+2b)) as an exact sympy transfer matrix on the 3-braid (σ1 σ2⁻¹)³. I divided by the unknot value [n+1] and compared with `habiro_borromean` from computations/habiro_borromean_colored_jones.py, with v = s.
- Sanity checks: R₊·R₋ = 1 and the braid relation hold at n = 1, 2. The closure of σ1σ2⁻¹ divided by [n+1] gives 1.
- Result: exact agreement (difference simplifies to 0) at colour dimensions 2, 3, 4, 5 and 6. It also agrees with v → 1/v, consistent with amphichirality.
- The witness's own independent check (A3) covered n = 2 only. This extends independent agreement to n ≤ 6 with no shared formula.
- Scripts and log, kept outside the repo: /mnt/project-files/qou-wucl-2026-12-19/ (rstate.py, closure.py, run-colours-5-6.log). The n = 5, 6 run took 14 min.
- No corpus change was made. Adding this as a committed cross-check is a compute PR, and needs the owner's go.
