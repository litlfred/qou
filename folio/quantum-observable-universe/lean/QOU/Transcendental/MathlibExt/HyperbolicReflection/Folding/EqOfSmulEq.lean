import MathlibExt.CoxeterChamber.Tits
import Mathlib.Topology.MetricSpace.ProperSpace
import Mathlib.Topology.Connected.PathConnected
import Mathlib.Data.Real.Basic
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Folding.SmulEq

/-!
# Reflection groups on proper metric spaces, and components of invariant open sets

Archimedean step: T3 `eq_of_smul_eq`
-/

set_option autoImplicit false

namespace MathlibExt.CoxeterChamber

open CoxeterSystem Metric Set

variable {B W : Type*} [Group W] {M : CoxeterMatrix B} (cs : CoxeterSystem M W)
variable {X : Type*} [MetricSpace X] [MulAction W X] (l : B → X → ℝ)

variable {cs l} {c : B → B → ℝ}

namespace IsReflectionAction

/-- Two points of the chamber in one orbit are equal. -/
theorem eq_of_smul_eq (h : IsReflectionAction cs l c)
    {x y : X} (hx : x ∈ chamber l) (hy : y ∈ chamber l) {w : W}
    (hw : w • x = y) : x = y := by
  rw [← hw, (h.smul_eq hx (hw ▸ hy)).1]

end IsReflectionAction

end MathlibExt.CoxeterChamber
