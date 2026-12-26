import QOU.Transcendental.Knot.MilnorSmooth.LowerBound.HasDerivAtHeight

/-!
# Milnor's lower bound for smooth closed curves: `sign_near_max`

Part of `QOU.Transcendental.Knot.MilnorSmooth.LowerBound`.

Archimedean step: T3 `sign_near_max`

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open MeasureTheory Set InnerProductGeometry Filter Topology
open QOU.Transcendental.Knot.MilnorCrofton

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

section Count

variable {v : ℝ → V} {u : V}

/-- Near a nondegenerate maximum the height rises before and falls after. -/
lemma sign_near_max (hv : ContDiff ℝ 1 v) {t : ℝ} (h0 : ⟪u, v t⟫ = 0) (h1 : ⟪u, deriv v t⟫ < 0) :
    ∃ δ > 0, (∀ s, t - δ < s → s < t → 0 < ⟪u, v s⟫) ∧ ∀ s, t < s → s < t + δ → ⟪u, v s⟫ < 0 := by
  have h := (hasDerivAt_iff_tendsto_slope.1 (hasDerivAt_height hv u t)).eventually
    (gt_mem_nhds h1)
  rw [eventually_nhdsWithin_iff, Metric.eventually_nhds_iff] at h
  obtain ⟨δ, hδ, h⟩ := h
  refine ⟨δ, hδ, fun s hs1 hs2 => ?_, fun s hs1 hs2 => ?_⟩
  · have := h (y := s) (by rw [Real.dist_eq, abs_lt]; constructor <;> linarith) hs2.ne
    rw [slope_def_field, h0, sub_zero, div_neg_iff] at this
    rcases this with h2 | h2
    · exact h2.1
    · linarith [h2.2]
  · have := h (y := s) (by rw [Real.dist_eq, abs_lt]; constructor <;> linarith) hs1.ne'
    rw [slope_def_field, h0, sub_zero, div_neg_iff] at this
    rcases this with h2 | h2
    · linarith [h2.2]
    · exact h2.1

end Count

end QOU.Transcendental.Knot.MilnorSmooth
