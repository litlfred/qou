import QOU.Transcendental.MathlibExt.SerreCubePairBridge.ContinuousRayNorm
import MathlibExt.HomotopyLifting
import QOU.Transcendental.MathlibExt.FibrationExactness
import Mathlib.Topology.Order.Basic
import Mathlib.Topology.Algebra.Ring.Real
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# `SerreCubePairBridge`, step 4 of 9: `continuous_rayStart`

Split from `QOU.Transcendental.MathlibExt.SerreCubePairBridge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 continuous_rayStart
-/

set_option autoImplicit false


namespace HomotopyLifting

open unitInterval ContinuousMap Set FibrationExactness HomotopyGroupFunctor
section RadialCubeRetraction
variable {N : Type*}
variable [Fintype N] [Nonempty N]

theorem continuous_rayStart : Continuous (rayStart (N := N)) := by
  unfold rayStart
  exact continuous_const.sub (continuous_const.div continuous_rayNorm fun z => (rayNorm_pos z).ne')

/-- Interpolated ray parameter `u(s, z) = (1 - s) u₀(z) + s ∈ [u₀(z), 1] ⊆ [0, 1]`. -/
noncomputable def rayU (sz : I × (N → I)) : ℝ :=
  (1 - (sz.1 : ℝ)) * rayStart sz.2 + (sz.1 : ℝ)

end RadialCubeRetraction

end HomotopyLifting
