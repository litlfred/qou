/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.StandardModel.WeakDecayKMSPassivityAndCouplings

/-!
# Proof Witness for `prf:weak-kms-passivity-and-neutron-lifetime`

Packages the auxiliary algebraic identities and `ℚ` consistency witnesses used in
`prf:weak-kms-passivity-and-neutron-lifetime` with zero `ℝ` imports.
-/

set_option autoImplicit false

namespace QOU.PredictedSpectra

open QOU.StandardModel

/-- Auxiliary proof-step bundle for `prf:weak-kms-passivity-and-neutron-lifetime`. -/
theorem weak_kms_passivity_and_neutron_lifetime_proof_steps
    {R : Type*} [CommRing R] (qU : Rˣ)
    {F : Type*} [Field F] [CharZero F] (qF : Fˣ)
    (hq2 : qTwoUnit qF ≠ 0)
    (hden : cabibboCayleyDen (qTwoUnit qF) (hSkeinUnit qF) ≠ 0) :
    (4 * qThreeUnit qU - 3 * (qTwoUnit qU) ^ 2 = (hSkeinUnit qU) ^ 2 ∧
      cabibboCayleyDen (qTwoUnit qU) (hSkeinUnit qU) = 5 * (hSkeinUnit qU) ^ 2 + 4) ∧
    (gAZero qF = (5 / 3 : F) * (qThreeUnit qF / (qTwoUnit qF) ^ 2) ∧
      gAZero qF⁻¹ = gAZero qF ∧
      vUdSq qF * (1 + 4 * pColl qF) = 1) ∧
    (∃ (q : ℚˣ) (gANum gADen vUdSqVal vUsSqVal : ℚ),
      WeakAxialAndCabibboCayleyClass ℚ q gANum gADen vUdSqVal vUsSqVal) := by
  exact ⟨⟨four_qThreeUnit_sub_three_qTwoUnit_sq qU,
      cabibboCayleyDen_eq_five_hSkein_sq_add_four qU⟩,
    ⟨by simpa [Ring.inverse_eq_inv', div_eq_mul_inv] using
        gAZero_eq_five_thirds_qThree_div_qTwo_sq qF (isUnit_iff_ne_zero.mpr hq2),
      gAZero_inv_eq qF,
      (cabibbo_cayley_unitarity qF (isUnit_iff_ne_zero.mpr hden) (isUnit_iff_ne_zero.mpr hq2)).2.2⟩,
    trivialModelWeakAxialAndCabibbo⟩

end QOU.PredictedSpectra
