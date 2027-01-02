import QOU.Transcendental.QCalculus.FigureEightResurgence.KernelLe

/-!
# The two double poles cancel

One step of the chain in `FigureEightResurgence.lean`.

`1 − uv ≤ (1 − u) + (1 − v)` for `u, v ∈ [0, 1]`, and `kernel_le` for each.

Archimedean step: T2 cancel_bound
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- The difference of the two double poles is integrable. -/
theorem cancel_bound {τ s : ℝ} (hτ : 0 < τ) (hs : 0 < s) :
    0 ≤ (1 - (τ * s) / Real.sinh (τ * s) * (s / Real.sinh s)) / (τ * s ^ 2) ∧
      (1 - (τ * s) / Real.sinh (τ * s) * (s / Real.sinh s)) / (τ * s ^ 2) ≤
        1 / τ * (2 * max (τ ^ 2) 1 + 2) * (1 + s ^ 2)⁻¹ := by
  have hτs : 0 < τ * s := by positivity
  have S := Real.sinh_pos_iff.2 hs
  have T := Real.sinh_pos_iff.2 hτs
  obtain ⟨a1, a2⟩ := kernel_le hs
  obtain ⟨b1, b2⟩ := kernel_le hτs
  obtain ⟨a3, -⟩ := one_sub_div_sinh hs
  obtain ⟨b3, -⟩ := one_sub_div_sinh hτs
  have v0 : 0 ≤ s / Real.sinh s := by positivity
  have u0 : 0 ≤ τ * s / Real.sinh (τ * s) := by positivity
  generalize τ * s / Real.sinh (τ * s) = u at *
  generalize s / Real.sinh s = v at *
  have uv0 : 0 ≤ 1 - u * v := by nlinarith
  have uv1 : 1 - u * v ≤ (1 - u) + (1 - v) := by nlinarith
  have m1 : (1 + (τ * s) ^ 2)⁻¹ * τ ^ 2 ≤ max (τ ^ 2) 1 * (1 + s ^ 2)⁻¹ := by
    rw [inv_mul_eq_div, ← div_eq_mul_inv, div_le_div_iff₀ (by positivity) (by positivity)]
    have h1 := le_max_left (τ ^ 2) 1
    have h2 := le_max_right (τ ^ 2) 1
    calc _ = τ ^ 2 + 1 * (τ * s) ^ 2 := by ring
      _ ≤ max (τ ^ 2) 1 + max (τ ^ 2) 1 * (τ * s) ^ 2 := by gcongr
      _ = _ := by ring
  refine ⟨div_nonneg uv0 (by positivity), ?_⟩
  calc _ ≤ ((1 - u) + (1 - v)) / (τ * s ^ 2) := by gcongr
    _ = 1 / τ * ((1 - u) / (τ * s) ^ 2 * τ ^ 2 + (1 - v) / s ^ 2) := by field_simp
    _ ≤ 1 / τ * (2 * (1 + (τ * s) ^ 2)⁻¹ * τ ^ 2 + 2 * (1 + s ^ 2)⁻¹) := by gcongr
    _ = 1 / τ * (2 * ((1 + (τ * s) ^ 2)⁻¹ * τ ^ 2) + 2 * (1 + s ^ 2)⁻¹) := by ring
    _ ≤ 1 / τ * (2 * (max (τ ^ 2) 1 * (1 + s ^ 2)⁻¹) + 2 * (1 + s ^ 2)⁻¹) := by gcongr
    _ = _ := by ring

end QOU.QCalculus.FigureEightResurgence
