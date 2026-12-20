import QOU.Transcendental.BraidKnotOctonion.KummerRadial.RayIm
import QOU.Transcendental.BraidKnotOctonion.KummerRadial
import QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf
import QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf.KummerUnitCircle
import QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines
import QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines.LogSinSubLogSin
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity

/-!
# `KummerRadial`, step 3 of 14: `ray_arg`

Split from `QOU.Transcendental.BraidKnotOctonion.KummerRadial` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 ray_arg
-/


namespace QOU.Knot.KummerRadial

open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Knot.IdealTet
variable {φ r : ℝ}


theorem ray_arg (hφ0 : 0 < φ) (hφ1 : φ < π) (hr : 0 < r) :
    tetAngle₁ (ray φ r) = φ := by
  unfold tetAngle₁ ray
  rw [Complex.arg_real_mul _ hr]
  exact QOU.Knot.Kummer.arg_exp_mul_I ⟨by linarith [Real.pi_pos], le_of_lt hφ1⟩


end QOU.Knot.KummerRadial
