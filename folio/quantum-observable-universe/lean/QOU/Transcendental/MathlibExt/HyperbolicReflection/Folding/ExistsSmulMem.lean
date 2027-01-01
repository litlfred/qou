import MathlibExt.CoxeterChamber.Tits
import Mathlib.Topology.MetricSpace.ProperSpace
import Mathlib.Topology.Connected.PathConnected
import Mathlib.Data.Real.Basic
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Folding.FiniteDistLe

/-!
# Reflection groups on proper metric spaces, and components of invariant open sets

Archimedean step: T3 `exists_smul_mem`
-/

set_option autoImplicit false

namespace MathlibExt.CoxeterChamber

open CoxeterSystem Metric Set

variable {B W : Type*} [Group W] {M : CoxeterMatrix B} (cs : CoxeterSystem M W)
variable {X : Type*} [MetricSpace X] [MulAction W X] (l : B → X → ℝ)

variable {cs l} {c : B → B → ℝ}

namespace IsReflectionAction

/-- The images of the chamber cover the space. -/
theorem exists_smul_mem (h : IsReflectionAction cs l c)
    [Finite B] [ProperSpace X] {o : X} (ho : ∀ i, 0 < l i o) (x : X) :
    ∃ w : W, w • x ∈ chamber l := by
  have h1 := h.finite_dist_le ho x (dist o x)
  obtain ⟨w, hw, h2⟩ := Set.exists_min_image _ (fun w : W => dist (w • o) x) h1
    ⟨1, by simp⟩
  refine ⟨w⁻¹, fun i => ?_⟩
  by_contra! h3
  have h4 := h.fold_lt i o (cs.simple i • w⁻¹ • x) (ho i) (by rw [h.neg]; linarith)
  rw [← mul_smul (cs.simple i) (cs.simple i), cs.simple_mul_simple_self, one_smul] at h4
  have e1 : dist o (w⁻¹ • x) = dist (w • o) x := by
    rw [← h.isometry w, ← mul_smul, mul_inv_cancel, one_smul]
  have e2 : dist o (cs.simple i • w⁻¹ • x) = dist ((w * cs.simple i) • o) x := by
    rw [← h.isometry (w * cs.simple i), ← mul_smul, ← mul_smul]
    simp [mul_assoc]
  rw [e1, e2] at h4
  have h5 : dist (w • o) x ≤ dist o x := hw
  exact absurd (h2 (w * cs.simple i) (h4.le.trans h5)) (not_le.2 h4)

end IsReflectionAction

end MathlibExt.CoxeterChamber
