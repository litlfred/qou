---
# qou-tcl1
$schema: bean/1.0.0
title: 'G1: EM rank-1 term of m_n − m_p with its own scale'
status: todo
type: task
priority: high
tags:
    - compute-accuracy
    - term-completeness
created_at: 2026-11-27T20:25:00Z
updated_at: 2026-12-22T17:22:39Z
parent: qou-tcl0
---

Mass facade covers braid + flavour rank-1 on the nucleon block, misses (em, T=1/2, r=1) (Lean massFacade_misses_em). #9654: one map E for flavour and EM forces ratio 85.8, rejected; the ledger says the two rank-1 entries are independent reduced matrix elements (nucleon_rank_one_entries), so EM needs its own derived scale. Coordinate with the neutron-proton split thread.

## 2026-12-03 — shared cell length (PR #10962, issue #10960)
Criterion N: sector normalisation (q=1 limit −1/3); [2]^3 row (E07 −0.757) fails. H-cell (Lean SharedCellCoulomb, no instance): EM(n−p)/ΔE_C(3He−3H) = −3^(1/3)/3, c-free. Arms −0.456 / −0.398 MeV; c-free × measured split −0.367 MeV, short of −0.58..−1.30. Scope (a). Open: strand self-energy, magnetic term. Audit docs/audits/2026-12-03-np-em-shared-cell-length.md.


## 2026-12-03 — EM energy unit length class (PR #11060, issue #11059)
The pion length class λ̄_π in α·ħc/(c·λ̄) is not forced by the word. GAP 1(a) of the 2026-07-13 audit predates the Hopf electron: Δ = σ₀σ₁σ₀ is a cyclic rotation of σ₀²σ₁ (Markov stabilisation of π⁺ = σ₀²); exact D traces equal q³(q⁴+1)/(q²+1)². Fork {m_e, m_π} closed only by data (m_e arm ×270 off). Surviving route: module (colour) data, a reading. Lean trace_aba_eq_aab / aba_isConj_aab. Scope (a). Audit docs/audits/2026-12-03-em-energy-unit-scale-class.md.


## 2026-12-03 — EM energy unit and magnetic sign (PR #11056, issue #11053)
The EM unit is not open: α·m_π (nucleus) and α·m_N (#10923) are one unit, since only α·ħc⟨1/r⟩ is physical; the open number is the cell c (ruled q₀², Conditional). H-cell at c=q₀²: Coulomb EM(n−p) = −0.3700 MeV. Magnetic term EXCLUDED as a source of missing EM (scope b, sign): same −1/3 charge-spin factor but the opposite operator sign, so it raises m_n−m_p (Lean NucleonEMMagneticSign.magnetic_opposes_coulomb, sorry-free). Arm (Gaussian, m_N/3): +0.0101 MeV, total −0.3599. Left: self-energy r ≥ 0.58, or H-cell wrong. Audit docs/audits/2026-12-03-np-em-unit-and-magnetic-sign.md.


## 2026-12-05 — weak-current loop is a unit change (PR #11758, issue #11757)
Preregistered test: the loop J = Δ(E)Δ(F) (not a function of V³, so outside the #11717 sector no-go) gives 1.912 MeV per state at q₀, near strong targets 1.66–1.87, but loopUnnorm = (tr J/3)·unital state and the state sits in the no-go window [0.9474, 0.9502]. So the ×2 is a unit rescaling, excluded by the per-state premise (#11699); it is axial (g_A), while the strong shift is the scalar charge g_S ≈ 1 (= per-state C1, t/3 = 0.998). Scope (a). Lean QOU/Nuclear/NPCurrentLoopUnit.lean. EM side: unit is one unit (#11056), length is CAL-3 (#11717); only the cell c stays open (owner: two arms). Audit docs/audits/2026-12-05-np-current-loop-is-a-unit-change.md.

## 2026-12-19 claimed by SM-36 audit thread (PR 13817 branch). Reading main (PR 15667 n-p sign lock) and prior arms (#10962, #11056, #11060) before preregistering.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 what is missing (thread "Clear stalled milestone items, part 2")
Stays open. Missing: a derived cell length c for the electromagnetic rank-1 term, or a derived strand self-energy; both existing arms fall short of the required electromagnetic part.
