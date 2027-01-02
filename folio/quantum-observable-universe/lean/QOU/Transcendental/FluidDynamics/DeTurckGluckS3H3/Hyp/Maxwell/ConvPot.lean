import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.ContinuousCoord
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.ContinuousRot
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.ContinuousRotPrime
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.DEqSum
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.DivEq
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.FluxKq
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.GchOne
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.IntegrableApply
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.IntegralSum
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.SumRotConj
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.SuppOf
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.TendstoOfContinuous
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.Trd

/-!
# Properties of the Biot–Savart integral in hyperbolic space: `conv_pot`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell`.

Archimedean step: T3 `conv_pot`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {V : H3 → T3}

/-- **The potential is a convolution.** -/
theorem conv_pot (h : CDiff 1 V) (hs : HasCompactSupport V) (y : H3) : pot V y = -(1 / (4 * π)) * conv (dotL kq) V y := by
  have hU : Continuous (tr V y) := (h.hasFlow y).cont
  have hW : ∀ a, Continuous (tr' V y a) := (h.hasFlow y).cont'
  have sU : HasCompactSupport (tr V y) := isCompact_tsupport_mul hs y
  have hdiv : Continuous fun x => div V (y * x) := by
    simp only [div_eq]
    exact (continuous_finset_sum _ fun a _ => continuous_coord
      (h.continuous_D.comp ((continuous_const.mul continuous_id).prodMk continuous_const)) a).sub
      (continuous_const.mul (continuous_coord hU 2))
  have hkf : ∀ x : H3, kf (ch x) = ch x * ((ch x ^ 2 - 1) * kq (ch x)) := fun x => rfl
  have ckf : ContinuousOn (fun x => kf (ch x)) {1}ᶜ :=
    continuous_ch.continuousOn.mul (((continuous_ch.pow 2).sub continuous_const).continuousOn.mul continuousOn_kq)
  let F' : Fin 3 → H3 → ℝ := fun a x => -kq (ch x) * hy x a * rot x (tr V y x) a + kf (ch x) * rot' a x (tr V y x) (tr' V y a x) a
  have hdiv0 : ∀ x, div V (y * x) = ∑ a, rot x (tr' V y a x) a - 2 * V (y * x) 2 := fun x => by
    rw [div_eq, ← sum_rot_conj x fun a => D V (y * x) (bas a)]
    congr 1
    exact Finset.sum_congr rfl fun a _ => by rw [← D_eq_sum]
  have e : ∀ x, ∑ a, F' a x = kf (ch x) * div V (y * x) - dotL kq x (tr V y x) := fun x => by
    have h1 := sum_rot (x := x) (fun a => tr' V y a x) (tr V y x)
    have h2 := inner_rot (x := x) (tr V y x)
    rw [← hdiv0] at h1
    rw [dotL_apply, ← h1, ← h2]
    simp only [F', Fin.sum_univ_three]; ring
  have sW : ∀ a, HasCompactSupport (tr' V y a) := (h.hasFlow y).hasCompactSupport flows sU
  have sdiv : HasCompactSupport fun x => div V (y * x) := by
    simp only [hdiv0]
    refine HasCompactSupport.sub ?_ (supp_of sU fun x hx => by rw [show V (y * x) = 0 from hx]; simp)
    simp only [Fin.sum_univ_three]
    have : ∀ a, HasCompactSupport fun x => rot x (tr' V y a x) a := fun a => supp_of (sW a) fun x hx => by
      rw [hx]; fin_cases a <;> simp [rot]
    exact ((this 0).add (this 1)).add (this 2)
  have ikf : LocallyIntegrable (fun x => kf (ch x)) vol := by
    refine locallyIntegrable_of_bound (g := fun x => ch x * ‖hy x‖) (aesm_of_continuousOn ckf) (continuous_ch.mul continuous_hy.norm) fun x hx => ?_
    rw [hkf, ← norm_hy_sq, Real.norm_of_nonneg (mul_nonneg (ch_pos x).le (mul_nonneg (sq_nonneg _) (kq_pos hx).le))]
    refine le_of_eq ?_
    calc _ = ch x * ‖hy x‖ * (kq (ch x) * ‖hy x‖ ^ 3) := by ring
      _ = _ := by rw [kq_mul hx, mul_one]
  have i1 : Integrable (fun x => kf (ch x) * div V (y * x)) vol := by
    refine integrable_apply (K := fun x => kf (ch x) • ContinuousLinearMap.id ℝ ℝ) (fun x => ?_) hdiv sdiv
    obtain ⟨U, hU, h⟩ := ikf x
    exact ⟨U, hU, h.smul_const _⟩
  have i2 := integrable_apply locallyIntegrable_dotL hU sU
  have hr' := fun a => continuous_rot' hU (hW a) a
  have key := integral_sum (F := fun a x => kf (ch x) * rot x (tr V y x) a) (F' := F') (v₀ := 0) (fun a => ?_) (fun a => ?_)
    (fun a x hx => ?_) (fun a => supp_of sU fun x hx => ?_) (by simpa only [e, Pi.sub_def] using i1.sub i2) ?_
  · simp only [e] at key
    rw [integral_sub i1 i2, neg_zero, sub_eq_zero] at key
    rw [pot_eq, key]; rfl
  · exact ckf.mul (continuous_coord (continuous_rot hU) a).continuousOn
  · exact ((continuousOn_kq.neg.mul (continuous_hy_apply a).continuousOn).mul (continuous_coord (continuous_rot hU) a).continuousOn).add
      (ckf.mul (continuous_coord (hr' a) a).continuousOn)
  · refine ((hasDerivAt_comp_ch a (hasDerivAt_kf (one_lt_ch hx))).mul
      (hasDerivAt_coord' (hasDerivAt_rot a x (trd h y a x)) a)).congr_deriv ?_
    simp only [flow_zero, F']
  · beta_reduce
    rw [hx]; fin_cases a <;> simp [rot]
  · have t2 := tendsto_of_continuous (continuous_ch.fun_mul (continuous_gch.inner hU) : Continuous fun x => ch x * (inner ℝ (gch x) (tr V y x) : ℝ))
    rw [gch_one, inner_zero_left, mul_zero] at t2
    have T := t2.const_mul (4 * π)
    rw [mul_zero] at T
    refine T.congr' (eventually_mem_nhdsWithin.mono fun x hx => ?_)
    have h2 := inner_rot (x := x) (tr V y x)
    beta_reduce
    rw [← h2, ← flux_kq hx, hkf]; simp only [Fin.sum_univ_three, smul_eq_mul]; ring

end QOU.FluidDynamics.H3
