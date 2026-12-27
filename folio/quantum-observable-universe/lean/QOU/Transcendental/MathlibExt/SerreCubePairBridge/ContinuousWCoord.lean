import QOU.Transcendental.MathlibExt.SerreCubePairBridge
import MathlibExt.HomotopyLifting
import QOU.Transcendental.MathlibExt.FibrationExactness
import Mathlib.Topology.Order.Basic
import Mathlib.Topology.Algebra.Ring.Real
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# `SerreCubePairBridge`, step 2 of 9: `continuous_wCoord`

Split from `QOU.Transcendental.MathlibExt.SerreCubePairBridge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 continuous_wCoord
-/

set_option autoImplicit false


namespace HomotopyLifting

open unitInterval ContinuousMap Set FibrationExactness HomotopyGroupFunctor
section RadialCubeRetraction
variable {N : Type*}

theorem continuous_wCoord (i : N) : Continuous (fun z : N → I => wCoord z i) := by
  unfold wCoord
  fun_prop

variable [Fintype N] [Nonempty N]


/-- Clamped `ℓ_∞` norm `M(z) = max(1, sup_{i ∈ N} |3 z_i - 3/2|) ∈ [1, 3/2]`. -/
noncomputable def rayNorm (z : N → I) : ℝ :=
  max 1 (Finset.univ.sup' Finset.univ_nonempty (fun i : N => |wCoord z i|))

end RadialCubeRetraction

end HomotopyLifting
