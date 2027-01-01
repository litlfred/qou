import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff.ArgLarge
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff.ArgOneNhds
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff.ContinuousCuPrime
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff.ContinuousOnFlux
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff.CuOne
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff.CuZero
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff.FluxPos
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff.HasCompactSupportCuPrime
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff.HasFlowCu
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff.IntegralCuFlux

/-!
# Cutoff functions at the identity of hyperbolic space: `isCut`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff`.

Archimedean step: T2 `isCut`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

/-- **The cutoff functions.** -/
theorem isCut : Cut flow vol (fun a x => hy x a) flux (fun n x => cu n (ch x)) fun n x => cu' n (ch x) where
  flow := hasFlow_cu
  zero n := (arg_one_nhds n).mono fun _ h => (cu_zero n h).1
  zero' n := (arg_one_nhds n).mono fun _ h => (cu_zero n h).2
  bound n x := by rw [cu, abs_of_nonneg (smoothTransition.nonneg _)]; exact smoothTransition.le_one _
  one x hx := (arg_large (sub_pos.2 (one_lt_ch hx))).mono fun n h => (cu_one n h).1
  nonneg n x := by
    by_cases hx : x = 1
    · subst hx; rw [(cu_zero n (arg_one_nhds n).self_of_nhds).2, zero_mul]
    · exact mul_nonneg (mul_nonneg (by positivity) (S3.deriv_st_nonneg _)) (flux_pos hx).le
  int n := (continuous_cut ((continuous_cu' n).comp continuous_ch) ((arg_one_nhds n).mono fun _ h => (cu_zero n h).2)
    continuousOn_flux).integrable_of_hasCompactSupport (hasCompactSupport_cu' n).mul_right
  lim := tendsto_const_nhds.congr' ((eventually_ge_atTop 1).mono fun n hn => (integral_cu_flux n hn).symm)
  shrink U hU := by
    obtain ⟨ε, hε, h⟩ := Metric.mem_nhds_iff.1 hU
    filter_upwards [arg_large (sub_pos.2 (one_lt_cosh.2 hε.ne'))] with n hn x hx
    refine (cu_one n (hn.trans_le ?_)).2
    have := fun h' => hx (h ((mem_ball_iff_ch hε).2 h'))
    linarith [not_lt.1 this]
  crit a x h := by
    by_cases hx : x = 1
    · subst hx; fin_cases a <;> simp [hy, one_z, one_t]
    · exact absurd h (flux_pos hx).ne'

end QOU.FluidDynamics.H3
