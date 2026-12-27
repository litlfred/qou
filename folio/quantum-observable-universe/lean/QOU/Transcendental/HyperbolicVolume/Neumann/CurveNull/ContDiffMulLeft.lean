import QOU.Core.SlTwoEntries
import QOU.Core.PoincareOrigin
import QOU.Transcendental.HyperbolicVolume.Neumann.FrameField
import Mathlib.Topology.MetricSpace.HausdorffDimension
import Mathlib.MeasureTheory.Measure.Hausdorff
import QOU.BraidsAndKnots.NeumannFrames.SmulOrigin
import QOU.Transcendental.HyperbolicVolume.Neumann.CurveNull.ContDiffSmulOrigin

/-!
# `contDiff_mul_left`

Archimedean step: T1 contDiff_mul_left
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open MeasureTheory Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume
open QOU.Core.PoincareOrigin

attribute [local instance] mobiusAction

theorem contDiff_mul_left {n : WithTop ℕ∞} (γ : SL2C) {F : ℝ → SL2C} (hs : ∀ i k, ContDiff ℝ n fun x => F x i k) (i k : Fin 2) :
    ContDiff ℝ n fun x => (γ * F x) i k := by
  simp only [mul_entry]
  exact (contDiff_const.mul (hs 0 k)).add (contDiff_const.mul (hs 1 k))

end QOU.HyperbolicVolume.Neumann
