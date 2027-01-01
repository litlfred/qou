import MathlibExt.CoxeterChamber.Tits
import Mathlib.Topology.MetricSpace.ProperSpace
import Mathlib.Topology.Connected.PathConnected
import Mathlib.Data.Real.Basic
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Folding.ExistsSmulMem

/-!
# Reflection groups on proper metric spaces, and components of invariant open sets

Archimedean step: T3 `exists_local`
-/

set_option autoImplicit false

namespace MathlibExt.CoxeterChamber

open CoxeterSystem Metric Set

variable {B W : Type*} [Group W] {M : CoxeterMatrix B} (cs : CoxeterSystem M W)
variable {X : Type*} [MetricSpace X] [MulAction W X] (l : B → X → ℝ)

variable {cs l} {c : B → B → ℝ}

namespace IsReflectionAction

/-- Near a point `t` of the chamber, only the images of the chamber under the stabiliser of `t`
occur. -/
theorem exists_local (h : IsReflectionAction cs l c)
    [Finite B] [ProperSpace X] {o : X} (ho : ∀ i, 0 < l i o) {t : X}
    (ht : t ∈ chamber l) : ∃ δ > 0, ∀ t' ∈ chamber l, ∀ w : W, dist t (w • t') < δ →
      dist t t' < δ ∧ w ∈ Subgroup.closure (cs.simple '' {i | l i t = 0}) := by
  have h1 : {w : W | dist (w • t) t ≤ 1}.Finite := by
    refine (h.finite_dist_le ho t (dist o t + 1)).subset fun w hw => ?_
    have := dist_triangle (w • o) (w • t) t
    rw [h.isometry] at this
    exact this.trans (by gcongr; exact hw)
  have h2 : ∃ δ > 0, δ ≤ 1 ∧ ∀ w : W, dist (w • t) t < δ → w • t = t := by
    have h3 := (h1.image fun w => w • t).subset (inter_subset_left (t := {x | x ≠ t}))
    have h4 := h3.isClosed.isOpen_compl.mem_nhds (x := t) (fun h => h.2 rfl)
    obtain ⟨δ, hδ, h5⟩ := Metric.mem_nhds_iff.1 h4
    refine ⟨min δ 1, by positivity, min_le_right _ _, fun w hw => ?_⟩
    by_contra h6
    exact h5 (hw.trans_le (min_le_left _ _)) ⟨⟨w, (hw.trans_le (min_le_right _ _)).le, rfl⟩, h6⟩
  obtain ⟨δ, hδ, -, h3⟩ := h2
  refine ⟨δ / 2, half_pos hδ, fun t' ht' w hw => ?_⟩
  have h4 := h.dist_le ht ht' _ w rfl
  refine ⟨h4.trans_lt hw, (h.smul_eq ht ?_).2⟩
  rw [h3 w]
  · exact ht
  · have := dist_triangle (w • t) (w • t') t
    rw [h.isometry, dist_comm (w • t') t] at this
    linarith

end IsReflectionAction

end MathlibExt.CoxeterChamber
