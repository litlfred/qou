import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Unique.CDiffCrossC
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Unique.CDiffCurl
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Unique.CDiffD
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Unique.CDiffSub
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Unique.IntegralDiv

/-!
# DeTurck–Gluck, Theorem 2, on the 3-sphere: `integral_curl`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Unique`.

Archimedean step: T3 `integral_curl`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- **The curl is symmetric.** -/
theorem integral_curl {B C : S3 → T3} (hB : CDiff 1 B) (hC : CDiff 1 C) :
    ∫ z, (inner ℝ (C z) (curl B z) : ℝ) ∂vol = ∫ z, (inner ℝ (curl C z) (B z) : ℝ) ∂vol := by
  have cc : ∀ {X : S3 → T3}, CDiff 1 X → Continuous (curl X) := fun {X} h => by
    have : curl X = fun y => ∑ a, cross (bas a) (D X y (bas a)) - (2 : ℝ) • X y := funext (curl_eq X)
    rw [this]
    exact (continuous_finset_sum _ fun a _ => continuous_crossC continuous_const
      (h.continuous_D.comp (continuous_id.prodMk continuous_const))).sub (h.continuous.fun_const_smul 2)
  rw [← sub_eq_zero, ← integral_sub (integrable_of_continuous (hC.continuous.inner (cc hB)))
    (integrable_of_continuous ((cc hC).inner hB.continuous)), ← integral_div (hB.crossC hC)]
  refine integral_congr_ae (Eventually.of_forall fun y => ?_)
  have e : ∀ a, D (fun y => cross (B y) (C y)) y (bas a) = cross (D B y (bas a)) (C y) + cross (B y) (D C y (bas a)) := fun a => by
    refine ((hB.crossC hC).hasDerivAt_mul_flow a y).unique ?_
    have := hasDerivAt_cross (hB.hasDerivAt_mul_flow a y) (hC.hasDerivAt_mul_flow a y)
    simpa only [mul_flow_zero] using this
  beta_reduce
  rw [div_eq, curl_eq, curl_eq]
  simp only [e, Fin.sum_univ_three, inner3, PiLp.add_apply, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3, bas_apply]
  simp
  ring

end QOU.FluidDynamics.S3
