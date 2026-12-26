import QOU.Transcendental.HyperbolicVolume.Generators.PoincareExtSmulH
import QOU.Transcendental.HyperbolicVolume.Smearing.ProperSpace
import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.FundamentalDomainVolume
import QOU.BraidsAndKnots.NeumannFrames.CoordPt
import QOU.Transcendental.HyperbolicVolume.Neumann.ContinuousCoordPt

/-!
# An element of `SL(2, ℂ)` acts by an isometry

Archimedean step: T3 exists_smul_coordPt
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

/-- An element of `SL(2, ℂ)` acts by an isometry. -/
theorem exists_smul_coordPt (g : SL2C) : ∃ T : H3 → H3, (∀ y y', dist (T y) (T y') = dist y y') ∧ ∀ y, g • coordPt y = coordPt (T y) := by
  obtain ⟨g', rfl⟩ := exists_toSL2C g
  exact ⟨smulH g', dist_smulH g', fun y => (mobiusSMul_of_mem (coordPt_mem y)).trans (poincareExt_smulH g' y)⟩

end QOU.HyperbolicVolume.Neumann
