import MathlibExt.CoxeterChamber.Tits
import Mathlib.Topology.MetricSpace.ProperSpace
import Mathlib.Topology.Connected.PathConnected
import Mathlib.Data.Real.Basic
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Folding.DistLe

/-!
# Reflection groups on proper metric spaces, and components of invariant open sets

Archimedean step: T3 `exists_sep`
-/

set_option autoImplicit false

namespace MathlibExt.CoxeterChamber

open CoxeterSystem Metric Set

variable {B W : Type*} [Group W] {M : CoxeterMatrix B} (cs : CoxeterSystem M W)
variable {X : Type*} [MetricSpace X] [MulAction W X] (l : B → X → ℝ)

variable {cs l} {c : B → B → ℝ}

namespace IsReflectionAction

/-- An orbit of an interior point is uniformly discrete. -/
theorem exists_sep (h : IsReflectionAction cs l c)
    [Finite B] {o : X} (ho : ∀ i, 0 < l i o) :
    ∃ ε > 0, ∀ w w' : W, dist (w • o) (w' • o) < ε → w = w' := by
  have h1 : IsOpen {x | ∀ i, 0 < l i x} := by
    rw [setOf_forall]
    exact isOpen_iInter_of_finite fun i => isOpen_lt continuous_const (h.continuous i)
  obtain ⟨ε, hε, h2⟩ := Metric.isOpen_iff.1 h1 o ho
  refine ⟨ε, hε, fun w w' hw => ?_⟩
  have h3 : dist ((w'⁻¹ * w) • o) o < ε := by
    rw [← h.isometry w', ← mul_smul, mul_inv_cancel_left]
    exact hw
  have h4 := (h.smul_eq (x := o) (fun i => (ho i).le) (w := w'⁻¹ * w)
    (fun i => (h2 h3 i).le)).2
  have h5 : {i | l i o = 0} = ∅ := by
    ext i; simpa using (ho i).ne'
  rw [h5, image_empty, Subgroup.closure_empty, Subgroup.mem_bot, inv_mul_eq_one] at h4
  exact h4.symm

end IsReflectionAction

end MathlibExt.CoxeterChamber
