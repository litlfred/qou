import QOU.Core.SlTwoEntries
import QOU.Core.PoincareOrigin
import QOU.Transcendental.HyperbolicVolume.Neumann.FrameField
import Mathlib.Topology.MetricSpace.HausdorffDimension
import Mathlib.MeasureTheory.Measure.Hausdorff
import QOU.BraidsAndKnots.NeumannFrames.SmulOrigin

/-!
# `contDiff_smul_origin`

The curve of the base points is smooth.

Archimedean step: T1 contDiff_smul_origin
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open MeasureTheory Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume
open QOU.Core.PoincareOrigin

attribute [local instance] mobiusAction

/-- The curve of the base points is smooth. -/
theorem contDiff_smul_origin {n : WithTop ℕ∞} {F : ℝ → SL2C} (hs : ∀ i k, ContDiff ℝ n fun x => F x i k) : ContDiff ℝ n fun x => F x • origin := by
  have hr : ∀ i k, ContDiff ℝ n fun x => (F x i k).re := fun i k => Complex.reCLM.contDiff.comp (hs i k)
  have hi : ∀ i k, ContDiff ℝ n fun x => (F x i k).im := fun i k => Complex.imCLM.contDiff.comp (hs i k)
  simp only [smul_origin]
  refine ContDiff.smul (ContDiff.inv ?_ fun x => (rowNorm_pos _).ne') (contDiff_pi.2 fun m => ?_)
  · exact ((((hr 1 0).pow 2).add ((hi 1 0).pow 2)).add ((hr 1 1).pow 2)).add ((hi 1 1).pow 2)
  · fin_cases m
    · exact ((((hr 0 0).mul (hr 1 0)).add ((hi 0 0).mul (hi 1 0))).add ((hr 0 1).mul (hr 1 1))).add ((hi 0 1).mul (hi 1 1))
    · exact ((((hi 0 0).mul (hr 1 0)).sub ((hr 0 0).mul (hi 1 0))).add ((hi 0 1).mul (hr 1 1))).sub ((hr 0 1).mul (hi 1 1))
    · exact contDiff_const

end QOU.HyperbolicVolume.Neumann
