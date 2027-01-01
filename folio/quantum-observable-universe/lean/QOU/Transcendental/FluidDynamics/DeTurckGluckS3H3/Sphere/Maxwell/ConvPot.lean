import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell.ContinuousRotPrime
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell.IntegrableCJ
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell.TendstoTr
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell.Trd

/-!
# Properties of the Biot–Savart integral on the 3-sphere: `conv_pot`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell`.

Archimedean step: T3 `conv_pot`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {V : S3 → T3}

/-- **The potential is a convolution.** -/
theorem conv_pot (h : CDiff 1 V) (y : S3) : pot V y = -(1 / (4 * π ^ 2)) * conv (dotL kQ) V y := by
  have hU : Continuous (tr V y) := (h.hasFlow y).cont
  have hW : ∀ a, Continuous (tr' V y a) := (h.hasFlow y).cont'
  have hrot : ∀ {W : S3 → T3}, Continuous W → Continuous fun z => rot z (W z) := fun {W} hW =>
    continuous_rot.comp (f := fun z : S3 => (z, W z)) (continuous_id.prodMk hW)
  have hdiv : Continuous fun z => div V (y * z) := by
    simp only [div_eq]
    exact continuous_finset_sum _ fun a _ => (EuclideanSpace.proj (𝕜 := ℝ) a).continuous.comp
      (h.continuous_D.comp ((continuous_const.mul continuous_id).prodMk continuous_const))
  let F' : Fin 3 → S3 → ℝ := fun a z => (kJ (re z) + re z * kP (re z)) * -im z a * rot z (tr V y z) a +
    re z * kJ (re z) * rot' a z (tr V y z) (tr' V y a z) a
  have e : ∀ z, ∑ a, F' a z = re z * kJ (re z) * div V (y * z) - dotL kQ z (tr V y z) := fun z => by
    have h1 := sum_rot (z := z) (fun a => tr' V y a z) (tr V y z)
    have h2 := inner_rot (z := z) (tr V y z)
    have h3 := sum_rot_conj z fun a => D V (y * z) (bas a)
    have h4 : ∑ a, rot z (tr' V y a z) a = div V (y * z) := by
      rw [div_eq, ← h3]; exact Finset.sum_congr rfl fun a _ => by rw [← D_eq_sum]
    rw [h4] at h1
    rw [dotL_apply, ← h1, ← h2, kQ]
    simp only [F', Fin.sum_univ_three]; ring
  have i1 : Integrable (fun z => re z * kJ (re z) * div V (y * z)) vol := by
    exact integrable_apply (K := fun z => (re z * kJ (re z)) • ContinuousLinearMap.id ℝ ℝ) (integrable_cJ.smul_const _) hdiv
  have i2 := integrable_apply integrable_Q hU
  have hr' := fun a => continuous_rot' hU (hW a) a
  have key := integral_sum (F := fun a z => re z * kJ (re z) * rot z (tr V y z) a) (F' := F') (v₀ := 0) (fun a => ?_) (fun a => ?_)
    (fun a z hz => ?_) (by simpa only [e, Pi.sub_def] using i1.sub i2) ?_
  · simp only [e] at key
    rw [integral_sub i1 i2, neg_zero, sub_eq_zero] at key
    rw [pot_eq, key]; rfl
  · exact (continuous_re.continuousOn.mul continuousOn_kJ).mul
      ((EuclideanSpace.proj (𝕜 := ℝ) a).continuous.comp (hrot hU)).continuousOn
  · exact (((continuousOn_kJ.add (continuous_re.continuousOn.mul continuousOn_kP)).mul (continuous_im_apply a).neg.continuousOn).mul
      ((EuclideanSpace.proj (𝕜 := ℝ) a).continuous.comp (hrot hU)).continuousOn).add
      ((continuous_re.continuousOn.mul continuousOn_kJ).mul ((EuclideanSpace.proj (𝕜 := ℝ) a).continuous.comp (hr' a)).continuousOn)
  · refine (((hasDerivAt_re a z).mul (hasDerivAt_comp_re a (hasDerivAt_kJ (re_lt hz)))).mul
      (hasDerivAt_coord' (hasDerivAt_rot a z (trd h y a z)) a)).congr_deriv ?_
    simp only [flow_zero, F', Pi.mul_apply]; ring
  · have t1 := tendsto_tr hU
    have t3 : Tendsto (fun z => (inner ℝ (im z) (tr V y z) : ℝ)) (𝓝[≠] 1) (𝓝 0) := by
      have := Filter.Tendsto.inner (𝕜 := ℝ) tendsto_im t1
      rwa [inner_zero_left] at this
    have T := tendsto_flux_J.mul (tendsto_re.mul t3).neg
    simp only [mul_zero, neg_zero] at T
    refine T.congr fun z => ?_
    have h2 := inner_rot (z := z) (tr V y z)
    rw [← h2]; simp only [Fin.sum_univ_three, smul_eq_mul]; ring

end QOU.FluidDynamics.S3
