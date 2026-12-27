import QOU.Core.SlTwoEntries
import QOU.Core.PoincareOrigin
import QOU.Transcendental.HyperbolicVolume.Neumann.FrameField
import Mathlib.Topology.MetricSpace.HausdorffDimension
import Mathlib.MeasureTheory.Measure.Hausdorff
import QOU.BraidsAndKnots.NeumannFrames.SmulOrigin
import QOU.Transcendental.HyperbolicVolume.Neumann.CurveNull.ContDiffMulLeft

/-!
# The curve of the base points of a path of frames

Archimedean step: T3 volume_curve
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open MeasureTheory Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume
open QOU.Core.PoincareOrigin

attribute [local instance] mobiusAction

/-- **A smooth curve has volume zero.** -/
theorem volume_curve {F : ℝ → SL2C} (hs : ∀ i k, ContDiff ℝ 1 fun x => F x i k) : volume (range fun x => F x • origin) = 0 := by
  have hd : dimH (range fun x => F x • origin) < (3 : NNReal) := ((contDiff_smul_origin hs).dimH_range_le).trans_lt (by simp)
  have := measure_zero_of_dimH_lt (μ := volume) (d := 3) ?_ hd
  · exact this
  · have e := hausdorffMeasure_pi_real (ι := Fin 3)
    rw [Fintype.card_fin] at e
    rw [← e]
    exact_mod_cast Measure.AbsolutelyContinuous.rfl

end QOU.HyperbolicVolume.Neumann
