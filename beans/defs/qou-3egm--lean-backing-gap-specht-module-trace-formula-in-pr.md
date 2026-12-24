---
# qou-3egm
$schema: bean/1.0.0
title: 'Lean backing gap: Specht-module trace formula in prop:nucleon-block-spectral-coordinates'
status: completed
type: task
priority: normal
tags:
    - needs-worker
    - lean-backing
created_at: 2026-12-07T21:00:00Z
updated_at: 2026-12-24T13:18:09Z
parent: qou-j79y
---

Block `knots-particles-confinement/nucleon-block-spectral-coordinates`. Lean bundle `QOU.Confinement.nucleon_block_spectral_coordinates` (branch `claude/lean-backing-knots-1207`) states items 1, 2, 4, 5 and item 3 for the sum `blockTrace`, which is *defined* as the formula.

Missing: that tr_lambda(x^k) on the two-row Specht module S^lambda equals that sum (Gelfand-Tsetlin splitting along H_3 ⊂ H_6 ⊂ ..., Schur-Weyl identification of p3, p21 with spins 3/2, 1/2, coupling count M(j, r)), and that braid letters act on p3 by q^{±1} and on p21 with eigenvalues q, -q^{-1}. Literature first: Hecke branching rules (Mathas 1999, Iwahori-Hecke algebras and Schur algebras of the symmetric group) and Jimbo's q-Schur-Weyl duality (1986) may be citable for the decomposition.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: math: Lean backing gap. Verdict: open; math, goes on theme card L. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-19 drain (thread "Close Lean backing gaps and formalise gists")

Partly settled on main: the braid-letter eigenvalue item is already proved, by `PhotonPairPolygon.s0_quad` / `s1_quad` (positive letters satisfy sigma^2 = h sigma + 1, i.e. (sigma - q)(sigma + q^-1) = 0) and `p21Letter_inv`. A separate `p21Letter_hecke` lemma was written and dropped: it adds a Matrix-typed theorem, which the matrix-use ratchet blocks, and says nothing beyond s0_quad/s1_quad. Still open: that the block trace is the trace of x^k on the Specht module S^lambda (Gelfand-Tsetlin splitting and the Schur-Weyl identification). Stays todo.

## 2026-12-19 narrowing (thread "Close Lean backing gaps and formalise gists")

The Specht-trace item reduces to ONE cited theorem; everything after it is already in Lean.

1. Cited input (not yet in `library/`): for generic q (q not a root of unity of order ≤ 3A, so H_{3A}(q) is semisimple; Tits deformation, Geck–Pfeiffer ch. 7–9, Dipper–James 1986, Mathas 1999 ch. 3), restricting the Specht module S^λ of H_{3A}(q) to the parabolic subalgebra H_3(q)^{⊗A} decomposes by the iterated Littlewood–Richardson rule, exactly as for S_{3A} ⊃ S_3^A.
2. For a two-row λ every constituent μ_a ⊆ λ has at most two rows, so at n = 3 only (3) and (2,1) occur, never (1³).
3. For two-row shapes the iterated LR multiplicity equals the GL_2 / SU(2) coupling count of A spins from {3/2, 1/2} to total J; that count is M(J, r), already proved as `coup_eq_M` in NucleonSpectralVariety.
4. Then tr_{S^λ}(x^k) for x in H_3(q)^{⊗A} is the multiplicity-weighted sum of products of factor traces, which is the bean's formula. The eigenvalue half is `PhotonPairPolygon.s0_quad`/`s1_quad`.

Scope caveats: x must lie in the parabolic subalgebra; the statement fails at small roots of unity. Next honest step: ingest Mathas 1999 (or Geck–Pfeiffer) and state step 1 as a cited `class` hypothesis, then prove steps 2–4 over a generic ring. Stays open.

## 2026-12-22 claim (thread "Prove the 3D binding network conjectures")

Claimed from the gap queue G-gaps-recent.tsv. Plan: the narrowing of 2026-12-19, steps 2-4 over a generic ring with step 1 (Hecke restriction to the parabolic H_3^{⊗A}, Mathas 1999 / Geck-Pfeiffer 2000) as a cited hypothesis; owner card before any PR.

## 2026-12-22 steps 2-4 done as a draft (thread "Prove the 3D binding network conjectures")

Draft `/mnt/project-files/drain-d3-2026-12-22/qou-3egm/NucleonBlockBranching.lean` (no sorry, standard axioms): `branching_eq_blockTrace` proves the block formula from a cited two-row branching recursion (`TwoRowNucleonBranching`), `coup_perm` proves the coupling count is order-independent, `twoRowNucleonBranching_branchChar` shows the hypothesis is satisfiable. Owner card posted for the PR. Still open: the cited branching rule itself.

2026-12-24, reread against main 6dec31ca1a8 (thread "Clear the stabilization platform chores"): the work recorded above is on main, so nothing here waits for a pull request. Next: prove the cited two-row branching recursion (class TwoRowNucleonBranching in QOU/Nuclear/NucleonBlockBranching.lean), which branching_eq_blockTrace still takes as a hypothesis.

2026-12-24 claim: thread "Clear stalled milestone items, part 2". Plan: prove W(J) - W(J+2) = trace on the two-row Specht module over any commutative ring with generic q (coefficients of Ram's Theorem 3.8, `HeckeTensorFrobenius.trace_diag_eq`, in two variables), then the block formula for the characters of H_{3A}(q) themselves. The Lean goes in QOU/Nuclear/NucleonBlockSpecht.lean.

2026-12-24 (thread Clear stalled milestone items, part 2): PROVED, PR #18616 with the merge steward (head 47af8c5090). character_nucleus_pow over any commutative ring with generic q: the block trace is the trace on the two-row Specht module of H_{3A}(q). LEFT: the remark in nucleon-block-spectral-coordinates-proof.md still says this rests on Schur-Weyl duality; that is paper text and needs an owner card.

2026-12-24: PR 18616 MERGED; paper text is PR 18769.

## Closed 2026-12-24T13:18:09Z (post-merge bean hygiene, qou-bstl)

Completed via merged Lean PR #18616 (`49341f6c90`) and merged text PR #18769 (`90a6a0b988`, merged 2026-12-24T13:11:13Z, closes #18753): both Lean and text PRs landed on `origin/main`.
