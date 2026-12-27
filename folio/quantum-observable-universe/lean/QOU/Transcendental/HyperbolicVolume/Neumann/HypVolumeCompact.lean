import QOU.Transcendental.HyperbolicVolume.Generators.PoincareExtSmulH
import QOU.Transcendental.HyperbolicVolume.Smearing.ProperSpace
import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.FundamentalDomainVolume
import QOU.BraidsAndKnots.NeumannFrames.CoordPt
import QOU.Transcendental.HyperbolicVolume.Neumann.ContinuousCoordPt
import QOU.Transcendental.HyperbolicVolume.Neumann.SmulCoordPt

/-!
# The volume of a compact set is finite

Archimedean step: T3 hypVolume_lt_top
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

/-- The volume of a compact set is finite. -/
theorem hypVolume_lt_top {K : Set (Fin 3 → ℝ)} (hK : IsCompact K) (hKU : K ⊆ upperHalfSpace) : hypVolume K < ⊤ := by
  have hc : ContinuousOn (fun p : Fin 3 → ℝ => (p 2 ^ 3)⁻¹) K :=
    ((continuous_apply 2).pow 3).continuousOn.inv₀ fun p hp => (pow_pos (show (0 : ℝ) < p 2 from hKU hp) 3).ne'
  rw [hypVolume, withDensity_apply _ hK.measurableSet]
  simp only [hypDensity, one_div]
  exact (hc.integrableOn_compact (μ := volume) hK).lintegral_lt_top

end QOU.HyperbolicVolume.Neumann
