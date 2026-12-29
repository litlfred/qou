import QOU.Transcendental.MathlibExt.KhesinClosed.FlatPotential
import QOU.Transcendental.MathlibExt.KhesinClosed.DivCurl
import QOU.Transcendental.MathlibExt.KhesinClosed.ChartSign
import QOU.Transcendental.MathlibExt.KhesinClosed.AbsGauss

/-!
# The flux of a curl against the flat angle is a line integral: `div_curl_zero`

One step towards `integral_flat_curl`; see `FlatFlux.lean`.

Archimedean step: T2 div_curl_zero
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ENNReal
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

/-- The curl of a `C¹` field has no divergence. -/
lemma div_curl_zero {A : R3 → R3} (hA : ContDiff ℝ 1 A) (hJ : ContDiff ℝ 1 (curl A)) (y : R3) :
    div (curl A) y = 0 := by
  let L := toR3
  let a : KhesinCorrected.E3 → KhesinCorrected.E3 := fun x => L.symm (A (L x))
  have ha : ContDiff ℝ 1 a := L.symm.contDiff.comp (hA.comp L.contDiff)
  have key : ∀ (B : R3 → R3) (hB : Differentiable ℝ B) (x v : KhesinCorrected.E3),
      fderiv ℝ (fun x => L.symm (B (L x))) x v = L.symm (fderiv ℝ B (L x) (L v)) :=
          fun B hB x v => by
    have h := (L.symm.toContinuousLinearMap.hasFDerivAt (x := B (L x))).comp x
      ((hB (L x)).hasFDerivAt.comp x L.toContinuousLinearMap.hasFDerivAt)
    exact congrArg (fun T => T v) h.fderiv
  have h1 : curlE a = fun x => L.symm (curl A (L x)) := by
    funext x
    rw [curl_eq_classical (hA.differentiable one_ne_zero _)]
    have h2 := key A (hA.differentiable one_ne_zero) x
    ext i
    fin_cases i <;> · simp only [curlE, pd, a, h2]; rfl
  have h3 := divE_curlE ha (by rw [h1]; exact L.symm.contDiff.comp (hJ.comp L.contDiff)) (L.symm y)
  rw [h1] at h3
  simp only [ArnoldSphere.divE, key _ (hJ.differentiable one_ne_zero), L.apply_symm_apply] at h3
  exact h3

end

end MathlibExt.KhesinClosed
