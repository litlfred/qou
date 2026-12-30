/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.StrongCPFluxPremise

set_option autoImplicit false

/-!
# Folio block Lean companion — `conj:per-generation-z5-charge`

The conjecture is the zero-instance class
`QOU.StandardModel.StrongCPFluxPremise.PerGenerationZ5ChargePremise`: one `ℤ/5` charge labels
each whole generation of `1 ⊕ 10 ⊕ 5̄`, and every charged-fermion frame generator (left and
right, up and down) is a spurion of one non-zero step. This file bundles what the class implies,
with the class as an explicit instance hypothesis, and the proved frame around it. No instance
is provided, no proof holes.

-- Ref: [grimus-joshipura-lavoura-tanimoto2004] abelian realisation of texture zeros
-- Ref: [leitner2026] conj:per-generation-z5-charge — content block
-/

namespace QOU.StandardModel.PerGenerationZ5ChargeBlock

open QOU.StandardModel.ComplexSkewCayleyJarlskog
open QOU.StandardModel.CkmCyclicSelectionRuleTexture
open QOU.StandardModel.StrongCPFluxPremise

/-- **If the per-generation charge premise holds**, all four charged-quark Cayley frames have
real `det(I + K)`, so they lie in `SU(3)`. -/
theorem conj_per_generation_z5_charge_consequences {R : Type*} [CommRing R]
    (q1 q2 q3 s : ZMod 5) (uL dL uR dR : R × R × R)
    (zuL zdL zuR zdR : CkmGauss R × CkmGauss R × CkmGauss R)
    [PerGenerationZ5ChargePremise q1 q2 q3 s uL dL uR dR zuL zdL zuR zdR] :
    (CkmMat3.det3 (CkmMat3.add CkmMat3.one3
      (skewGeneral3 uL.1 uL.2.1 uL.2.2 zuL.1 zuL.2.1 zuL.2.2))).im = 0 ∧
    (CkmMat3.det3 (CkmMat3.add CkmMat3.one3
      (skewGeneral3 dL.1 dL.2.1 dL.2.2 zdL.1 zdL.2.1 zdL.2.2))).im = 0 ∧
    (CkmMat3.det3 (CkmMat3.add CkmMat3.one3
      (skewGeneral3 uR.1 uR.2.1 uR.2.2 zuR.1 zuR.2.1 zuR.2.2))).im = 0 ∧
    (CkmMat3.det3 (CkmMat3.add CkmMat3.one3
      (skewGeneral3 dR.1 dR.2.1 dR.2.2 zdR.1 zdR.2.1 zdR.2.2))).im = 0 :=
  per_generation_premise_gives_real_frames q1 q2 q3 s uL dL uR dR zuL zdL zuR zdR

/-- **The proved frame around the premise (standard).** Negating charges preserves adjacency,
and linking-number charges are the three-plus-one charges. -/
theorem conj_per_generation_z5_charge_frame :
    (∀ s a b : ZMod 5, Adj s (-a) (-b) ↔ Adj s a b) ∧
    (∀ u : ZMod 5, u ≠ 0 →
      (u = 4 * (-u) ∧ 2 * u = 3 * (-u) ∧ 3 * u = 2 * (-u)) ∧
      Adj (-u) u (2 * u) ∧ Adj (-u) (2 * u) (3 * u) ∧ ¬ Adj (-u) u (3 * u)) :=
  ⟨fun s a b => adj_neg_iff s a b, linking_number_charges_are_three_plus_one⟩

end QOU.StandardModel.PerGenerationZ5ChargeBlock
