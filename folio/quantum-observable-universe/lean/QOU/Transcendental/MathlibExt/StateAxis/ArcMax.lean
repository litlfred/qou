import QOU.Transcendental.MathlibExt.StateAxis.HasDerivUpper
import QOU.Transcendental.MathlibExt.StateAxis.SlopeDeriv

/-!
# Concavity of the exponent along the two diagonals

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 arc_max
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

/-- **Concavity along a diagonal** above the real axis. If `V² = ±2i` and `Im V² · sin(π Re z) ≥ 0` on the segment
`z₀ + sV`, `0 ≤ s ≤ L`, and if the slope of `upper` at `z₀` is not positive, then the slope is not positive on the segment, and
`upper` is at most its value at `z₀`. -/
theorem arc_max (A : ℕ) (m : ℝ) {z₀ V : ℂ} {L : ℝ} (hV : (V ^ 2).re = 0) (h0 : (V * upperDer A m z₀).re ≤ 0)
    (h : ∀ s : ℝ, 0 ≤ s → s ≤ L → 0 < (z₀ + s * V).im ∧ 0 ≤ (V ^ 2).im * Real.sin (Real.pi * (z₀ + s * V).re)) {s : ℝ}
    (s0 : 0 ≤ s) (s1 : s ≤ L) :
    (V * upperDer A m (z₀ + s * V)).re ≤ 0 ∧ upper A m (z₀ + s * V) ≤ upper A m z₀ := by
  have pi := Real.pi_pos
  obtain ⟨f', hf'⟩ : ∃ f' : ℝ → ℝ, f' = fun s : ℝ => (V * upperDer A m (z₀ + s * V)).re := ⟨_, rfl⟩
  have d2 : ∀ s : ℝ, 0 ≤ s → s ≤ L → ∃ c ≤ 0, HasDerivAt f' c s := fun s s0 s1 => by
    obtain ⟨y, x⟩ := h s s0 s1
    obtain ⟨κ, k0, d⟩ := slope_deriv A m hV y
    exact ⟨_, neg_nonpos.2 (mul_nonneg k0.le x), hf' ▸ d⟩
  have slope : ∀ t : ℝ, 0 ≤ t → t ≤ L → f' t ≤ 0 := fun t t0 t1 => by
    choose! c hc using d2
    have a := antitoneOn_of_hasDerivWithinAt_nonpos (convex_Icc 0 t)
      (fun x hx => (hc x hx.1 (hx.2.trans t1)).2.continuousAt.continuousWithinAt)
      (fun x hx => (hc x (interior_subset hx).1 ((interior_subset hx).2.trans t1)).2.hasDerivWithinAt)
      (fun x hx => (hc x (interior_subset hx).1 ((interior_subset hx).2.trans t1)).1) ⟨le_rfl, t0⟩ ⟨t0, le_rfl⟩ t0
    refine a.trans ?_
    rw [hf']; simpa using h0
  refine ⟨by have := slope s s0 s1; rwa [hf'] at this, ?_⟩
  have a := antitoneOn_of_hasDerivWithinAt_nonpos (convex_Icc 0 s) (f := fun s : ℝ => upper A m (z₀ + s * V)) (f' := f')
    (fun x hx => ((hasDerivAt_upper A m).1 (h x hx.1 (hx.2.trans s1)).1).continuousAt.continuousWithinAt)
    (fun x hx => by
      rw [hf']
      exact ((hasDerivAt_upper A m).1 (h x (interior_subset hx).1 ((interior_subset hx).2.trans s1)).1).hasDerivWithinAt)
    (fun x hx => slope x (interior_subset hx).1 ((interior_subset hx).2.trans s1)) ⟨le_rfl, s0⟩ ⟨s0, le_rfl⟩ s0
  simpa using a

end Complex.StateAxis
