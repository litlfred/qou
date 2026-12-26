import QOU.Transcendental.BraidKnotOctonion.KummerRadial.RayArg
import QOU.Transcendental.BraidKnotOctonion.KummerRadial
import QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf
import QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf.KummerUnitCircle
import QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines
import QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines.LogSinSubLogSin
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity

/-!
# `KummerRadial`, step 4 of 14: `tetAngle₂_eq`

Split from `QOU.Transcendental.BraidKnotOctonion.KummerRadial` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tetAngle₂_eq
-/


namespace QOU.Knot.KummerRadial

open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Knot.IdealTet
variable {φ r : ℝ}


/-! ### `θ₂` along the ray -/

/-- `θ₂ = −arg(1−z) = −Im log(1−z)` on the upper half plane. -/
theorem tetAngle₂_eq {z : ℂ} (hz : 0 < z.im) :
    tetAngle₂ z = -(Complex.log (1 - z)).im := by
  have h1z : (1 : ℂ) - z ≠ 0 := QOU.Core.PositiveImaginaryPart.one_sub_ne_zero_of_map_pos Complex.imAddGroupHom Complex.one_im hz
  have hne : Complex.arg (1 - z) ≠ π := by
    intro h
    have := Complex.arg_eq_pi_iff.mp h
    have him : ((1 : ℂ) - z).im = 0 := this.2
    simp only [Complex.sub_im, Complex.one_im, zero_sub, neg_eq_zero] at him
    exact absurd him (ne_of_gt hz)
  unfold tetAngle₂
  rw [one_div, Complex.arg_inv, if_neg hne, Complex.log_im]


end QOU.Knot.KummerRadial
