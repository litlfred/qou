import QOU.BraidsAndKnots.NeumannFrames.Transl
import QOU.Transcendental.HyperbolicVolume.Neumann.CompactCusps

/-!
# The deviation of a parabolic element

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Existence`.

Archimedean step: T3 dev_transl
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Metric
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume QOU.Core.SlTwoEntries
open Mat2 SLtwo

attribute [local instance] mobiusAction

/-- The deviation of a parabolic element at a point of height `t` is `|b|² / t²`. -/
theorem dev_transl (k : SL2) (b : ℂ) (y : H3) : dev (k * Tm b * k⁻¹) (smulH k y) = ‖b‖ ^ 2 / y.t ^ 2 := by
  rw [dev_smulH, dev_eq]; simp [Tm, ent_mkSL]

end QOU.HyperbolicVolume.Neumann
