import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Unique.Defs

/-!
# Fields of finite energy without divergence and curl on `H³` are zero: `hasFlow_stress`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Unique`.

Archimedean step: T3 `hasFlow_stress`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {W : H3 → T3}

lemma hasFlow_stress (h : CDiff 1 W) {ψ ψ' : ℝ → ℝ} (hψ : ∀ c, 1 ≤ c → HasDerivAt ψ (ψ' c) c) (cψ : Continuous fun x : H3 => ψ (ch x))
    (cψ' : Continuous fun x : H3 => ψ' (ch x)) :
    HasFlow flow (fun x => ψ (ch x) • stress W x) fun a x => (ψ' (ch x) * hy x a) • stress W x +
      ψ (ch x) • stress' W x (D W x (fr a x)) (gch' a x) := by
  have hW : HasFlow flow W fun a x => D W x (fr a x) := by simpa only [one_mul] using h.hasFlow 1
  have c1 := hW.cont
  have c2 := continuous_gch
  have c3 : Continuous (stress W) := ((c1.inner c2).fun_smul c1).fun_sub (((c1.inner c1).div_const 2).fun_smul c2)
  refine ⟨cψ.fun_smul c3, fun a => ?_, fun a x => ?_⟩
  · have c4 := hW.cont' a
    have c5 := continuous_gch' a
    exact ((cψ'.fun_mul (continuous_hy_apply a)).fun_smul c3).fun_add (cψ.fun_smul (((((c1.inner c5).fun_add (c4.inner c2)).fun_smul c1).fun_add
      ((c1.inner c2).fun_smul c4)).fun_sub ((c1.inner c4).fun_smul c2) |>.fun_sub (((c1.inner c1).div_const 2).fun_smul c5)))
  · have d1 := hW.deriv a x
    have d2 := hasDerivAt_gch a x
    have d3 := ((d1.inner ℝ d2).smul d1).sub (((d1.inner ℝ d1).div_const 2).smul d2)
    refine ((hasDerivAt_comp_ch a (hψ _ (one_le_ch x))).smul d3).congr_deriv ?_
    simp only [flow_zero, Pi.sub_apply, Pi.smul_apply', stress, stress', real_inner_comm (W x) (D W x (fr a x))]
    module

end QOU.FluidDynamics.H3
