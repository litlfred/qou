import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Topology.UnitInterval
import Mathlib.Topology.UniformSpace.HeineCantor
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Crossing.ExistsAngle

/-!
# Two crossing paths in a quadrant

Archimedean step: T3 `angle_stays`
-/

set_option autoImplicit false
open Complex unitInterval
namespace MathlibExt.Crossing

/-- An angle that starts in a half turn and has `sin (θ - c) ≥ 0` stays in it. -/
theorem angle_stays (θ : I → ℝ) (hθ : Continuous θ) (c : ℝ) (h : ∀ t, 0 ≤ Real.sin (θ t - c))
    {a : I} (ha : θ a ∈ Set.Icc c (c + Real.pi)) (b : I) : θ b ∈ Set.Icc c (c + Real.pi) := by
  have key : ∀ v, Real.sin (v - c) < 0 → v ∉ Set.range θ := by
    rintro v hv ⟨t, rfl⟩
    exact absurd (h t) (not_le.2 hv)
  have hc := (isPreconnected_range hθ).ordConnected
  by_contra hb
  rw [Set.mem_Icc, not_and_or, not_le, not_le] at hb
  have hp := Real.pi_pos
  rcases hb with hb | hb
  · set v := max (θ b) (c - Real.pi / 2) with hv
    have h1 : v < c := max_lt hb (by linarith)
    have h2 : c - Real.pi / 2 ≤ v := le_max_right _ _
    refine key v (Real.sin_neg_of_neg_of_neg_pi_lt (by linarith) (by linarith)) ?_
    exact hc.out ⟨b, rfl⟩ ⟨a, rfl⟩ ⟨le_max_left _ _, h1.le.trans ha.1⟩
  · set v := min (θ b) (c + Real.pi + Real.pi / 2) with hv
    have h1 : c + Real.pi < v := lt_min hb (by linarith)
    have h2 : v ≤ c + Real.pi + Real.pi / 2 := min_le_right _ _
    refine key v ?_ (hc.out ⟨a, rfl⟩ ⟨b, rfl⟩ ⟨ha.2.trans h1.le, min_le_left _ _⟩)
    have : Real.sin (v - c) = - Real.sin (v - c - Real.pi) := by rw [Real.sin_sub_pi, neg_neg]
    rw [this, neg_lt_zero]
    exact Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)

end MathlibExt.Crossing
