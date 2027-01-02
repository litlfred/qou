import QOU.Transcendental.MathlibExt.CauchyHeine.DifferentiableHalfPlane

/-!
# Laplace integrals with an exponentially small weight

One step of the chain in `FurtherSingularities.lean`.

A weight of size `e^{−M/t}`, up to factors `e^{ε/t}`, moves the half plane of convergence by `M`.

Archimedean step: T3 halfPlane_of_rate
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- **A weight that decays like `e^{−M/t}`** gives a Laplace integral that converges and is holomorphic for
`Re δ > −M`. -/
theorem halfPlane_of_rate {r M : ℝ} {g : ℝ → ℂ} (hg : AEStronglyMeasurable g (volume.restrict (Ioc 0 r)))
    (hC : ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, ∀ t ∈ Ioc 0 r, ‖g t‖ ≤ C * Real.exp ((ε - M) / t)) :
    DifferentiableOn ℂ (fun δ : ℂ => ∫ t in Ioc 0 r, g t * (exp (-(δ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2))
        {δ | -M < δ.re} ∧
      ∀ δ : ℂ, -M < δ.re →
        IntegrableOn (fun t : ℝ => g t * (exp (-(δ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2)) (Ioc 0 r) := by
  have m1 : AEStronglyMeasurable (fun t : ℝ => g t * exp (M * (t : ℂ)⁻¹)) (volume.restrict (Ioc 0 r)) :=
    hg.mul (Measurable.aestronglyMeasurable (by fun_prop))
  have n1 : ∀ x : ℝ, ∀ t : ℝ, ‖exp ((x : ℂ) * (t : ℂ)⁻¹)‖ = Real.exp (x / t) := fun x t => by
    rw [norm_exp, ← ofReal_inv, ← ofReal_mul, ofReal_re, div_eq_mul_inv]
  constructor
  · have k := differentiableOn_halfPlane m1 fun ε hε => by
      obtain ⟨C, h⟩ := hC ε hε
      refine ⟨C, fun t ht => ?_⟩
      rw [norm_mul, n1]
      calc _ ≤ C * Real.exp ((ε - M) / t) * Real.exp (M / t) := by gcongr; exact h t ht
        _ = _ := by rw [mul_assoc, ← Real.exp_add]; congr 2; ring
    have k2 := k.comp (s := {δ : ℂ | -M < δ.re}) (f := fun δ : ℂ => δ + M) (by fun_prop) fun δ hδ => by
      have : -M < δ.re := hδ
      simp only [mem_setOf_eq, add_re, ofReal_re]; linarith
    refine k2.congr fun δ _ => integral_congr_ae (Eventually.of_forall fun t => ?_)
    simp only
    rw [show exp (-(δ * (t : ℂ)⁻¹)) = exp (M * (t : ℂ)⁻¹) * exp (-((δ + M) * (t : ℂ)⁻¹)) by
      rw [← exp_add]; congr 1; ring]
    ring
  · intro δ hδ
    obtain ⟨C, h⟩ := hC ((δ.re + M) / 2) (by linarith)
    have c0 : 0 < (δ.re + M) / 2 := by linarith
    have c1 : δ.re + M ≠ 0 := by linarith
    refine (integrableOn_const (C := |C| * (2 / ((δ.re + M) / 2) ^ 2)) (by simp)).mono' (hg.mul
      (Measurable.aestronglyMeasurable (by fun_prop)))
      ((ae_restrict_iff' measurableSet_Ioc).2 (Eventually.of_forall fun t ht => ?_))
    have t0 := ht.1
    have f := Real.pow_div_factorial_le_exp ((δ.re + M) / 2 / t) (div_pos c0 t0).le 2
    simp only [Nat.factorial, Nat.succ_eq_add_one, mul_one, Nat.cast_mul] at f
    have f2 : Real.exp (-((δ.re + M) / 2 / t)) * t⁻¹ ^ 2 ≤ 2 / ((δ.re + M) / 2) ^ 2 := by
      rw [Real.exp_neg, inv_mul_le_iff₀ (Real.exp_pos _)]
      calc t⁻¹ ^ 2 = ((δ.re + M) / 2 / t) ^ 2 / 2 * (2 / ((δ.re + M) / 2) ^ 2) := by field_simp
        _ ≤ _ := by gcongr; norm_num at f ⊢; linarith
    rw [norm_mul, norm_mul, norm_pow, norm_inv, norm_real, Real.norm_of_nonneg t0.le, norm_exp, neg_re,
      ← ofReal_inv, re_mul_ofReal]
    calc _ ≤ |C| * Real.exp (((δ.re + M) / 2 - M) / t) * (Real.exp (-(δ.re * t⁻¹)) * t⁻¹ ^ 2) := by
          gcongr
          exact (h t ht).trans (mul_le_mul_of_nonneg_right (le_abs_self C) (Real.exp_pos _).le)
      _ = |C| * (Real.exp (-((δ.re + M) / 2 / t)) * t⁻¹ ^ 2) := by
          rw [show -((δ.re + M) / 2 / t) = ((δ.re + M) / 2 - M) / t + -(δ.re * t⁻¹) by field_simp; ring, Real.exp_add]
          ring
      _ ≤ _ := by gcongr

end Complex.CauchyHeine
