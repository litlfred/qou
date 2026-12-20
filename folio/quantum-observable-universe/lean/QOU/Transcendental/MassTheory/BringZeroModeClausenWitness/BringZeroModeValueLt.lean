import QOU.MassTheory.EmCouplingBringZeroMode
import QOU.Transcendental.MassTheory.EmCouplingBringZeroModeBloch
import QOU.Transcendental.MassTheory.CatalanClausenBridge
import QOU.Transcendental.BraidKnotOctonion.Clausen
import QOU.Transcendental.BraidKnotOctonion.Clausen.HasDerivAtCl2
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# `BringZeroModeClausenWitness`, step 1 of 3: `bringZeroModeValue_lt`

Split from `QOU.Transcendental.MassTheory.BringZeroModeClausenWitness` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BringZeroModeClausenWitness.lean`.

Archimedean step: T3 bringZeroModeValue_lt
-/

namespace QOU.Archimedean
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.ConstantOffOnePoint

open Real

/-- `2/(3π) < 2/9`, from `π > 3`. -/
theorem bringZeroModeValue_lt : bringZeroModeValue < 2 / 9 := by
  unfold bringZeroModeValue
  have hπ : (3 : ℝ) < Real.pi := by linarith [Real.pi_gt_d2]
  rw [div_lt_div_iff₀ (by positivity) (by norm_num)]
  nlinarith

end QOU.Archimedean
