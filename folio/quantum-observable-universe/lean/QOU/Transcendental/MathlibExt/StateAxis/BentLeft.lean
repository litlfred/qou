import QOU.Transcendental.MathlibExt.StateAxis.ArcMax
import QOU.Transcendental.MathlibExt.StateAxis.SlopeEq
import QOU.Transcendental.MathlibExt.StateAxis.SlopeTail
import QOU.Transcendental.MathlibExt.StateAxis.ReLogLe
import Mathlib.Analysis.Real.Pi.Bounds
import QOU.Transcendental.MathlibExt.StateAxis.BentLeftSlope

/-!
# The upper half of the bent path

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 bent_left
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

/-- **From the saddle `r = −1 + ic` down to `z₁ = −5/4 + i(c − 1/4)`, and from there to the upper left**, for the knot `5₂` at
`ζ = −1/b`: beyond a point near `r` the exponent is at most its value at this point, and it decays linearly. -/
theorem bent_left {c : ℝ} (c0 : 0.257 < c) (c1 : c < 0.2745) (crit : upperDer 2 (-1) (-1 + c * I) = 0) {s₀ : ℝ} (h0 : 0 ≤ s₀)
    (h1 : s₀ ≤ 1 / 4) {s : ℝ} (hs : 0 ≤ s) :
    (s₀ ≤ s → s ≤ 1 / 4 → upper 2 (-1) (-1 + c * I + s * (-1 - I)) ≤ upper 2 (-1) (-1 + c * I + s₀ * (-1 - I))) ∧
    upper 2 (-1) (-1 + c * I + ((1 / 4 : ℝ) : ℂ) * (-1 - I) + s * (-1 + I)) ≤
      upper 2 (-1) (-1 + c * I + s₀ * (-1 - I)) - 1 / 20 * s := by
  have pi := Real.pi_pos
  have pi1 := Real.pi_gt_d2
  have V2 : (-1 - I) ^ 2 = 2 * I := by linear_combination I_sq
  have side : ∀ s : ℝ, 0 ≤ s → s ≤ 1 / 4 → 0 < (-1 + c * I + s * (-1 - I)).im ∧
      0 ≤ ((-1 - I) ^ 2).im * Real.sin (Real.pi * (-1 + c * I + s * (-1 - I)).re) := fun s s0 s1 => by
      have re : (-1 + c * I + s * (-1 - I)).re = -1 - s := by simp; ring
      have im : (-1 + c * I + s * (-1 - I)).im = c - s := by simp; ring
      rw [im, re, V2]
      refine ⟨by linarith, ?_⟩
      have : Real.sin (Real.pi * (-1 - s)) = Real.sin (Real.pi * s) := by
        rw [show Real.pi * (-1 - s) = -(Real.pi * s + Real.pi) by ring, Real.sin_neg, Real.sin_add_pi, neg_neg]
      rw [this]
      have p := Real.sin_nonneg_of_nonneg_of_le_pi (x := Real.pi * s) (by positivity) (by nlinarith)
      simp; linarith
  have first : ∀ s : ℝ, s₀ ≤ s → s ≤ 1 / 4 → upper 2 (-1) (-1 + c * I + s * (-1 - I)) ≤ upper 2 (-1) (-1 + c * I + s₀ * (-1 - I)) :=
    fun s s0 s1 => by
      have mv : ∀ u : ℝ, -1 + c * I + s₀ * (-1 - I) + u * (-1 - I) = -1 + c * I + ((s₀ + u : ℝ) : ℂ) * (-1 - I) := fun u => by
        push_cast; ring
      have := (arc_max 2 (-1) (V := -1 - I) (z₀ := -1 + c * I + s₀ * (-1 - I)) (L := 1 / 4 - s₀) (by rw [V2]; simp)
        (arc_max 2 (-1) (V := -1 - I) (L := 1 / 4) (by rw [V2]; simp) (by rw [crit]; simp) side h0 h1).1
        (fun u u0 u1 => by rw [mv]; exact side _ (by linarith) (by linarith)) (s := s - s₀) (by linarith) (by linarith)).2
      rwa [mv, add_sub_cancel] at this
  refine ⟨first s, ?_⟩
  obtain ⟨z₁, hz⟩ : ∃ z₁, z₁ = -1 + c * I + ((1 / 4 : ℝ) : ℂ) * (-1 - I) := ⟨_, rfl⟩
  have F := first (1 / 4) h1 le_rfl
  rw [← hz] at F ⊢
  have re : ∀ s : ℝ, (z₁ + s * (-1 + I)).re = -(5 / 4) - s := fun s => by rw [hz]; simp; ring
  have im : ∀ s : ℝ, (z₁ + s * (-1 + I)).im = c - 1 / 4 + s := fun s => by rw [hz]; simp; ring
  have slope : ∀ s : ℝ, 0 ≤ s → ((-1 + I) * upperDer 2 (-1) (z₁ + s * (-1 + I))).re ≤ -(1 / 20) := fun s s0 => by
    rw [hz]; exact bent_left_slope c0 c1 s0
  have g := (convex_Icc (0 : ℝ) s).image_sub_le_mul_sub_of_deriv_le
    (f := fun s : ℝ => upper 2 (-1) (z₁ + s * (-1 + I))) (C := -(1 / 20))
    (fun x hx => ((hasDerivAt_upper 2 (-1)).1 (by rw [im]; linarith [hx.1])).continuousAt.continuousWithinAt)
    (fun x hx => ((hasDerivAt_upper 2 (-1)).1
      (by rw [im]; linarith [(interior_subset hx).1])).differentiableAt.differentiableWithinAt)
    (fun x hx => by
      rw [((hasDerivAt_upper 2 (-1)).1 (by rw [im]; linarith [(interior_subset hx).1])).deriv]
      exact slope x (interior_subset hx).1)
    0 ⟨le_rfl, hs⟩ s ⟨hs, le_rfl⟩ hs
  simp only [ofReal_zero, zero_mul, add_zero] at g
  linarith

end Complex.StateAxis
