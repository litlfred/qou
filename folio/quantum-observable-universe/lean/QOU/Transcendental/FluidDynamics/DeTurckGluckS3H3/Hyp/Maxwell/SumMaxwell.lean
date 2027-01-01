import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.ChOne
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.ContinuousGchPrime
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.ContinuousOnKer
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.ContinuousOnKerPrime
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.CurlEq
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.DhyOne
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.FluxKq
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.GchOne
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.HyOne
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.IntegrableApply
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.IntegralSum
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.KerZero
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.SuppOf
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.TendstoOfContinuous
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.Trd

/-!
# Properties of the Biot–Savart integral in hyperbolic space: `sum_maxwell`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell`.

Archimedean step: T3 `sum_maxwell`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {V : H3 → T3}

/-- **Maxwell's equation**, with the potential in the form of `conv_pot`. -/
theorem sum_maxwell (h : CDiff 1 V) (hs : HasCompactSupport V) (y : H3) :
    curl (conv kerL V) y - grad (conv (dotL kq) V) y = (4 * π) • V y := by
  have hU : Continuous (tr V y) := (h.hasFlow y).cont
  have hW : ∀ a, Continuous (tr' V y a) := (h.hasFlow y).cont'
  have sU : HasCompactSupport (tr V y) := isCompact_tsupport_mul hs y
  have sW : ∀ a, HasCompactSupport (tr' V y a) := (h.hasFlow y).hasCompactSupport flows sU
  have hK := fun a => integrable_apply locallyIntegrable_kerL (hW a) (sW a)
  have hQ := fun a => integrable_apply locallyIntegrable_dotL (hW a) (sW a)
  have hB := integrable_apply locallyIntegrable_kerL hU sU
  have hK' : ∀ a, Integrable (fun x => cross (bas a) (kerL x (tr' V y a x))) vol := fun a => (crossL (bas a)).integrable_comp (hK a)
  have hQ' : ∀ a, Integrable (fun x => dotL kq x (tr' V y a x) • bas a) vol := fun a => (hQ a).smul_const _
  let F' : Fin 3 → H3 → T3 := fun a x => cross (bas a) (ker' a x (tr V y x) (tr' V y a x)) -
    ((kq' (ch x) * hy x a) * inner ℝ (gch x) (tr V y x) +
        kq (ch x) * (inner ℝ (gch' a x) (tr V y x) + inner ℝ (gch x) (tr' V y a x))) • bas a
  have e : ∀ᵐ x ∂vol, ∑ a, F' a x =
      ∑ a, (cross (bas a) (kerL x (tr' V y a x)) - dotL kq x (tr' V y a x) • bas a) + crossL.flip e (kerL x (tr V y x)) := by
    filter_upwards [ae_ne 1] with x hx
    have := sum_curl hx (fun a => tr' V y a x) (tr V y x)
    simp only [kerL_apply] at this ⊢
    exact this
  have hX : Integrable (fun x => ∑ a, (cross (bas a) (kerL x (tr' V y a x)) - dotL kq x (tr' V y a x) • bas a)) vol :=
    integrable_finset_sum _ fun a _ => (hK' a).sub (hQ' a)
  have hY : Integrable (fun x => crossL.flip H3.e (kerL x (tr V y x))) vol := (crossL.flip H3.e).integrable_comp hB
  have cg : Continuous fun x => (inner ℝ (gch x) (tr V y x) : ℝ) := continuous_gch.inner hU
  have key := integral_sum (F := fun a x => cross (bas a) (ker x (tr V y x)) - (kq (ch x) * inner ℝ (gch x) (tr V y x)) • bas a)
    (F' := F') (v₀ := -((4 * π) • V y)) (fun a => ?_) (fun a => ?_) (fun a x hx => ?_) (fun a => supp_of sU fun x hx => ?_)
    ((hX.add hY).congr (e.mono fun x hx => hx.symm)) ?_
  · have hs' : ∫ x, (∑ a, (cross (bas a) (kerL x (tr' V y a x)) - dotL kq x (tr' V y a x) • bas a) + crossL.flip H3.e (kerL x (tr V y x))) ∂vol =
        ∑ a, (∫ x, cross (bas a) (kerL x (tr' V y a x)) ∂vol - (∫ x, dotL kq x (tr' V y a x) ∂vol) • bas a) +
          cross (∫ x, kerL x (tr V y x) ∂vol) H3.e := by
      refine (integral_add hX hY).trans ?_
      rw [(crossL.flip H3.e).integral_comp_comm hB]
      congr 1
      refine (integral_finset_sum _ fun a _ => (hK' a).sub (hQ' a)).trans (Finset.sum_congr rfl fun a _ => ?_)
      exact (integral_sub (hK' a) (hQ' a)).trans (by rw [integral_smul_const])
    rw [integral_congr_ae e, hs', neg_neg] at key
    rw [← key, curl_eq, add_sub_right_comm]
    congr 1
    rw [grad, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [D_conv locallyIntegrable_kerL h hs, D_conv locallyIntegrable_dotL h hs]
    congr 1
    exact ((crossL (bas a)).integral_comp_comm (hK a)).symm
  · exact ((crossL (bas a)).continuous.comp_continuousOn (continuousOn_ker hU)).sub
      ((continuousOn_kq.mul cg.continuousOn).smul continuousOn_const)
  · refine ((crossL (bas a)).continuous.comp_continuousOn (continuousOn_ker' hU (hW a) a)).sub (ContinuousOn.fun_smul ?_ continuousOn_const)
    exact ((continuousOn_kq'.mul (continuous_hy_apply a).continuousOn).mul cg.continuousOn).add
      (continuousOn_kq.mul (((continuous_gch' a).inner hU).add (continuous_gch.inner (hW a))).continuousOn)
  · have h1 := (crossL (bas a)).hasFDerivAt.comp_hasDerivAt (0 : ℝ) (hasDerivAt_ker a hx (trd h y a x))
    have h2 := ((hasDerivAt_comp_ch a (hasDerivAt_kq (one_lt_ch hx))).mul ((hasDerivAt_gch a x).inner ℝ (trd h y a x))).smul_const (bas a)
    refine (h1.sub h2).congr_deriv ?_
    simp only [flow_zero, F', crossL_apply]
    congr 3; ring
  · beta_reduce
    rw [hx, ker_zero, inner_zero_right, mul_zero, zero_smul, sub_zero, ← crossL_apply, map_zero]
  · -- the flux
    have e2 : ∀ x, ∑ a, hy x a • (cross (bas a) (ker x (tr V y x)) - (kq (ch x) * inner ℝ (gch x) (tr V y x)) • bas a) =
        (kq (ch x) * (ch x ^ 2 - 1)) • -(dhy x (tr V y x)) + (kq (ch x) * (ch x ^ 2 - 1)) • ((1 - ch x) • dhy x (tr V y x)
          + (inner ℝ (gch x) (tr V y x) : ℝ) • hy x) := fun x => by
      have h2 := t_mul x
      have h3 := ch_sq x
      generalize tr V y x = v at *
      refine PiLp.ext fun i => ?_
      simp only [Fin.sum_univ_three, inner3, ker, kp, dhy, gch, PiLp.add_apply, PiLp.sub_apply, PiLp.smul_apply, PiLp.neg_apply,
        smul_eq_mul, cross_apply3, bas_apply]
      generalize kq (ch x) = q at *
      generalize ch x = c at *
      generalize hy x = Y at *
      generalize x.t = t at *
      fin_cases i <;> simp <;> grind
    have t1 : Tendsto (fun x => dhy x (tr V y x)) (𝓝[≠] 1) (𝓝 (V y)) := by
      have := tendsto_of_continuous (continuous_dhy hU)
      simpa only [dhy_one, tr, mul_one] using this
    have t2 : Tendsto (fun x => (1 - ch x) • dhy x (tr V y x) + (inner ℝ (gch x) (tr V y x) : ℝ) • hy x) (𝓝[≠] 1) (𝓝 0) := by
      have := tendsto_of_continuous (((continuous_const (y := (1 : ℝ))).fun_sub continuous_ch |>.fun_smul (continuous_dhy hU)).fun_add
        (cg.fun_smul continuous_hy))
      simpa [ch_one, gch_one, hy_one] using this
    have T := (t1.neg.add t2).const_smul (4 * π)
    rw [add_zero, smul_neg] at T
    refine T.congr' (eventually_mem_nhdsWithin.mono fun x hx => ?_)
    beta_reduce
    rw [e2 x, ← smul_add, smul_smul, flux_kq hx]

end QOU.FluidDynamics.H3
