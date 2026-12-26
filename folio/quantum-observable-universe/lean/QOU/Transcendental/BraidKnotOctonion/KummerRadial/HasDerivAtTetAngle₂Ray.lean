import QOU.Transcendental.BraidKnotOctonion.KummerRadial.TetAngle₂Eq
import QOU.Transcendental.BraidKnotOctonion.KummerRadial
import QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf
import QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf.KummerUnitCircle
import QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines
import QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines.LogSinSubLogSin
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity

/-!
# `KummerRadial`, step 5 of 14: `hasDerivAt_tetAngle₂_ray`

Split from `QOU.Transcendental.BraidKnotOctonion.KummerRadial` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_tetAngle₂_ray
-/


namespace QOU.Knot.KummerRadial

open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Knot.IdealTet
variable {φ r : ℝ}


/-- The derivative of `θ₂` along the ray.  Its **value** is never used — only
that it exists, and that both sides of Kummer move at `−log r` times it. -/
theorem hasDerivAt_tetAngle₂_ray (hφ0 : 0 < φ) (hφ1 : φ < π) (hr : 0 < r) :
    HasDerivAt (fun s : ℝ => tetAngle₂ (ray φ s))
      (((1 - ray φ r)⁻¹ * Complex.exp ((φ : ℂ) * Complex.I)).im) r := by
  have hz := ray_im hφ0 hφ1 hr
  have hslit := one_sub_mem_slit hz
  -- `s ↦ 1 - ray φ s` has derivative `-e^{iφ}`
  have hinner : HasDerivAt (fun s : ℝ => 1 - ray φ s)
      (-Complex.exp ((φ : ℂ) * Complex.I)) r := by
    have hlin : HasDerivAt (fun s : ℝ => ray φ s) (Complex.exp ((φ : ℂ) * Complex.I)) r := by
      unfold ray
      simpa using (Complex.ofRealCLM.hasDerivAt (x := r)).mul_const
        (Complex.exp ((φ : ℂ) * Complex.I))
    simpa using hlin.const_sub 1
  have hlog := (Complex.hasDerivAt_log hslit).scomp r hinner
  -- take `-Im`
  have him : HasDerivAt (fun s : ℝ => (Complex.log (1 - ray φ s)).im)
      ((-Complex.exp ((φ : ℂ) * Complex.I) * (1 - ray φ r)⁻¹).im) r := by
    simpa [Function.comp_def, mul_comm, Complex.imCLM_apply] using
      Complex.imCLM.hasFDerivAt.comp_hasDerivAt r hlog
  -- the two descriptions of `θ₂` agree on a NEIGHBOURHOOD of `r` (namely `Ioi 0`),
  -- which is all `HasDerivAt` needs — they do not agree globally
  have hev : (fun s : ℝ => tetAngle₂ (ray φ s))
      =ᶠ[nhds r] fun s : ℝ => -(Complex.log (1 - ray φ s)).im := by
    filter_upwards [Ioi_mem_nhds hr] with s hs
    exact tetAngle₂_eq (ray_im hφ0 hφ1 hs)
  have hneg := him.neg
  have hval : -(-Complex.exp ((φ : ℂ) * Complex.I) * (1 - ray φ r)⁻¹).im
      = ((1 - ray φ r)⁻¹ * Complex.exp ((φ : ℂ) * Complex.I)).im := by
    rw [neg_mul, Complex.neg_im, neg_neg, mul_comm]
  rw [hval] at hneg
  exact hneg.congr_of_eventuallyEq hev


end QOU.Knot.KummerRadial
