import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.DenBound

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 13 of 61: `den_bound_int`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 den_bound_int
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection

open Finset Filter Topology
open MathlibExt.QEulerSeries QOU.QCalculus.QPartialFractions
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_one qPochInf)
open QOU.Core.QGammaTower (cPoch)
open QOU.Core.QPochhammerThetaTerm (tri tri_sub_one)
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_ne_zero)
open QOU.QCalculus.GaroufalidisWheelerConnection (differentiable_e pochInf_eq_zero theta_diff
  theta_product theta_shift)
open QOU.QCalculus.GaroufalidisWheelerHypergeometric

variable {q : ℂ}

/-- `1/(1 − A q^s)` is bounded for `s ∈ ℤ`. -/
theorem den_bound_int (hq0 : q ≠ 0) (hq : ‖q‖ < 1) {A : ℂ} (hA0 : A ≠ 0) (hA : ∀ s : ℤ, 1 - A * q ^ s ≠ 0) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ s : ℤ, ‖(1 - A * q ^ s)⁻¹‖ ≤ C := by
  obtain ⟨C, h0, h1, h2⟩ := den_bound hq0 hq hA0 hA
  refine ⟨C, h0, fun s => ?_⟩
  rcases Int.eq_nat_or_neg s with ⟨n, rfl | rfl⟩
  · exact h1 n
  · exact (h2 n).trans (mul_le_of_le_one_right h0 (pow_le_one₀ (norm_nonneg _) hq.le))

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
