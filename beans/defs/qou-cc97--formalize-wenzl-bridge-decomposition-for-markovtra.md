---
# qou-cc97
$schema: bean/1.0.0
title: Formalize Wenzl-bridge decomposition for markovTrace_branching
status: completed
type: feature
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-21T18:18:23Z
updated_at: 2026-12-07T08:30:00Z
parent: qou-rtxm
---



## Round 56 Progress (lane-e667)
- **PR:** https://github.com/litlfred/qou/pull/8241 (`f5d60a0cc755a36459696dc679eebd3728acc344`)
- **Module:** `QOU.Foundations.SymplecticAtomicityWenzlSemisimplicity` (`folio/quantum-observable-universe/lean/QOU/Foundations/SymplecticAtomicityWenzlSemisimplicity.lean`), wired into `QOU.lean`.
- **Theorems:** `Hecke2Element.mul_assoc`, `hecke2_T_quad`, `hecke2_T_inv_rel`, `heckeActSym_T`, `heckeActAntisym_T`, `heckeAct_quadratic_on_decomp`, `heckeSymProj_idempotent`, `heckeAntisymProj_idempotent`, `heckeSymProj_orthog_antisymProj`, `heckeAntisymProj_orthog_symProj`, `heckeProj_completeness`, `heckeAct_spectral_decomp` — proving `H_2(q)` eigenvalue decomposition (`q` on `Sym^2`, `-q⁻¹` on `Λ^2`) and complete orthogonal idempotents over a `CommRing R`.
- **Status:** Kept at `in-progress` pending Merge Manager merge and full dependency verification.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-07 — Wenzl-weight audit (thread "Write the Markov trace as weighted characters", branch claude/project-thread-b83pp0)
The Markov trace as a Wenzl-weighted character sum is proved on main at every z: `SeminormalRep.ocneanuMarkovTraceEveryZ` (tr = wtraceW (ocneanuWeight q z)), uniqueness `eq_ocneanuWtrace_of_markov`, Wenzl lattice `ocneanuWeight_wenzlZ`, gl_d case `JimboGL.jimboTrace_eq_wenzl`. New on the branch (sorry-free, standard axioms, preregistered in docs/audits/2026-12-07-markov-row-weight-prereg.md): `RowColumnWeight.ocneanuWeight_row` [k]!·w_(k) = Π_{j<k}(1+zq[j]_{q²}), `ocneanuWeight_col` (z ↦ h−z), `wenzlWeight_row` (level d), and `CableSymmetriser.tr_symL_eq_rowWeight` tr(SymL 0 k) = [k+1]!·w_(k+1) on H_∞ at every z.
The Wenzl-bridge decomposition for `markovTrace_branching` is proved: `MarkovIdentificationInstance.markovTrace_branching_of_markovTrace` (convention D) and, at every z, the weighted-character form above. Completed.
