import QOU.Transcendental.HyperbolicVolume.Generators.PoincareExtSmulH
import QOU.Transcendental.HyperbolicVolume.Smearing.ProperSpace
import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.FundamentalDomainVolume
import QOU.BraidsAndKnots.NeumannFrames.CoordPt

/-!
# The real coordinates of a point of `ℍ³` are continuous

Archimedean step: T3 continuous_coordPt
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Metric
open scoped Pointwise
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume

attribute [local instance] mobiusAction

set_option quotPrecheck false in
local notation "o" => (⟨0, 1, one_pos⟩ : H3)

theorem continuous_coordPt : Continuous coordPt := continuous_subtype_val.comp vecHomeo.continuous

end QOU.HyperbolicVolume.Neumann
