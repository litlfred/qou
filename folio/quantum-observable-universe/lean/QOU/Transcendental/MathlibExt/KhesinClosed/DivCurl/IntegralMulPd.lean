import QOU.Transcendental.MathlibExt.KhesinClosed.DivCurl.FderivCoord

/-!
# The curl of a `C¹` field has no divergence: `integral_mul_pd`

One step towards `divE_curlE`; see `DivCurl.lean`.

Archimedean step: T2 integral_mul_pd
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ContDiff NNReal
open MathlibExt.ArnoldSphere

namespace MathlibExt.KhesinClosed

local notation "V3" => EuclideanSpace ℝ (Fin 3)

/-- `∫ ∂ᵢφ ∂ⱼaₖ = - ∫ ∂ⱼ∂ᵢφ aₖ`. -/
lemma integral_mul_pd {a : V3 → V3} (ha : ContDiff ℝ 1 a) {φ : V3 → ℝ} (hφ : ContDiff ℝ ∞ φ)
    (hs : HasCompactSupport φ) (i j k : Fin 3) :
    ∫ x, fderiv ℝ φ x (ee i) * pd a j k x =
      - ∫ x, fderiv ℝ (fun y => fderiv ℝ φ y (ee i)) x (ee j) * a x k := by
  have hak : ContDiff ℝ 1 fun x => a x k := (contDiff_piLp 2).1 ha k
  have hd : ContDiff ℝ 1 fun x => fderiv ℝ φ x (ee i) :=
    (hφ.fderiv_right (m := 1) (one_add_one_eq_two.trans_le two_le_infty)).clm_apply contDiff_const
  have hds : HasCompactSupport fun x => fderiv ℝ φ x (ee i) := hs.fderiv_apply (𝕜 := ℝ) (ee i)
  have hc : Continuous fun x => pd a j k x := by
    have := (hak.continuous_fderiv one_ne_zero).clm_apply (continuous_const (y := ee j))
    refine this.congr fun x => fderiv_coord (ha.differentiable one_ne_zero x) k _
  have e : (fun x => fderiv ℝ φ x (ee i) * pd a j k x) = fun x =>
      fderiv ℝ φ x (ee i) * fderiv ℝ (fun y => a y k) x (ee j) := funext fun x => by
    rw [fderiv_coord (ha.differentiable one_ne_zero x) k]; rfl
  rw [e]
  refine integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable ?_ ?_ ?_
    (fun x _ => hd.differentiable one_ne_zero x) (fun x _ => hak.differentiable one_ne_zero x)
  · exact (((hd.continuous_fderiv one_ne_zero).clm_apply continuous_const).mul
      hak.continuous).integrable_of_hasCompactSupport (hds.fderiv_apply (𝕜 := ℝ) (ee j)).mul_right
  · rw [← e]
    exact (hd.continuous.mul hc).integrable_of_hasCompactSupport hds.mul_right
  · exact (hd.continuous.mul hak.continuous).integrable_of_hasCompactSupport hds.mul_right

end MathlibExt.KhesinClosed
