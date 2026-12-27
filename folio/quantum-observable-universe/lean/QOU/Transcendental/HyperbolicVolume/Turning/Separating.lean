import Mathlib.Analysis.LocallyConvex.WithSeminorms
import Mathlib.Analysis.NormedSpace.HahnBanach.Separation
import Mathlib.Analysis.Complex.Basic

/-!
# A line between two disjoint segments


Archimedean step: T3 exists_separating
-/

set_option autoImplicit false

open Complex

namespace QOU.HyperbolicVolume.Turning

/-- A line between two disjoint segments. -/
theorem exists_separating {a b c d : ℂ} (h : Disjoint (segment ℝ a b) (segment ℝ c d)) :
    ∃ f : ℂ →L[ℝ] ℝ, 0 < f (c - a) ∧ 0 < f (d - a) ∧ 0 < f (c - b) ∧ 0 < f (d - b) := by
  have hc : ∀ a b : ℂ, IsCompact (segment ℝ a b) := fun a b => by
    rw [segment_eq_image]
    exact isCompact_Icc.image (by fun_prop)
  obtain ⟨f, u, v, h1, h2, h3⟩ := geometric_hahn_banach_compact_closed (convex_segment a b) (hc a b)
    (convex_segment c d) (hc c d).isClosed h
  have ha := h1 a (left_mem_segment ℝ a b)
  have hb := h1 b (right_mem_segment ℝ a b)
  have hc := h3 c (left_mem_segment ℝ c d)
  have hd := h3 d (right_mem_segment ℝ c d)
  refine ⟨f, ?_, ?_, ?_, ?_⟩ <;> rw [map_sub] <;> linarith

end QOU.HyperbolicVolume.Turning
