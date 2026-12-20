import QOU.Transcendental.BraidKnotOctonion.KummerRadial.EqOfHasDerivAtZeroIoi
import QOU.Transcendental.BraidKnotOctonion.KummerRadial
import QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf
import QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf.KummerUnitCircle
import QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines
import QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines.LogSinSubLogSin
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity

/-!
# `KummerRadial`, step 13 of 14: `hasDerivAt_defect_zero`

Split from `QOU.Transcendental.BraidKnotOctonion.KummerRadial` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_defect_zero
-/


namespace QOU.Knot.KummerRadial

open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Knot.IdealTet
variable {φ r : ℝ}


/-- **The Kummer defect is constant along every ray**, because both sides move at
`−log r · θ₂′`. -/
theorem hasDerivAt_defect_zero (hφ0 : 0 < φ) (hφ1 : φ < π) (hr : 0 < r) :
    HasDerivAt (fun s : ℝ => BlochWigner_lob (ray φ s)
      - ((QOU.MathlibExt.cLiTwoExt (ray φ s)).im
        + Real.log s * Complex.arg (1 - ray φ s))) 0 r := by
  set u := ((1 - ray φ r)⁻¹ * Complex.exp ((φ : ℂ) * Complex.I)).im with hu_def
  have hu := hasDerivAt_tetAngle₂_ray hφ0 hφ1 hr
  have hlob := hasDerivAt_lobSide hφ0 hφ1 hr
  have hdil := hasDerivAt_im_cLiTwoExt_ray hφ0 hφ1 hr
  rw [← hu_def] at hlob hu
  -- the `log r · arg(1−z)` term
  have hG : HasDerivAt (fun s : ℝ => Real.log s * Complex.arg (1 - ray φ s))
      (r⁻¹ * -tetAngle₂ (ray φ r) + Real.log r * -u) r := by
    have hev : (fun s : ℝ => Real.log s * Complex.arg (1 - ray φ s))
        =ᶠ[nhds r] fun s : ℝ => Real.log s * -tetAngle₂ (ray φ s) := by
      filter_upwards [Ioi_mem_nhds hr] with s hs
      rw [arg_one_sub_eq (ray_im hφ0 hφ1 hs)]
    have hmul := (Real.hasDerivAt_log (ne_of_gt hr)).mul hu.neg
    exact hmul.congr_of_eventuallyEq hev
  have hsum := hlob.sub (hdil.add hG)
  convert hsum using 1
  have hrne : r ≠ 0 := ne_of_gt hr
  field_simp
  ring


end QOU.Knot.KummerRadial
