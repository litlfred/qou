import Mathlib.Analysis.Complex.Basic

/-!
# A bound for the bilinear expression

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 bilinear_le
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology

/-- A bound for the bilinear expression from bounds for its six factors. -/
theorem bilinear_le {s V W E : ℝ} (s1 : 1 ≤ s) (V0 : 0 ≤ V) (W1 : W ≤ 608 * E * s ^ 5) (E0 : 0 ≤ E)
    {τ T x₀ x₁ x₂ z₀ z₁ z₂ : ℂ} (tn : ‖τ‖ ≤ 1) (ti : ‖T‖ ≤ s) (a0 : ‖x₀‖ ≤ W) (a1 : ‖x₁‖ ≤ 15 * s ^ 2 * W)
    (a2 : ‖x₂‖ ≤ 300 * s ^ 4 * W) (b0 : ‖z₀‖ ≤ V) (b1 : ‖z₁‖ ≤ 15 * V) (b2 : ‖z₂‖ ≤ 300 * V) :
    ‖τ * x₂ * z₀ - 2 * x₁ * z₁ + T * x₀ * z₂‖ / 2 ≤ 300 * V * 608 * 2 * s ^ 10 * E := by
  have W0 : 0 ≤ W := (norm_nonneg _).trans a0
  have h1 : ‖τ * x₂ * z₀‖ ≤ 1 * (300 * s ^ 4 * W) * V := by
    rw [norm_mul, norm_mul]; gcongr
  have h2 : ‖2 * x₁ * z₁‖ ≤ 2 * (15 * s ^ 2 * W) * (15 * V) := by
    rw [norm_mul, norm_mul, Complex.norm_ofNat]; gcongr
  have h3 : ‖T * x₀ * z₂‖ ≤ s * W * (300 * V) := by
    rw [norm_mul, norm_mul]; gcongr
  have k := (norm_add_le (τ * x₂ * z₀ - 2 * x₁ * z₁) (T * x₀ * z₂)).trans (add_le_add (norm_sub_le _ _) le_rfl)
  have c1 : s ^ 2 ≤ s ^ 4 := pow_le_pow_right₀ s1 (by norm_num)
  have c2 : s ≤ s ^ 4 := le_self_pow₀ s1 (by norm_num)
  have c3 : s ^ 9 ≤ s ^ 10 := pow_le_pow_right₀ s1 (by norm_num)
  calc _ ≤ (1 * (300 * s ^ 4 * W) * V + 2 * (15 * s ^ 2 * W) * (15 * V) + s * W * (300 * V)) / 2 :=
        div_le_div_of_nonneg_right (k.trans (add_le_add (add_le_add h1 h2) h3)) zero_le_two
    _ = (150 * s ^ 4 + 225 * s ^ 2 + 150 * s) * (W * V) := by ring
    _ ≤ (150 * s ^ 4 + 225 * s ^ 4 + 150 * s ^ 4) * (608 * E * s ^ 5 * V) := by gcongr
    _ = 525 * 608 * V * E * s ^ 9 := by ring
    _ ≤ 600 * 608 * V * E * s ^ 10 := by gcongr; norm_num
    _ = _ := by ring

end QOU.QCalculus.FiveTwoResurgence
