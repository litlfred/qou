import QOU.Transcendental.MathlibExt.SerreCubePairBridge.CubePsiApply
import MathlibExt.HomotopyLifting
import QOU.Transcendental.MathlibExt.FibrationExactness
import Mathlib.Topology.Order.Basic
import Mathlib.Topology.Algebra.Ring.Real
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# `SerreCubePairBridge`, step 7 of 9: `cubePhi_apply`

Split from `QOU.Transcendental.MathlibExt.SerreCubePairBridge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cubePhi_apply
-/

set_option autoImplicit false


namespace HomotopyLifting

open unitInterval ContinuousMap Set FibrationExactness HomotopyGroupFunctor
section RadialCubeRetraction
variable {N : Type*}
variable [Fintype N] [Nonempty N]

@[simp] theorem cubePhi_apply (ty : I × (N → I)) :
    cubePhi ty = (phiTime ty, phiSpace ty) := rfl

end RadialCubeRetraction

end HomotopyLifting
