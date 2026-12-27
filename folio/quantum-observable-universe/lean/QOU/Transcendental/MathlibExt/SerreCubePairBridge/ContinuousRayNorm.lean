import QOU.Transcendental.MathlibExt.SerreCubePairBridge.ContinuousWCoord
import MathlibExt.HomotopyLifting
import QOU.Transcendental.MathlibExt.FibrationExactness
import Mathlib.Topology.Order.Basic
import Mathlib.Topology.Algebra.Ring.Real
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# `SerreCubePairBridge`, step 3 of 9: `continuous_rayNorm`

Split from `QOU.Transcendental.MathlibExt.SerreCubePairBridge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 continuous_rayNorm
-/

set_option autoImplicit false


namespace HomotopyLifting

open unitInterval ContinuousMap Set FibrationExactness HomotopyGroupFunctor
section RadialCubeRetraction
variable {N : Type*}
variable [Fintype N] [Nonempty N]

theorem continuous_rayNorm : Continuous (rayNorm (N := N)) := by
  unfold rayNorm
  refine continuous_const.max ?_
  exact Continuous.finset_sup'_apply _ fun i _ => (continuous_wCoord i).abs

/-- Entry height `u₀(z) = 2 - 2 / M(z) ∈ [0, 2/3]` along ray `z`. -/
noncomputable def rayStart (z : N → I) : ℝ :=
  2 - 2 / rayNorm z

end RadialCubeRetraction

end HomotopyLifting
