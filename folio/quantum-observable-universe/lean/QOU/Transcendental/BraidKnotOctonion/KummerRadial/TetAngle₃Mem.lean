import QOU.Transcendental.BraidKnotOctonion.KummerRadial.TetAngle₂Mem
import QOU.Transcendental.BraidKnotOctonion.KummerRadial
import QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf
import QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf.KummerUnitCircle
import QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines
import QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines.LogSinSubLogSin
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity

/-!
# `KummerRadial`, step 7 of 14: `tetAngle₃_mem`

Split from `QOU.Transcendental.BraidKnotOctonion.KummerRadial` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tetAngle₃_mem
-/


namespace QOU.Knot.KummerRadial

open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Knot.IdealTet
variable {φ r : ℝ}


theorem tetAngle₃_mem (hφ0 : 0 < φ) (hφ1 : φ < π) (hr : 0 < r) :
    0 < tetAngle₃ (ray φ r) ∧ tetAngle₃ (ray φ r) < π :=
  arg_mem_Ioo_of_im_pos _ (tet_im_pos _ (ray_im hφ0 hφ1 hr)).2


end QOU.Knot.KummerRadial
