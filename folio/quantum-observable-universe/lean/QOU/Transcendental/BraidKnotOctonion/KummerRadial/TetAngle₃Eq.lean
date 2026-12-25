import QOU.Transcendental.BraidKnotOctonion.KummerRadial.TetAngle₃Mem
import QOU.Transcendental.BraidKnotOctonion.KummerRadial
import QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf
import QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf.KummerUnitCircle
import QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines
import QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines.LogSinSubLogSin
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity

/-!
# `KummerRadial`, step 8 of 14: `tetAngle₃_eq`

Split from `QOU.Transcendental.BraidKnotOctonion.KummerRadial` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tetAngle₃_eq
-/


namespace QOU.Knot.KummerRadial

open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Knot.IdealTet
variable {φ r : ℝ}


/-- `θ₃ = π − φ − θ₂` along the ray: the angle sum with `θ₁ = φ` frozen. -/
theorem tetAngle₃_eq (hφ0 : 0 < φ) (hφ1 : φ < π) (hr : 0 < r) :
    tetAngle₃ (ray φ r) = π - φ - tetAngle₂ (ray φ r) := by
  have h := tetAngles_sum_eq_pi _ (ray_im hφ0 hφ1 hr)
  rw [ray_arg hφ0 hφ1 hr] at h
  linarith


end QOU.Knot.KummerRadial
