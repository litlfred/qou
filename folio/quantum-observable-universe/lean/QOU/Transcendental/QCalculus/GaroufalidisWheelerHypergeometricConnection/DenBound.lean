import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.InvOneSubBound

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 12 of 61: `den_bound`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 den_bound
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

/-- `|1/(1 − A q^s)|` is bounded, with decay as `s → −∞` -/
theorem den_bound (hq0 : q ≠ 0) (hq : ‖q‖ < 1) {A : ℂ} (hA0 : A ≠ 0) (hA : ∀ s : ℤ, 1 - A * q ^ s ≠ 0) :
    ∃ C : ℝ, 0 ≤ C ∧ (∀ n : ℕ, ‖(1 - A * q ^ (n : ℤ))⁻¹‖ ≤ C) ∧
      ∀ n : ℕ, ‖(1 - A * q ^ (-(n : ℤ)))⁻¹‖ ≤ C * ‖q‖ ^ n := by
  obtain ⟨C1, h1, hC1⟩ := inv_one_sub_bound (hq := hq) A 1 (fun m => by simpa using hA m)
  have h2 : Tendsto (fun n : ℕ => (q ^ n - A)⁻¹) atTop (𝓝 (0 - A)⁻¹) :=
    ((tendsto_pow_atTop_nhds_zero_of_norm_lt_one hq).sub_const A).inv₀ (by simpa using hA0)
  obtain ⟨C2, hC2⟩ := bounded_of_tendsto h2
  refine ⟨max C1 C2, h1.trans (le_max_left _ _), fun n => ?_, fun n => ?_⟩
  · have := hC1 n; rw [mul_one] at this; rw [zpow_natCast]; exact this.trans (le_max_left _ _)
  · have hn := pow_ne_zero n hq0
    have e : (1 - A * q ^ (-(n : ℤ)))⁻¹ = (q ^ n - A)⁻¹ * q ^ n := by
      rw [zpow_neg, zpow_natCast, show 1 - A * (q ^ n)⁻¹ = (q ^ n - A) * (q ^ n)⁻¹ by
        rw [sub_mul, mul_inv_cancel₀ hn], mul_inv, inv_inv]
    rw [e, norm_mul, norm_pow]
    exact mul_le_mul_of_nonneg_right ((hC2 n).trans (le_max_right _ _)) (by positivity)

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
