import MathlibExt.CoxeterChamber.Tits
import Mathlib.Topology.MetricSpace.ProperSpace
import Mathlib.Topology.Connected.PathConnected
import Mathlib.Data.Real.Basic
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Folding.ExistsSep

/-!
# Reflection groups on proper metric spaces, and components of invariant open sets

Archimedean step: T3 `finite_dist_le`
-/

set_option autoImplicit false

namespace MathlibExt.CoxeterChamber

open CoxeterSystem Metric Set

variable {B W : Type*} [Group W] {M : CoxeterMatrix B} (cs : CoxeterSystem M W)
variable {X : Type*} [MetricSpace X] [MulAction W X] (l : B → X → ℝ)

variable {cs l} {c : B → B → ℝ}

namespace IsReflectionAction

/-- Only finitely many images of an interior point lie in a ball. -/
theorem finite_dist_le (h : IsReflectionAction cs l c)
    [Finite B] [ProperSpace X] {o : X} (ho : ∀ i, 0 < l i o) (x : X) (R : ℝ) :
    {w : W | dist (w • o) x ≤ R}.Finite := by
  obtain ⟨ε, hε, h1⟩ := h.exists_sep ho
  obtain ⟨t, -, ht, h2⟩ := finite_cover_balls_of_compact (isCompact_closedBall x R) (half_pos hε)
  have h3 : ∀ w : {w : W | dist (w • o) x ≤ R}, ∃ y : t, dist (w.1 • o) y.1 < ε / 2 := by
    intro w
    obtain ⟨y, hy, h4⟩ := mem_iUnion₂.1 (h2 w.2)
    exact ⟨⟨y, hy⟩, h4⟩
  choose f hf using h3
  have := ht.to_subtype
  refine Finite.of_injective f fun a b hab => Subtype.ext (h1 _ _ ?_)
  have h4 := hf a
  rw [hab] at h4
  have := dist_triangle_right (a.1 • o) (b.1 • o) (f b).1
  linarith [hf b]

end IsReflectionAction

end MathlibExt.CoxeterChamber
