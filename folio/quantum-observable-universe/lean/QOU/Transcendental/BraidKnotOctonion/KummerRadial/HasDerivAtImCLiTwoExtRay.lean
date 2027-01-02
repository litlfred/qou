import QOU.Transcendental.BraidKnotOctonion.KummerRadial.TetAngle₃Eq
import QOU.Transcendental.BraidKnotOctonion.KummerRadial
import QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf
import QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf.KummerUnitCircle
import QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines
import QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines.LogSinSubLogSin
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity

/-!
# `KummerRadial`, step 9 of 14: `hasDerivAt_im_cLiTwoExt_ray`

Split from `QOU.Transcendental.BraidKnotOctonion.KummerRadial` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_im_cLiTwoExt_ray
-/


namespace QOU.Knot.KummerRadial

open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Knot.IdealTet
variable {φ r : ℝ}


/-! ### The two sides move together -/

/-- `d/dr Im cLiTwoExt(r e^{iφ}) = θ₂ / r`. -/
theorem hasDerivAt_im_cLiTwoExt_ray (hφ0 : 0 < φ) (hφ1 : φ < π) (hr : 0 < r) :
    HasDerivAt (fun s : ℝ => (QOU.MathlibExt.cLiTwoExt (ray φ s)).im)
      (tetAngle₂ (ray φ r) / r) r := by
  have hz := ray_im hφ0 hφ1 hr
  have hz0 : ray φ r ≠ 0 := QOU.Core.PositiveImaginaryPart.ne_zero_of_map_pos Complex.imAddGroupHom hz
  have hmem : ray φ r ∈ QOU.MathlibExt.notCut :=
    QOU.MathlibExt.mem_notCut_iff.mpr (Or.inl (ne_of_gt hz))
  have hinner : HasDerivAt (fun s : ℝ => ray φ s) (Complex.exp ((φ : ℂ) * Complex.I)) r := by
    unfold ray
    simpa using (Complex.ofRealCLM.hasDerivAt (x := r)).mul_const
      (Complex.exp ((φ : ℂ) * Complex.I))
  have hcomp := (QOU.MathlibExt.hasDerivAt_cLiTwoExt' hmem hz0).scomp r hinner
  -- `e^{iφ}/z = 1/r`, so the derivative is `-log(1-z)/r`
  have hval : (Complex.exp ((φ : ℂ) * Complex.I)) •
      (-(Complex.log (1 - ray φ r) / ray φ r))
      = -(Complex.log (1 - ray φ r)) / (r : ℂ) := by
    rw [smul_eq_mul]
    unfold ray
    have hrc : ((r : ℝ) : ℂ) ≠ 0 := by
      simpa using ne_of_gt hr
    field_simp
  rw [hval] at hcomp
  have him : HasDerivAt (fun s : ℝ => (QOU.MathlibExt.cLiTwoExt (ray φ s)).im)
      ((-(Complex.log (1 - ray φ r)) / (r : ℂ)).im) r := by
    simpa [Function.comp_def, Complex.imCLM_apply] using Complex.imCLM.hasFDerivAt.comp_hasDerivAt r hcomp
  have hfin : (-(Complex.log (1 - ray φ r)) / (r : ℂ)).im = tetAngle₂ (ray φ r) / r := by
    rw [tetAngle₂_eq hz, Complex.div_ofReal_im, Complex.neg_im]
  rwa [hfin] at him


end QOU.Knot.KummerRadial
