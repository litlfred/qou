import QOU.Transcendental.HyperbolicVolume.Neumann.Discrete
import QOU.Transcendental.HyperbolicVolume.Neumann.SmulCoordPt
import QOU.Transcendental.HyperbolicVolume.Neumann.StokesQuotient
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.InvariantBump.IsOpenUpperHalfSpace

/-!
# `smul_mem_upperHalfSpace`
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Metric Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

theorem smul_mem_upperHalfSpace {Γ : Subgroup SL2C} (γ : Γ) {p : Fin 3 → ℝ} : γ • p ∈ upperHalfSpace ↔ p ∈ upperHalfSpace :=
  mobiusSMul_mem_iff (γ : SL2C) p

end QOU.HyperbolicVolume.Neumann
