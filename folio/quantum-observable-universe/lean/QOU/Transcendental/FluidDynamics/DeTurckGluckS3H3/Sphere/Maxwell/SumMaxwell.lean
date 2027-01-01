import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell.ContDot
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell.TendstoTr
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell.Trd

/-!
# Properties of the Biot–Savart integral on the 3-sphere: `sum_maxwell`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell`.

Archimedean step: T3 `sum_maxwell`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {V : S3 → T3}

/-- **Maxwell's equation**, with the potential in the form of `conv_pot`. -/
theorem sum_maxwell (h : CDiff 1 V) (y : S3) :
    curl (conv (kerL 1) V) y - grad (conv (dotL kQ) V) y = (4 * π ^ 2) • V y := by
  have hU : Continuous (tr V y) := (h.hasFlow y).cont
  have hW : ∀ a, Continuous (tr' V y a) := (h.hasFlow y).cont'
  have hK := fun a => integrable_apply (integrable_kerL 1) (hW a)
  have hQ := fun a => integrable_apply integrable_Q (hW a)
  have hB := integrable_apply (integrable_kerL 1) hU
  have hK' : ∀ a, Integrable (fun z => cross (bas a) (kerL 1 z (tr' V y a z))) vol := fun a => (crossL (bas a)).integrable_comp (hK a)
  have hQ' : ∀ a, Integrable (fun z => dotL kQ z (tr' V y a z) • bas a) vol := fun a => (hQ a).smul_const _
  let F' : Fin 3 → S3 → T3 := fun a z => cross (bas a) (ker' 1 a z (tr V y z) (tr' V y a z)) -
    (((2 * kP (re z) + re z * kP' (re z)) * -im z a) * inner ℝ (im z) (tr V y z) +
        kQ (re z) * (inner ℝ (im' a z) (tr V y z) + inner ℝ (im z) (tr' V y a z))) • bas a
  have e : ∀ᵐ z ∂vol, ∑ a, F' a z =
      ∑ a, (cross (bas a) (kerL 1 z (tr' V y a z)) - dotL kQ z (tr' V y a z) • bas a) - (2 : ℝ) • kerL 1 z (tr V y z) := by
    filter_upwards [ae_ne 1] with z hz
    exact sum_curl hz (fun a => tr' V y a z) (tr V y z)
  have hi := (integrable_finset_sum Finset.univ fun a _ => (hK' a).sub (hQ' a)).sub (hB.smul (2 : ℝ))
  have key := integral_sum (F := fun a z => cross (bas a) (ker 1 z (tr V y z)) - (kQ (re z) * inner ℝ (im z) (tr V y z)) • bas a)
    (F' := F') (v₀ := -((4 * π ^ 2) • V y)) (fun a => ?_) (fun a => ?_) (fun a z hz => ?_) (hi.congr (e.mono fun z hz => hz.symm)) ?_
  · have hs : ∫ z, (∑ a, (cross (bas a) (kerL 1 z (tr' V y a z)) - dotL kQ z (tr' V y a z) • bas a) - (2 : ℝ) • kerL 1 z (tr V y z)) ∂vol =
        ∑ a, (∫ z, cross (bas a) (kerL 1 z (tr' V y a z)) ∂vol - (∫ z, dotL kQ z (tr' V y a z) ∂vol) • bas a) -
          (2 : ℝ) • ∫ z, kerL 1 z (tr V y z) ∂vol := by
      have hX : Integrable (fun z => ∑ a, (cross (bas a) (kerL 1 z (tr' V y a z)) - dotL kQ z (tr' V y a z) • bas a)) vol :=
        integrable_finset_sum _ fun a _ => (hK' a).sub (hQ' a)
      have hY : Integrable (fun z => (2 : ℝ) • kerL 1 z (tr V y z)) vol := hB.smul (2 : ℝ)
      refine (integral_sub hX hY).trans ?_
      rw [integral_smul]
      congr 1
      refine (integral_finset_sum _ fun a _ => (hK' a).sub (hQ' a)).trans (Finset.sum_congr rfl fun a _ => ?_)
      exact (integral_sub (hK' a) (hQ' a)).trans (by rw [integral_smul_const])
    rw [integral_congr_ae e, hs, neg_neg] at key
    rw [← key, curl_eq, sub_right_comm]
    congr 1
    rw [grad, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [D_conv (integrable_kerL 1) h, D_conv integrable_Q h]
    congr 1
    exact ((crossL (bas a)).integral_comp_comm (hK a)).symm
  · exact ((crossL (bas a)).continuous.comp_continuousOn (continuousOn_ker hU 1)).sub
      ((continuousOn_kQ.mul (cont_dot continuous_im hU).continuousOn).smul continuousOn_const)
  · refine ((crossL (bas a)).continuous.comp_continuousOn (continuousOn_ker' hU (hW a) 1 a)).sub (ContinuousOn.fun_smul ?_ continuousOn_const)
    exact ((((continuousOn_const.mul continuousOn_kP).add (continuous_re.continuousOn.mul continuousOn_kP')).mul
      (continuous_im_apply a).neg.continuousOn).mul (cont_dot continuous_im hU).continuousOn).add
      (continuousOn_kQ.mul ((cont_dot (continuous_im' a) hU).add (cont_dot continuous_im (hW a))).continuousOn)
  · have h1 := (crossL (bas a)).hasFDerivAt.comp_hasDerivAt (0 : ℝ) (hasDerivAt_ker 1 a hz (trd h y a z))
    have h2 := ((hasDerivAt_comp_re a (hasDerivAt_kQ (re_lt hz))).mul ((hasDerivAt_im a z).inner ℝ (trd h y a z))).smul_const (bas a)
    refine (h1.sub h2).congr_deriv ?_
    simp only [flow_zero, F', crossL_apply]
    congr 3; ring
  · have e2 : ∀ z, z ≠ 1 → ∑ a, -im z a • (cross (bas a) (ker 1 z (tr V y z)) - (kQ (re z) * inner ℝ (im z) (tr V y z)) • bas a) =
        kJ (re z) • (re z ^ 2 • tr V y z + re z • cross (im z) (tr V y z) + (inner ℝ (im z) (tr V y z) : ℝ) • im z) +
          (re z • tr V y z + cross (im z) (tr V y z)) := fun z hz => by
      have r1 := rel_p hz
      have r3 := re_im z
      generalize tr V y z = v at *
      refine PiLp.ext fun i => ?_
      simp only [Fin.sum_univ_three, inner3, ker, kQ, PiLp.add_apply, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3,
        bas_apply]
      generalize kP (re z) = p at *
      generalize kJ (re z) = j at *
      generalize re z = c at *
      generalize im z = Z at *
      fin_cases i <;> simp <;> grind
    have t1 := tendsto_tr hU
    have t2 : Tendsto (fun z => cross (im z) (tr V y z)) (𝓝[≠] 1) (𝓝 0) := by
      have := (continuous_cross.tendsto (0, V y)).comp (tendsto_im.prodMk_nhds t1)
      rwa [show cross (0 : T3) (V y) = 0 by ext i; simp [cross_apply3]] at this
    have t3 : Tendsto (fun z => (inner ℝ (im z) (tr V y z) : ℝ)) (𝓝[≠] 1) (𝓝 0) := by
      have := Filter.Tendsto.inner (𝕜 := ℝ) tendsto_im t1
      rwa [inner_zero_left] at this
    have T := (tendsto_flux_J.smul ((((tendsto_re.pow 2).smul t1).add (tendsto_re.smul t2)).add (t3.smul tendsto_im))).add
      (tendsto_flux_inv.smul ((tendsto_re.smul t1).add t2))
    simp only [one_pow, one_smul, smul_zero, add_zero, zero_smul, neg_smul] at T
    refine T.congr' (eventually_mem_nhdsWithin.mono fun z hz => ?_)
    beta_reduce
    rw [e2 z hz]
    simp only [smul_add, smul_smul, mul_assoc]

end QOU.FluidDynamics.S3
