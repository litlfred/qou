import QOU.Transcendental.MathlibExt.StateAxis.SlopeDeriv
import Mathlib.Analysis.Convex.Deriv

/-!
# The exponent is convex along the other diagonal

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 arc_convex
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

/-- **Convexity along a diagonal**: if `Im V² · sin(π Re z) ≤ 0` on the segment `z₀ + sV`, `0 ≤ s ≤ L`, then `upper` is at most the larger
of its values at the two end points. -/
theorem arc_convex (A : ℕ) (m : ℝ) {z₀ V : ℂ} {L : ℝ} (hV : (V ^ 2).re = 0)
    (h : ∀ s : ℝ, 0 ≤ s → s ≤ L → 0 < (z₀ + s * V).im ∧ (V ^ 2).im * Real.sin (Real.pi * (z₀ + s * V).re) ≤ 0) {s : ℝ}
    (s0 : 0 ≤ s) (s1 : s ≤ L) : upper A m (z₀ + s * V) ≤ max (upper A m z₀) (upper A m (z₀ + L * V)) := by
  obtain ⟨f', hf'⟩ : ∃ f' : ℝ → ℝ, f' = fun s : ℝ => (V * upperDer A m (z₀ + s * V)).re := ⟨_, rfl⟩
  have d1 : ∀ s : ℝ, 0 ≤ s → s ≤ L → HasDerivAt (fun s : ℝ => upper A m (z₀ + s * V)) (f' s) s := fun s s0 s1 => by
    rw [hf']; exact (hasDerivAt_upper A m).1 (h s s0 s1).1
  have d2 : ∀ s : ℝ, 0 ≤ s → s ≤ L → ∃ c, 0 ≤ c ∧ HasDerivAt f' c s := fun s s0 s1 => by
    obtain ⟨y, x⟩ := h s s0 s1
    obtain ⟨κ, k0, d⟩ := slope_deriv A m hV y
    exact ⟨_, neg_nonneg.2 (mul_nonpos_of_nonneg_of_nonpos k0.le x), hf' ▸ d⟩
  choose! c hc using d2
  have mono : MonotoneOn f' (Icc 0 L) := monotoneOn_of_hasDerivWithinAt_nonneg (convex_Icc 0 L)
    (fun x hx => (hc x hx.1 hx.2).2.continuousAt.continuousWithinAt)
    (fun x hx => (hc x (interior_subset hx).1 (interior_subset hx).2).2.hasDerivWithinAt)
    (fun x hx => (hc x (interior_subset hx).1 (interior_subset hx).2).1)
  have cv : ConvexOn ℝ (Icc 0 L) fun s : ℝ => upper A m (z₀ + s * V) := by
    refine MonotoneOn.convexOn_of_deriv (convex_Icc 0 L) (fun x hx => (d1 x hx.1 hx.2).continuousAt.continuousWithinAt)
      (fun x hx => (d1 x (interior_subset hx).1 (interior_subset hx).2).differentiableAt.differentiableWithinAt) fun x hx y hy xy => ?_
    rw [(d1 x (interior_subset hx).1 (interior_subset hx).2).deriv, (d1 y (interior_subset hy).1 (interior_subset hy).2).deriv]
    exact mono (interior_subset hx) (interior_subset hy) xy
  have := cv.le_max_of_mem_Icc ⟨le_rfl, s0.trans s1⟩ ⟨s0.trans s1, le_rfl⟩ ⟨s0, s1⟩
  simpa using this

end Complex.StateAxis
