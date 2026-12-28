import QOU.Transcendental.MassTheory.CrewPartialTheta.HalfPlane

/-!
# Resurgence of partial theta series: the functions of the source: `four_ggen`

A step of `Source`.

Archimedean step: T2 four_ggen
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum MathlibExt.PartialTheta
open scoped Real

namespace QOU.MassTheory.CrewPartialTheta

/-- The function `f̃` of the source. -/
noncomputable def ftilde (M k₁ k₂ : ℕ) (l : ℤ) : ℂ :=
  (-1) ^ l * sin ((k₂ - k₁) * l * π / M) * sin ((M - k₁ - k₂) * l * π / M)

end QOU.MassTheory.CrewPartialTheta

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum MathlibExt.PartialTheta
open scoped Real

namespace QOU.MassTheory.CrewPartialTheta

variable {M k₁ k₂ : ℕ} {c : ℝ}

/-- The cosine transform of `f` is `-4 c f̃`. -/
theorem four_ggen (h0 : 0 < k₁) (h1 : k₁ < k₂) (h2 : 2 * k₂ < M) (l : ℤ) :
    four M (ggen M k₁ k₂ c) l = -4 * c * ftilde M k₁ k₂ l := by
  have hM : (M : ℂ) ≠ 0 := by
    have : M ≠ 0 := by omega
    exact_mod_cast this
  have hr : ∀ k : ℕ, k ≤ M → cos (2 * π * (M - k : ℕ) * l / M) = cos (2 * π * k * l / M) :=
    fun k hk => by
      rw [Nat.cast_sub hk, show (2 * π * (M - k) * l / M : ℂ) = l * (2 * π) - 2 * π * k * l / M by
        field_simp, cos_int_mul_two_pi_sub]
  rw [four, sum_ggen h0 h1 h2 fun m => cos (2 * π * m * l / M), hr _ (by omega), hr _ (by omega)]
  have e0 : cos (l * π) = (-1) ^ l := by
    have := congrArg (fun x : ℝ => (x : ℂ)) (Real.cos_int_mul_pi_sub 0 l)
    rw [sub_zero, Real.cos_zero, mul_one] at this
    push_cast at this; exact this
  have e1 : sin ((M - k₁ - k₂) * l * π / M) = -((-1) ^ l * sin ((k₁ + k₂) * l * π / M)) := by
    rw [show ((M - k₁ - k₂) * l * π / M : ℂ) = l * π - (k₁ + k₂) * l * π / M by field_simp; ring,
      sin_sub, sin_int_mul_pi, e0]; ring
  have e2 : ((-1 : ℂ) ^ l) * (-1) ^ l = 1 := by rw [← mul_zpow]; norm_num
  have e3 := cos_sub_cos (2 * π * k₁ * l / M) (2 * π * k₂ * l / M)
  rw [show ((2 * π * k₁ * l / M + 2 * π * k₂ * l / M) / 2 : ℂ) = (k₁ + k₂) * l * π / M by ring,
    show ((2 * π * k₁ * l / M - 2 * π * k₂ * l / M) / 2 : ℂ) = -((k₂ - k₁) * l * π / M) by ring,
    sin_neg] at e3
  rw [ftilde, e1]
  linear_combination (2 * c) * e3 - 4 * c * sin ((k₂ - k₁) * l * π / M) *
    sin ((k₁ + k₂) * l * π / M) * e2

end QOU.MassTheory.CrewPartialTheta
