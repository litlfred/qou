/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningWronskian.AbsLeWr

set_option autoImplicit false

/-!
# Stability by the Wronskian: `wr_step`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate

noncomputable section

/-- one step of the comparison of a real solution `u` with a complex approximate solution `v` -/
theorem wr_step {u₀ u₁ u₂ a κ σ ω M : ℝ} {v₀ v₁ v₂ : ℂ} (hu : |u₂ + u₀ - 2 * a * u₁| ≤ κ * (|u₀| + |u₁| + |u₂|))
    (hv : ‖v₂ + v₀ - 2 * a * v₁‖ ≤ σ) (k0 : 0 ≤ κ) (hκ : κ ≤ 1 / 2) (ha : |a| ≤ 2) (hω : 0 < ω) (hW : ω ≤ ‖wr (conj v₁) (conj v₂) v₁ v₂‖)
    (h1 : ‖v₁‖ ≤ M) (h2 : ‖v₂‖ ≤ M) :
    ‖wr u₀ u₁ v₀ v₁ - wr u₁ u₂ v₁ v₂‖ ≤ (40 * κ * M ^ 2 + 2 * M * σ) / ω * ‖wr u₁ u₂ v₁ v₂‖ := by
  set c := wr u₁ u₂ v₁ v₂ with hc
  have M0 := (norm_nonneg _).trans h1
  have b1 : |u₁| ≤ 2 * M * ‖wr u₁ u₂ v₁ v₂‖ / ω := abs_le_wr hω hW h1 (MathlibExt.mul_discreteWronskian_left (conj_ofReal u₁) (conj_ofReal u₂) v₁ v₂)
  have b2 : |u₂| ≤ 2 * M * ‖wr u₁ u₂ v₁ v₂‖ / ω := abs_le_wr hω hW h2 (MathlibExt.mul_discreteWronskian_right (conj_ofReal u₁) (conj_ofReal u₂) v₁ v₂)
  rw [← hc] at b1 b2
  set B := 2 * M * ‖c‖ / ω with hB
  have B0 : 0 ≤ B := (abs_nonneg _).trans b1
  have b0 : |u₀| ≤ 16 * B := by
    have t : |u₀| ≤ |u₂ + u₀ - 2 * a * u₁| + |u₂| + |2 * a * u₁| := by
      have e : u₀ = (u₂ + u₀ - 2 * a * u₁) - u₂ + 2 * a * u₁ := by ring
      calc |u₀| = |(u₂ + u₀ - 2 * a * u₁) - u₂ + 2 * a * u₁| := by rw [← e]
        _ ≤ _ := (abs_add_le _ _).trans (add_le_add_right (abs_sub _ _) _)
    have t2 : |2 * a * u₁| ≤ 4 * B := by
      rw [abs_mul, abs_mul, abs_two]
      have := mul_le_mul ha b1 (abs_nonneg _) (by norm_num)
      linarith
    have := mul_le_mul_of_nonneg_right hκ (by positivity : 0 ≤ |u₀| + |u₁| + |u₂|)
    linarith
  have r : |u₂ + u₀ - 2 * a * u₁| ≤ κ * (18 * B) := hu.trans (mul_le_mul_of_nonneg_left (by linarith) k0)
  have e : wr u₀ u₁ v₀ v₁ - c = u₁ * (v₂ + v₀ - 2 * a * v₁) - (u₂ + u₀ - 2 * a * u₁ : ℝ) * v₁ := by
    rw [hc]; simp only [wr, MathlibExt.discreteWronskian]; push_cast; ring
  rw [e]
  refine (norm_sub_le _ _).trans ?_
  rw [norm_mul, norm_mul, norm_real, norm_real, Real.norm_eq_abs, Real.norm_eq_abs]
  have q1 := mul_le_mul b1 hv (norm_nonneg _) B0
  have q2 := mul_le_mul r h1 (norm_nonneg _) (by positivity)
  have : (40 * κ * M ^ 2 + 2 * M * σ) / ω * ‖c‖ = B * σ + κ * (20 * B) * M := by rw [hB]; ring
  rw [this]
  have : 0 ≤ κ * B * M := by positivity
  linarith

end

end QOU.TaylorWoodward.TurningPoint
