import QOU.Transcendental.MathlibExt.StateAxis.SlopeDeriv

/-!
# The exponent falls strictly along a diagonal

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 arc_strict
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

/-- **Strict version of `arc_max`:** if `Im V² · sin(π Re z) > 0` on the segment without its first point, then `upper` is strictly smaller
at the end point than at `z₀`. -/
theorem arc_strict (A : ℕ) (m : ℝ) {z₀ V : ℂ} {L : ℝ} (hL : 0 < L) (hV : (V ^ 2).re = 0) (h0 : (V * upperDer A m z₀).re ≤ 0)
    (h : ∀ s : ℝ, 0 ≤ s → s ≤ L → 0 < (z₀ + s * V).im ∧ (0 < s → 0 < (V ^ 2).im * Real.sin (Real.pi * (z₀ + s * V).re))) :
    upper A m (z₀ + L * V) < upper A m z₀ := by
  obtain ⟨f', hf'⟩ : ∃ f' : ℝ → ℝ, f' = fun s : ℝ => (V * upperDer A m (z₀ + s * V)).re := ⟨_, rfl⟩
  have d2 : ∀ s : ℝ, 0 ≤ s → s ≤ L → ∃ c, (0 < s → c < 0) ∧ HasDerivAt f' c s := fun s s0 s1 => by
    obtain ⟨y, x⟩ := h s s0 s1
    obtain ⟨κ, k0, d⟩ := slope_deriv A m hV y
    exact ⟨_, fun hs => neg_neg_of_pos (mul_pos k0 (x hs)), hf' ▸ d⟩
  choose! c hc using d2
  have slope : ∀ t : ℝ, 0 < t → t ≤ L → f' t < 0 := fun t t0 t1 => by
    have a := strictAntiOn_of_hasDerivWithinAt_neg (convex_Icc 0 t)
      (fun x hx => (hc x hx.1 (hx.2.trans t1)).2.continuousAt.continuousWithinAt)
      (fun x hx => (hc x (interior_subset hx).1 ((interior_subset hx).2.trans t1)).2.hasDerivWithinAt)
      (fun x hx => (hc x (interior_subset hx).1 ((interior_subset hx).2.trans t1)).1 (by rw [interior_Icc] at hx; exact hx.1))
      ⟨le_rfl, t0.le⟩ ⟨t0.le, le_rfl⟩ t0
    refine a.trans_le ?_
    rw [hf']; simpa using h0
  have a := strictAntiOn_of_hasDerivWithinAt_neg (convex_Icc 0 L) (f := fun s : ℝ => upper A m (z₀ + s * V)) (f' := f')
    (fun x hx => ((hasDerivAt_upper A m).1 (h x hx.1 hx.2).1).continuousAt.continuousWithinAt)
    (fun x hx => by
      rw [hf']
      exact ((hasDerivAt_upper A m).1 (h x (interior_subset hx).1 (interior_subset hx).2).1).hasDerivWithinAt)
    (fun x hx => slope x (by rw [interior_Icc] at hx; exact hx.1) (interior_subset hx).2) ⟨le_rfl, hL.le⟩ ⟨hL.le, le_rfl⟩ hL
  simpa using a

end Complex.StateAxis
