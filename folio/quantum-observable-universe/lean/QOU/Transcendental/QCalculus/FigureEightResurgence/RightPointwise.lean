import QOU.Transcendental.QCalculus.FigureEightResurgence.KernelLe
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds

/-!
# The exponent to the right of the middle line

One step of the chain in `FigureEightResurgence.lean`.

The main term is the volume integral. Replacing `sinh τs` by `τs` and `cos τs` by `1` costs a bounded
amount.

Archimedean step: T3 right_pointwise
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- The exponent to the right of the middle line, at one point `s`. -/
theorem right_pointwise {τ s x : ℝ} (hτ : 0 < τ) (hs : 0 < s) (hx0 : 0 ≤ x) (hx1 : x ≤ 1) :
    x / (τ * s ^ 2) - Real.sinh (x * s) * Real.cos (τ * s) / (s * Real.sinh (τ * s) * Real.sinh s) ≤
    1 / τ * ((x - Real.sinh (x * s) / Real.sinh s) / s ^ 2) + 6 * τ * (1 + (τ * s) ^ 2)⁻¹ := by
  have S := Real.sinh_pos_iff.2 hs
  have T := Real.sinh_pos_iff.2 (mul_pos hτ hs)
  have h3 : τ * s ≤ Real.sinh (τ * s) := Real.self_le_sinh_iff.2 (by positivity)
  obtain ⟨u, hu⟩ : ∃ u, u = Real.sinh (x * s) / Real.sinh s := ⟨_, rfl⟩
  have u0 : 0 ≤ u := hu ▸ div_nonneg (Real.sinh_nonneg_iff.2 (by positivity)) S.le
  have u1 : u ≤ 1 := by
    rw [hu, div_le_one S]; exact Real.sinh_le_sinh.2 (by nlinarith)
  obtain ⟨r, hr⟩ : ∃ r, r = τ * s := ⟨_, rfl⟩
  have r0 : 0 < r := hr ▸ mul_pos hτ hs
  have k := (kernel_le r0).2
  rw [← hr] at T h3
  have c : (1 - Real.cos r) / (r * Real.sinh r) ≤ 4 * (1 + r ^ 2)⁻¹ := by
    have c1 := Real.one_sub_sq_div_two_le_cos (x := r)
    have c2 := Real.neg_one_le_cos r
    calc _ ≤ (1 - Real.cos r) / (r * r) := by
          gcongr; linarith [Real.cos_le_one r]
      _ ≤ _ := by
          rw [← div_eq_mul_inv, div_le_div_iff₀ (by positivity) (by positivity)]
          rcases le_total r 1 with h | h
          · nlinarith [sq_nonneg r, mul_nonneg (sq_nonneg r) (sq_nonneg r), mul_pos r0 r0]
          · nlinarith [mul_pos r0 r0]
  have e : x / (τ * s ^ 2) - Real.sinh (x * s) * Real.cos (τ * s) / (s * Real.sinh (τ * s) * Real.sinh s) =
      1 / τ * ((x - u) / s ^ 2) + u * τ * ((1 - r / Real.sinh r) / r ^ 2 + (1 - Real.cos r) / (r * Real.sinh r)) := by
    rw [hu, ← hr]
    have : s = r / τ := by rw [hr]; field_simp
    have hS := S.ne'
    generalize Real.sinh s = σ at *
    generalize Real.sinh (x * s) = p
    subst this
    field_simp; ring
  rw [e, ← hu, ← hr]
  have p : 0 ≤ (1 + r ^ 2)⁻¹ := by positivity
  have : u * τ * ((1 - r / Real.sinh r) / r ^ 2 + (1 - Real.cos r) / (r * Real.sinh r)) ≤
      u * τ * (6 * (1 + r ^ 2)⁻¹) := by gcongr; linarith
  have : u * τ * (6 * (1 + r ^ 2)⁻¹) ≤ 1 * τ * (6 * (1 + r ^ 2)⁻¹) := by gcongr
  linarith

end QOU.QCalculus.FigureEightResurgence
