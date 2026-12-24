import QOU.Transcendental.BraidKnotOctonion.KummerRadial.HasDerivAtLobSide
import QOU.Transcendental.BraidKnotOctonion.KummerRadial
import QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf
import QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf.KummerUnitCircle
import QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines
import QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines.LogSinSubLogSin
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity

/-!
# `KummerRadial`, step 11 of 14: `arg_one_sub_eq`

Split from `QOU.Transcendental.BraidKnotOctonion.KummerRadial` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 arg_one_sub_eq
-/


namespace QOU.Knot.KummerRadial

open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Knot.IdealTet
variable {φ r : ℝ}


/-! ### Constancy along the ray, and the basepoint -/

/-- `arg(1 − z) = −θ₂`. -/
theorem arg_one_sub_eq {z : ℂ} (hz : 0 < z.im) :
    Complex.arg (1 - z) = -tetAngle₂ z := by
  rw [tetAngle₂_eq hz, Complex.log_im, neg_neg]


end QOU.Knot.KummerRadial
