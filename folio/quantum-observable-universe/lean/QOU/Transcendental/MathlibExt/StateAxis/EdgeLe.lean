import QOU.Transcendental.MathlibExt.StateAxis.ArcConvex
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# The exponent on the two short edges

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 edge_le
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

/-- **On the edges from `r + s₀(±1 − i)` to `r ± 2s₀`**, where `r = −1 + ic`, the exponent is at most the larger of its values at the ends. -/
theorem edge_le {c s₀ : ℝ} (s0 : 0 < s₀) (s1 : s₀ < c) (s2 : s₀ ≤ 1 / 4) {u : ℝ} (hu : u ∈ Icc 0 s₀) :
    upper 2 (-1) (-1 + c * I + s₀ * (1 - I) + u * (1 + I)) ≤
        max (upper 2 (-1) (-1 + c * I + s₀ * (1 - I))) (upper 2 (-1) (-1 + c * I + ((2 * s₀ : ℝ) : ℂ))) ∧
      upper 2 (-1) (-1 + c * I + s₀ * (-1 - I) + u * (-1 + I)) ≤
        max (upper 2 (-1) (-1 + c * I + s₀ * (-1 - I))) (upper 2 (-1) (-1 + c * I + ((-(2 * s₀) : ℝ) : ℂ))) := by
  have pi := Real.pi_pos
  have q : ∀ v : ℝ, 0 ≤ v → v ≤ 1 / 2 → 0 ≤ Real.sin (Real.pi * v) := fun v h1 h2 =>
    Real.sin_nonneg_of_nonneg_of_le_pi (by positivity) (by nlinarith)
  constructor
  · have := arc_convex 2 (-1) (z₀ := -1 + c * I + s₀ * (1 - I)) (V := 1 + I) (L := s₀)
      (by rw [show (1 + I) ^ 2 = 2 * I by linear_combination I_sq]; simp) (fun s h1 h2 => by
        have re : (-1 + c * I + s₀ * (1 - I) + s * (1 + I)).re = -1 + (s₀ + s) := by simp; ring
        have im : (-1 + c * I + s₀ * (1 - I) + s * (1 + I)).im = c - s₀ + s := by simp; ring
        rw [re, im, show (1 + I) ^ 2 = 2 * I by linear_combination I_sq,
          show Real.pi * (-1 + (s₀ + s)) = Real.pi * (s₀ + s) - Real.pi by ring, Real.sin_sub_pi]
        have := q (s₀ + s) (by linarith) (by linarith)
        refine ⟨by linarith, ?_⟩
        simp; linarith) hu.1 hu.2
    rwa [show -1 + c * I + s₀ * (1 - I) + s₀ * (1 + I) = -1 + c * I + ((2 * s₀ : ℝ) : ℂ) by push_cast; ring] at this
  · have := arc_convex 2 (-1) (z₀ := -1 + c * I + s₀ * (-1 - I)) (V := -1 + I) (L := s₀)
      (by rw [show (-1 + I) ^ 2 = -2 * I by linear_combination I_sq]; simp) (fun s h1 h2 => by
        have re : (-1 + c * I + s₀ * (-1 - I) + s * (-1 + I)).re = -1 - (s₀ + s) := by simp; ring
        have im : (-1 + c * I + s₀ * (-1 - I) + s * (-1 + I)).im = c - s₀ + s := by simp; ring
        rw [re, im, show (-1 + I) ^ 2 = -2 * I by linear_combination I_sq,
          show Real.pi * (-1 - (s₀ + s)) = -(Real.pi * (s₀ + s) + Real.pi) by ring, Real.sin_neg, Real.sin_add_pi, neg_neg]
        have := q (s₀ + s) (by linarith) (by linarith)
        refine ⟨by linarith, ?_⟩
        simp; linarith) hu.1 hu.2
    rwa [show -1 + c * I + s₀ * (-1 - I) + s₀ * (-1 + I) = -1 + c * I + ((-(2 * s₀) : ℝ) : ℂ) by push_cast; ring] at this

end Complex.StateAxis
