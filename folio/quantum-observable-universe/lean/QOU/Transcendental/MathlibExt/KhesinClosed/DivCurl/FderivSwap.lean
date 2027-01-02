import QOU.Transcendental.MathlibExt.KhesinClosed.DivCurl.IntegralMulPd

/-!
# The curl of a `C¹` field has no divergence: `fderiv_swap`

One step towards `divE_curlE`; see `DivCurl.lean`.

Archimedean step: T2 fderiv_swap
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ContDiff NNReal
open MathlibExt.ArnoldSphere

namespace MathlibExt.KhesinClosed

local notation "V3" => EuclideanSpace ℝ (Fin 3)

lemma fderiv_swap {φ : V3 → ℝ} (hφ : ContDiff ℝ ∞ φ) (x u v : V3) :
    fderiv ℝ (fun y => fderiv ℝ φ y u) x v = fderiv ℝ (fun y => fderiv ℝ φ y v) x u := by
  have hd : DifferentiableAt ℝ (fderiv ℝ φ) x :=
    (hφ.fderiv_right (m := 1) (one_add_one_eq_two.trans_le two_le_infty)).differentiable one_ne_zero x
  rw [fderiv_clm_apply hd (differentiableAt_const _), fderiv_clm_apply hd
      (differentiableAt_const _)]
  simp only [fderiv_fun_const, Pi.zero_apply, ContinuousLinearMap.comp_zero, zero_add,
    ContinuousLinearMap.flip_apply]
  exact (hφ.contDiffAt.isSymmSndFDerivAt (by simpa using two_le_infty)) v u

end MathlibExt.KhesinClosed
