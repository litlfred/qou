import QOU.Transcendental.BraidKnotOctonion.KummerRadial.HasDerivAtTetAngle₂Ray
import QOU.Transcendental.BraidKnotOctonion.KummerRadial
import QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf
import QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf.KummerUnitCircle
import QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines
import QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines.LogSinSubLogSin
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity

/-!
# `KummerRadial`, step 6 of 14: `tetAngle₂_mem`

Split from `QOU.Transcendental.BraidKnotOctonion.KummerRadial` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tetAngle₂_mem
-/


namespace QOU.Knot.KummerRadial

open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Knot.IdealTet
variable {φ r : ℝ}


/-! ### Angle ranges along the ray -/

theorem tetAngle₂_mem (hφ0 : 0 < φ) (hφ1 : φ < π) (hr : 0 < r) :
    0 < tetAngle₂ (ray φ r) ∧ tetAngle₂ (ray φ r) < π :=
  arg_mem_Ioo_of_im_pos _ (tet_im_pos _ (ray_im hφ0 hφ1 hr)).1


end QOU.Knot.KummerRadial
