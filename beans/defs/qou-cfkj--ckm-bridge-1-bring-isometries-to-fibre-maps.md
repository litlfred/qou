---
# qou-cfkj
$schema: bean/1.0.0
title: 'conj:ckm-hodge-dual-coupling bridge 1: a map from Bring isometries to maps of the fibre tau(V)'
status: completed
type: task
priority: normal
tags:
    - conjecture
    - result-completeness
    - sm-26
    - ckm
    - vacuum-algebra
created_at: 2026-12-18T21:15:00Z
updated_at: 2026-12-22T16:04:25Z
parent: qou-8lxd
---

Bridge 1 of conj:ckm-hodge-dual-coupling as restated over the rank-two vacuum algebra Vac(V) (owner card 2026-12-18 20:56:57Z, card cmsg_01CLiYvjTLE97k3bqmy2GDQMPNPUr9rhiJxgipmn4ugEPF, verbatim option "Restate over the vacuum ring"). The premise is Lean class `QOU.StandardModel.CkmCyclicSelectionRuleTexture.VacuumMirrorCouplingPremise`: the down->up coupling X is holomorphic on tau(V) and X^T E_s X = mu E_s^T. The corpus derives that the weak-strand swap (34), paired with the orientation reversal c, is an orientation-reversing isometry of Bring's surface (`weak_swap_is_orientation_paired`), but no functor sends isometries of Bring to maps of tau(V). Audit docs/audits/2026-12-18-sm-conditional-ckm.md §6f-§6h.

## Done when

A map from Aut^±(Bring) (or the relevant subgroup) to maps of tau(V) is constructed under which the orientation reversal goes to a map carrying Vac(V) onto its opposite, and the down->up coupling is shown to be the image of ((34),c) (narrative + Lean, no proof holes); or a no-go is proved; or the owner retires the bridge.


## 2026-12-20 — claimed; candidate no-go for the multiplicity-plane route (EW lane drain)
Uses the bridge-2 decomposition recorded on qou-89sw: H¹(B;R) ≅ 4' ⊗ M, M the multiplicity plane, Aut^±(B) = S5 × ⟨c⟩ (Riera–Rodríguez), c commuting with S5.
- S5 acts on the 4' factor only (Schur), so every holomorphic isometry acts on M as the identity, and every antiholomorphic one (g·c) acts on M as σ = c*|_M. The isometry group's image in GL(M) is {1, σ}.
- The premise needs X with XJ = JX (holomorphic) and σXσ = −X (orientation_odd in OrientationOddFlipPremise). 1: σ·1·σ = 1 ≠ −1. σ: σσσ = σ ≠ −σ, and σ anticommutes with J so is not holomorphic either (2 regular). So **no isometry of Bring, acting through H¹, gives the up/down flip on M**; in particular ((34), c) acts on M as σ.
- The weak-strand swap (34) acts on the 4' factor (the C5 lines, sign −1 on the coupling line, PR 15808), not on M. So the isometry data lives in the 4' factor and the coupling X lives in M; holomorphic + orientation-odd forces X = rJ (holomorphic_definite_cp_parity), the Hodge star itself, a Kähler datum rather than an isometry image. This points bridge 1 back at qou-jyhx (why the up/down coupling is J).
Narrowed open question: either a functor to maps of τ(V) that does not factor through H¹ (none known), or restate bridge 1 as "X = rJ" and drop the isometry-image wording. Lean for the no-go is a few PlaneEndo lines (images {1,σ} not orientation-odd); content change needs an owner card.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22T16:04:25Z ("Complete the Standard Model and isotope results", round-5 lane F5)
Done by the "or a no-go is proved" branch of this bean's condition. PR #17140 is on main: remark ckm-bridge-one-no-go, Lean `isometry_images_not_orientation_odd`, `holomorphic_orientation_reversing_eq_multJ`, `gauge_fixing_vacForm_diagonal`, `jet_zero_orientation_vacuous`. Scope: isometries acting through H^1. The remaining question, why the coupling is J, is qou-jyhx.
