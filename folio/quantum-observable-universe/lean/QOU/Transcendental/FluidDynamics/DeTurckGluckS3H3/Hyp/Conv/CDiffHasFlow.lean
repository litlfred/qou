import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.CDiffCompCurve
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.CDiffContinuous
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.CDiffContinuousD
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.ContinuousFr
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.Defs

/-!
# Convolutions in hyperbolic space: `hasFlow`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv`.

Archimedean step: T2 `hasFlow`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open scoped Pointwise

namespace QOU.FluidDynamics.H3

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {V : H3 → E}

/-- The derivative of `x ↦ V(y x)` along the flows. -/
lemma CDiff.hasFlow (h : CDiff 1 V) (y : H3) : HasFlow flow (fun x => V (y * x)) fun a x => D V (y * x) (fr a x) where
  cont := h.continuous.comp (continuous_const.mul continuous_id)
  cont' a := h.continuous_D.comp ((continuous_const.mul continuous_id).prodMk (continuous_fr a))
  deriv a x := by
    have hc : HasDerivAt (fun s => pos' (y * (flow a s * x))) ((y * x).t • fr a x) 0 := by
      obtain ⟨h0, h1, h2⟩ := hasDerivAt_flow a x
      have e := t_mul x
      have r0 := re_eq x
      have r1 := im_eq x
      refine hasDerivAt_coords fun i => ?_
      fin_cases i
      · have k := (h0.const_mul y.t).const_add y.z.re
        refine (k.congr_of_eventuallyEq (Eventually.of_forall fun s => ?_)).congr_deriv ?_
        · simp [pos', mul_z]
        · fin_cases a <;> simp [fr, mul_t, r0] <;> first | ring1 | (linear_combination -y.t * e)
      · have k := (h1.const_mul y.t).const_add y.z.im
        refine (k.congr_of_eventuallyEq (Eventually.of_forall fun s => ?_)).congr_deriv ?_
        · simp [pos', mul_z]
        · fin_cases a <;> simp [fr, mul_t, r1] <;> first | ring1 | (linear_combination -y.t * e)
      · refine ((h2.const_mul y.t).congr_of_eventuallyEq (Eventually.of_forall fun s => ?_)).congr_deriv ?_
        · simp [pos', mul_t]
        · fin_cases a <;> simp [fr, mul_t]
    have := h.comp_curve (c := fun s => y * (flow a s * x)) (t := 0) (b := fr a x) (by simpa only [flow_zero] using hc)
    simpa only [flow_zero] using this

end QOU.FluidDynamics.H3
