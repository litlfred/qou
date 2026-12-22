---
# qou-gq26
$schema: bean/1.0.0
title: 'Prove or refute: quantum Peter-Weyl (Haar values, Casimir eigenvalue) for SU_q(2) on the fluid state space'
status: completed
type: task
priority: normal
tags:
    - conjecture
    - fluid-dynamics
created_at: 2026-12-08T00:10:43Z
updated_at: 2026-12-22T22:28:56Z
parent: b9cj
---

Tracking bean for the restatement of fluid-dynamics/quantum-peter-weyl.ts as a conjecture (owner card 2026-12-08, mixed route): its Lean returned class fields or held by definition, so nothing was proved. Created by thread "Drain fluid-dynamics and quantum-networks proofs" (https://claude.ai/code/session_01Qmmkt6usaV2qRSarLvW9rh).

## Done when
Proved (narrative + agreeing non-vacuous Lean, relabelled back) or refuted, with the block updated.


## 2026-12-13 — Haar values computed (PR #13901 open, #14010 merged)
Scope (a), exact, fixed q, nothing wired. SU(3) census of 28 irreps (a+b<=6): dim_q and 1/dim_q have only even hbar jets; single modular weights have odd jets. SU(2): invariant state unique at degree <=10 (q=2,3/2,7/5); h(a^k d^k)=q^-k/[k+1], Lean in PR #14010 (merged). O_q(SL3): invariant state unique at degree <=7 (11440 unknowns, q=2, modular solve mod 2^61-1); diagonal weights (1,4,16)/21 at q=2, (1,9,81)/91 at q=3; antipode constants verified. Still open: measurability (c1=c2=0), SU(3) Lean (PR #14012 FRT base, open), symbolic-q proofs, higher-block H1, roots of unity. Bean stays open (tracks a conjecture).

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: PR #14010 (merged 2026-12-13) has the Haar values h(α^k δ^k) in Lean; the Casimir eigenvalue and the restatement are still open.
Theme: q-fluid conjectures (card G2).



Also tracks the paper block conj:quantum-peter-weyl-casimir (The $SU_q(2)$ matrix coefficients are $\Delta_q$-eigenfunctions with the $q$-Casimir eigenvalue), linked 2026-12-22 when the owner chose "File all of them".


## 2026-12-22, backlog lane 2 (evening)

Claimed by backlog lane 2 (evening), assigned by the drain manager: Haar values and Casimir eigenvalue for quantum SU(2).


## 2026-12-22, backlog lane 2 (evening)

Proved in Lean on the local branch lane2-next (not on main yet; it follows PR #17382 and needs the owner's card). `OqSU2SpinCorep.lean` builds the spin-n/2 corepresentation for every n. `OqSU2PeterWeyl.lean`: `haarState_spinCoeff_antipode`, `haarState_antipode_spinCoeff` (twisted orthogonality), `spinBasis` (the coefficients are a basis). `OqSU2PeterWeylStar.lean`: `haarState_star_spinCoeff`, `haarState_star_mul_self_pos` (the Haar state is faithful). `OqSU2PeterWeylL2.lean`: `peterWeylHilbertBasis`. `OqSU2Casimir.lean`: `casimir_spinCoeff`, `casimirEigenvalue_eq` ([j][j+1]), `casimir_eigen_iff`, `finrank_eigenspace` ((2j+1)^2). Standard axioms, no sorry. Open: the block text, then the PR.


## 2026-12-22, backlog lane 2 (evening)

PR 17536 merged into main 2026-12-22T22:18Z (b2f27ad6ce). On main: `casimir_spinCoeff`, `casimir_eigen_iff` (OqSU2Casimir.lean), `haarState_star_mul_self_pos` (OqSU2PeterWeylStar.lean), the twisted orthogonality and the Hilbert basis (OqSU2PeterWeyl.lean, OqSU2PeterWeylL2.lean). The conjecture block became a proposition with a narrative proof. The case is SU_q(2), as in the title. Closed.
