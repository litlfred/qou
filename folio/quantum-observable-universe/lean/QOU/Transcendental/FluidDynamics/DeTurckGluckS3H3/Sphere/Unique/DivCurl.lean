import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Unique.CDiffCurl
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Unique.CDiffD
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Unique.CDiffSub
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Unique.CDiffSum
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Unique.DD

/-!
# DeTurck–Gluck, Theorem 2, on the 3-sphere: `div_curl`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Unique`.

Archimedean step: T3 `div_curl`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- **The curl has no divergence.** -/
theorem div_curl {V : S3 → T3} (h : CDiff 2 V) (y : S3) : div (curl V) y = 0 := by
  have h1 : CDiff 1 V := h.mono (by norm_num)
  have e : ∀ i, S3.D (curl V) y (bas i) = ∑ a, cross (bas a) (S3.D (fun y => S3.D V y (bas a)) y (bas i)) - (2 : ℝ) • S3.D V y (bas i) :=
    fun i => by
      refine ((h.curl (m := 1) (by norm_num)).hasDerivAt_mul_flow i y).unique ?_
      have k := (HasDerivAt.sum (u := Finset.univ) fun a _ => (crossL (bas a)).hasFDerivAt.comp_hasDerivAt (0 : ℝ)
        ((h.D (m := 1) (by norm_num) (bas a)).hasDerivAt_mul_flow i y)).sub ((h1.hasDerivAt_mul_flow i y).const_smul (2 : ℝ))
      refine k.congr_of_eventuallyEq (Eventually.of_forall fun s => ?_)
      simp [curl_eq, crossL_apply]
  have c01 := D_D h 0 1 y
  have c12 := D_D h 1 2 y
  have c20 := D_D h 2 0 y
  have b01 : cross (bas 0) (bas 1) = bas 2 := by ext i; fin_cases i <;> simp [cross_apply3, bas_apply]
  have b12 : cross (bas 1) (bas 2) = bas 0 := by ext i; fin_cases i <;> simp [cross_apply3, bas_apply]
  have b20 : cross (bas 2) (bas 0) = bas 1 := by ext i; fin_cases i <;> simp [cross_apply3, bas_apply]
  rw [b01] at c01
  rw [b12] at c12
  rw [b20] at c20
  have d01 := congrArg (fun v : T3 => v 2) c01
  have d12 := congrArg (fun v : T3 => v 0) c12
  have d20 := congrArg (fun v : T3 => v 1) c20
  rw [div_eq]
  simp only [e, Fin.sum_univ_three, PiLp.add_apply, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3, bas_apply] at *
  simp at *
  linarith

end QOU.FluidDynamics.S3
