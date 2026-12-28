import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.Calculus.Deriv.Inv

/-!
# The Laplace integral of a constant, in the variable `1/t`

One step of the chain in `CauchyHeine.lean`.

For `Re δ > 0` the integral of `e^{−δ/t} t⁻²` over `0 < t ≤ r` is `e^{−δ/r}/δ`, because `e^{−δ/t}/δ` is a
primitive that tends to `0` at `0⁺`.

Archimedean step: T3 integral_exp_div
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- `∫₀ʳ e^{−δ/t} t⁻² dt = e^{−δ/r}/δ` for `Re δ > 0`, and the integrand is integrable. -/
theorem integral_exp_div {r : ℝ} (hr : 0 < r) {δ : ℂ} (hδ : 0 < δ.re) :
    IntegrableOn (fun t : ℝ => exp (-(δ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) (Ioc 0 r) ∧
      ∫ t in Ioc 0 r, exp (-(δ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2 = exp (-(δ * (r : ℂ)⁻¹)) / δ := by
  have hδ0 : δ ≠ 0 := by rintro rfl; simp at hδ
  have nre : ∀ t : ℝ, ‖exp (-(δ * (t : ℂ)⁻¹))‖ = Real.exp (-(δ.re * t⁻¹)) := fun t => by
    rw [norm_exp, neg_re, ← ofReal_inv, re_mul_ofReal]
  have c : ContinuousOn (fun t : ℝ => exp (-(δ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) (Ioc 0 r) := fun t ht => by
    have : (t : ℂ) ≠ 0 := by exact_mod_cast ht.1.ne'
    exact ContinuousAt.continuousWithinAt (by fun_prop (disch := assumption))
  have i : IntegrableOn (fun t : ℝ => exp (-(δ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) (Ioc 0 r) := by
    refine (integrableOn_const (C := 2 / δ.re ^ 2) (by simp)).mono' (c.aestronglyMeasurable measurableSet_Ioc)
      ((ae_restrict_iff' measurableSet_Ioc).2 (Eventually.of_forall fun t ht => ?_))
    have hx : 0 < δ.re * t⁻¹ := mul_pos hδ (inv_pos.2 ht.1)
    have h1 := Real.pow_div_factorial_le_exp (δ.re * t⁻¹) hx.le 2
    rw [norm_mul, nre, norm_pow, norm_inv, norm_real, Real.norm_of_nonneg ht.1.le, Real.exp_neg,
      le_div_iff₀ (by positivity), inv_mul_eq_div, div_mul_eq_mul_div, div_le_iff₀ (Real.exp_pos _)]
    simp only [Nat.factorial, Nat.succ_eq_add_one, mul_one, Nat.cast_mul] at h1
    rw [mul_pow] at h1
    nlinarith
  refine ⟨i, ?_⟩
  have d : ∀ t ∈ Ioo 0 r, HasDerivAt (fun t : ℝ => exp (-(δ * (t : ℂ)⁻¹)) / δ)
      (exp (-(δ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) t := fun t ht => by
    have h0 : (t : ℂ) ≠ 0 := by exact_mod_cast ht.1.ne'
    have h1 := (((hasDerivAt_inv h0).comp_ofReal.const_mul δ).neg.cexp).div_const δ
    refine h1.congr_deriv ?_
    simp only [Pi.neg_apply]
    field_simp
  have t0 : Tendsto (fun t : ℝ => exp (-(δ * (t : ℂ)⁻¹)) / δ) (𝓝[>] 0) (𝓝 0) := by
    rw [tendsto_zero_iff_norm_tendsto_zero]
    simp only [norm_div, nre]
    have h1 : Tendsto (fun t : ℝ => -(δ.re * t⁻¹)) (𝓝[>] 0) atBot :=
      tendsto_neg_atTop_atBot.comp (tendsto_inv_nhdsGT_zero.const_mul_atTop hδ)
    simpa using (Real.tendsto_exp_atBot.comp h1).div_const ‖δ‖
  have t1 : Tendsto (fun t : ℝ => exp (-(δ * (t : ℂ)⁻¹)) / δ) (𝓝[<] r)
      (𝓝 (exp (-(δ * (r : ℂ)⁻¹)) / δ)) := by
    have h0 : (r : ℂ) ≠ 0 := by exact_mod_cast hr.ne'
    have : ContinuousAt (fun t : ℝ => exp (-(δ * (t : ℂ)⁻¹)) / δ) r := by
      fun_prop (disch := assumption)
    exact this.tendsto.mono_left nhdsWithin_le_nhds
  rw [← intervalIntegral.integral_of_le hr.le,
    intervalIntegral.integral_eq_sub_of_hasDerivAt_of_tendsto hr d
      ((intervalIntegrable_iff_integrableOn_Ioc_of_le hr.le).2 i) t0 t1, sub_zero]

end Complex.CauchyHeine
