import QOU.Transcendental.Knot.MilnorSmooth.Count.Defs

/-!
# As many maxima as minima: `sign_near_min`

Part of `QOU.Transcendental.Knot.MilnorSmooth.Count`.

Archimedean step: T3 `sign_near_min`

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open Set Filter Topology

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y
variable {v : ℝ → V} {u : V}

/-- Near a nondegenerate minimum the height falls before and rises after. -/
lemma sign_near_min (hv : ContDiff ℝ 1 v) {t : ℝ} (h0 : ⟪u, v t⟫ = 0) (h1 : 0 < ⟪u, deriv v t⟫) :
    ∃ δ > 0, (∀ s, t - δ < s → s < t → ⟪u, v s⟫ < 0) ∧ ∀ s, t < s → s < t + δ → 0 < ⟪u, v s⟫ := by
  obtain ⟨δ, hδ, hb, ha⟩ := sign_near_max (u := -u) hv (t := t) (by rw [inner_neg_left, h0, neg_zero])
    (by rw [inner_neg_left]; linarith)
  refine ⟨δ, hδ, fun s h2 h3 => ?_, fun s h2 h3 => ?_⟩
  · have := hb s h2 h3; rw [inner_neg_left] at this; linarith
  · have := ha s h2 h3; rw [inner_neg_left] at this; linarith

end QOU.Transcendental.Knot.MilnorSmooth
