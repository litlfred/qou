import QOU.Transcendental.HyperbolicVolume.Neumann.Discrete
import QOU.Transcendental.HyperbolicVolume.Neumann.SmulCoordPt
import QOU.Transcendental.HyperbolicVolume.Neumann.StokesQuotient
import QOU.BraidsAndKnots.NeumannFrames.SmulMemUpperHalfSpace

/-!
# `contDiffAt_smul`

Archimedean step: T1 contDiffAt_smul
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Metric Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

theorem contDiffAt_smul {Γ : Subgroup SL2C} (γ : Γ) {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) :
    ContDiffAt ℝ 2 (fun q : Fin 3 → ℝ => γ • q) p :=
  (((smoothAction Γ).contDiffOn γ).contDiffAt (isOpen_upperHalfSpace.mem_nhds hp)).of_le (by
    show ((2 : ℕ∞) : WithTop ℕ∞) ≤ _
    exact WithTop.coe_le_coe.2 le_top)

end QOU.HyperbolicVolume.Neumann
