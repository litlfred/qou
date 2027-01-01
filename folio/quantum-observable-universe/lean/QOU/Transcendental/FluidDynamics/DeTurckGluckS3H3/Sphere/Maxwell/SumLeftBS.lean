import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell.ContDot
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell.TendstoTr
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell.Trd

/-!
# Properties of the Biot–Savart integral on the 3-sphere: `sum_leftBS`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell`.

Archimedean step: T3 `sum_leftBS`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {V : S3 → T3}

/-- **The two formulas agree.** -/
theorem sum_leftBS (h : CDiff 1 V) (y : S3) : leftBS V y = BS V y := by
  have hU : Continuous (tr V y) := (h.hasFlow y).cont
  have hW : ∀ a, Continuous (tr' V y a) := (h.hasFlow y).cont'
  have hJ := fun a => integrable_apply integrable_J (hW a)
  have hB := integrable_apply (integrable_kerL 1) hU
  have hV : Integrable (tr V y) vol := integrable_of_continuous hU
  have hQ : Integrable (fun z => kQ (re z) • cross (im z) (tr V y z)) vol := by
    obtain ⟨C, hC⟩ := (HasCompactSupport.of_compactSpace (tr V y)).exists_bound_of_continuous hU
    have hC0 := (norm_nonneg _).trans (hC 1)
    refine integrable_of_bound (C := (π + 1) * (‖crossL‖ * C)) (aesm_of_continuousOn
      (continuousOn_kQ.smul (continuous_crossC continuous_im hU).continuousOn)) fun z h1 h2 => ?_
    have b1 : ‖cross (im z) (tr V y z)‖ ≤ ‖crossL‖ * ‖im z‖ * C :=
      (crossL.le_opNorm₂ (im z) (tr V y z)).trans (mul_le_mul_of_nonneg_left (hC z) (by positivity))
    rw [norm_smul, Real.norm_eq_abs]
    calc _ ≤ |kQ (re z)| * (‖crossL‖ * ‖im z‖ * C) * ‖im z‖ ^ 2 := by gcongr
      _ = |kQ (re z)| * ‖im z‖ * ‖im z‖ ^ 2 * (‖crossL‖ * C) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_right (abs_Q_mul h1 h2) (by positivity)
  have e : ∀ z, z ≠ 1 → ∑ a, (kP (re z) * -im z a * inner ℝ (im z) (tr V y z) +
        kJ (re z) * (inner ℝ (im' a z) (tr V y z) + inner ℝ (im z) (tr' V y a z))) • bas a =
      (kQ (re z) • cross (im z) (tr V y z) - tr V y z - kerL 1 z (tr V y z)) + ∑ a, dotL kJ z (tr' V y a z) • bas a := fun z hz => by
    rw [kerL_apply, ← sum_left hz, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [← add_smul, dotL_apply]; congr 1; ring
  have i1 := (hQ.sub hV).sub hB
  have i2 := integrable_finset_sum (μ := vol) Finset.univ fun a _ => (hJ a).smul_const (bas a)
  have key := integral_sum (F := fun a z => (kJ (re z) * inner ℝ (im z) (tr V y z)) • bas a)
    (F' := fun a z => (kP (re z) * -im z a * inner ℝ (im z) (tr V y z) +
        kJ (re z) * (inner ℝ (im' a z) (tr V y z) + inner ℝ (im z) (tr' V y a z))) • bas a) (v₀ := 0)
    (fun a => (continuousOn_kJ.mul (cont_dot continuous_im hU).continuousOn).smul continuousOn_const)
    (fun a => (((continuousOn_kP.mul (continuous_im_apply a).neg.continuousOn).mul (cont_dot continuous_im hU).continuousOn).add
      (continuousOn_kJ.mul ((cont_dot (continuous_im' a) hU).add (cont_dot continuous_im (hW a))).continuousOn)).smul continuousOn_const)
    (fun a z hz => ?_) ((i1.add i2).congr ((ae_ne 1).mono fun z hz => (e z hz).symm)) ?_
  · have hs : ∫ z, ((kQ (re z) • cross (im z) (tr V y z) - tr V y z - kerL 1 z (tr V y z)) + ∑ a, dotL kJ z (tr' V y a z) • bas a) ∂vol =
        (∫ z, kQ (re z) • cross (im z) (tr V y z) ∂vol - ∫ z, tr V y z ∂vol - ∫ z, kerL 1 z (tr V y z) ∂vol) +
          ∑ a, (∫ z, dotL kJ z (tr' V y a z) ∂vol) • bas a := by
      refine (integral_add i1 i2).trans (congrArg₂ _ ((integral_sub (hQ.sub hV) hB).trans (by rw [← integral_sub hQ hV]; rfl)) ?_)
      refine (integral_finset_sum _ fun a _ => (hJ a).smul_const (bas a)).trans (Finset.sum_congr rfl fun a _ => ?_)
      exact integral_smul_const _ _
    rw [neg_zero, integral_congr_ae ((ae_ne 1).mono e), hs] at key
    have hg : grad (fun y => ∫ x, inner ℝ (V x)
        (deriv (fun α => -(1 / (16 * π ^ 2)) * α * (2 * π - α)) (dist x y) • gradDist x y) ∂vol) y =
        (1 / (8 * π ^ 2)) • ∑ a, (∫ z, dotL kJ z (tr' V y a z) ∂vol) • bas a := by
      simp only [left_third, grad, Finset.smul_sum]
      refine Finset.sum_congr rfl fun a _ => ?_
      rw [← D_conv integrable_J h, smul_smul]
      congr 1
      have hc := (h.conv integrable_J).hasFDerivAt y
      exact congrArg (· (frame y.v (bas a))) (hc.const_mul (1 / (8 * π ^ 2))).fderiv
    have hv : ∫ x, V x ∂vol = ∫ z, tr V y z ∂vol := (integral_mul_left_eq_self V y).symm
    rw [leftBS, BS_eq, left_first, hg, hv]
    change _ = (1 / (4 * π ^ 2)) • ∫ z, kerL 1 z (tr V y z) ∂vol
    generalize ∑ a, (∫ z, dotL kJ z (tr' V y a z) ∂vol) • bas a = S at *
    have hS : S = -(∫ z, kQ (re z) • cross (im z) (tr V y z) ∂vol - ∫ z, tr V y z ∂vol - ∫ z, kerL 1 z (tr V y z) ∂vol) :=
      eq_neg_of_add_eq_zero_right key
    rw [hS]
    module
  · have h2 := ((hasDerivAt_comp_re a (hasDerivAt_kJ (re_lt hz))).mul ((hasDerivAt_im a z).inner ℝ (trd h y a z))).smul_const (bas a)
    refine h2.congr_deriv ?_
    simp only [flow_zero]
    congr 2; ring
  · have t1 := tendsto_tr hU
    have t3 : Tendsto (fun z => (inner ℝ (im z) (tr V y z) : ℝ)) (𝓝[≠] 1) (𝓝 0) := by
      have := Filter.Tendsto.inner (𝕜 := ℝ) tendsto_im t1
      rwa [inner_zero_left] at this
    have T := tendsto_flux_J.smul (t3.smul tendsto_im).neg
    simp only [smul_zero, neg_zero] at T
    refine T.congr fun z => ?_
    refine PiLp.ext fun i => ?_
    simp only [Fin.sum_univ_three, PiLp.add_apply, PiLp.smul_apply, PiLp.neg_apply, smul_eq_mul, bas_apply]
    fin_cases i <;> simp <;> ring

end QOU.FluidDynamics.S3
