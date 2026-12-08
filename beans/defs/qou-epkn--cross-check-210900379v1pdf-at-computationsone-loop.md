---
# qou-epkn
$schema: bean/1.0.0
title: Cross-check 2109.00379v1.pdf at computations/one_loop_torsion.py
status: completed
pr: 8355
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:36:11Z
updated_at: 2026-11-21T14:38:56Z
parent: qou-8hur
---

Regression-check computations/one_loop_torsion.py's 4_1 output against this paper's worked 4_1 example. This is a cross-check only: no external number may be adopted, and a match does not pin the c >= 2 constant the producer's own caveat flags as unpinned.

**From the source**
- Sects. 1.3 and 2 — Neumann-Zagier matrices and their twisted version, with the symplectic properties proved and an explicit recipe for computing them from the combinatorics of an ideal triangulation.
  Use here: A clean modern statement of the symplectic constraints the corpus's determinant must respect; relevant precisely because a wrong matrix was in production until 2026-08-07 and the corrected one still inherits an unpinned constant at c >= 2.
- Sects. 3.1 and 5.1 (the knot 4_1) — Fully worked NZ matrices and 1-loop invariant for the figure-eight knot.
  Use here: An independent published 4_1 value to regression-test computations/one_loop_torsion.py against, which matters because the corpus's 4_1 calibration was previously off by exactly a factor of two.

Source: `library/arxiv-2109.00379v1/2109.00379v1.pdf` — no `references.ts` entry yet
Relevance: **supporting** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/arxiv-2109.00379v1/  ->  [garoufalidis2021]
  TWISTED NEUMANN–ZAGIER MATRICES

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [garoufalidis2021] as the citation key when you do it.

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8355, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.


## 2026-11-21T14:38:56Z cross-check result

Probe `computations/probes/one_loop_torsion_crosscheck_probe.py` (branch claude/expo-cite-xcheck-wave2-2026-11-21, commit 95bd2c24cdc), pre-registered, mpmath 70 dps, ALL PASS. eq. (69) of arXiv 2109.00379 transcribed and recomputed: quadratic coefficient 5, so the twisted torsion of 4_1 is t(t-1)(t^2-5t+1) up to units; d/dt at t=1 gives -3 (Thm 2: tau(T,1)=0, derivative = tau_lambda). SnapPy gluing rows match the paper's G, G', G''.

F3 resolution (the "three disagreeing |tau(4_1)|"): sqrt(3)/2 is tau_mu, 3 is tau_lambda (torsion_nu_sdp_probe labels it T_mu, which is a mislabel), sqrt(3) is the known factor-2 bug. No disagreement once the curve is named.
