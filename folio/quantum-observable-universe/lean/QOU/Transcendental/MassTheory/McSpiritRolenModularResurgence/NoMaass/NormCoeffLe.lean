import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.NoMaass.WhitLe

/-!
# There is no Maass waveform with `s = ½` on `SL₂(ℤ)`: `norm_coeff_le`

A step of `NoMaass`.

Archimedean step: T2 norm_coeff_le
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MeasureTheory
open scoped Real

/-- A Fourier coefficient is at most the supremum of the function. -/
theorem norm_coeff_le {c : ℤ → ℂ} {F : ℝ → ℂ} {M : ℝ}
    (h : ∀ x : ℝ, HasSum (fun n : ℤ => c n * exp (2 * π * I * n * x)) (F x))
    (hM : ∀ x, ‖F x‖ ≤ M) (m : ℤ) : ‖c m‖ ≤ M := by
  have hc : Summable fun n => ‖c n‖ := by simpa using (h 0).summable.norm
  have hne : ∀ (n : ℤ) (x : ℝ), ‖exp (2 * π * I * n * x)‖ = 1 := fun n x => by
    rw [norm_exp]; simp
  have h1 := intervalIntegral.hasSum_intervalIntegral_of_summable_norm (a := 0) (b := 1)
    (f := fun n : ℤ => (⟨fun x : ℝ =>
      c n * exp (2 * π * I * n * x) * exp (2 * π * I * (-m : ℤ) * x),
      by fun_prop⟩ : C(ℝ, ℂ))) ?_
  · have h2 : ∀ n : ℤ, (∫ x in (0:ℝ)..1, c n * exp (2 * π * I * n * x) *
        exp (2 * π * I * (-m : ℤ) * x)) = if n = m then c m else 0 := fun n => by
      have h3 : ∀ x : ℝ, c n * exp (2 * π * I * n * x) * exp (2 * π * I * (-m : ℤ) * x) =
          c n * exp ((2 * π * I * (n - m)) * x) := fun x => by
        rw [mul_assoc, ← exp_add]; congr 2; push_cast; ring
      simp_rw [h3]
      rw [intervalIntegral.integral_const_mul]
      split_ifs with hnm
      · simp [hnm]
      · have h4 : (2 * π * I * (n - m) : ℂ) ≠ 0 :=
          mul_ne_zero two_pi_I_ne_zero (sub_ne_zero.2 (by exact_mod_cast hnm))
        rw [integral_exp_mul_complex h4]
        have h5 : exp (2 * π * I * (n - m) * (1 : ℝ)) = 1 := by
          rw [show (2 * π * I * (n - m) * (1 : ℝ) : ℂ) = ((n - m : ℤ) : ℂ) * (2 * π * I) by
            push_cast; ring]
          exact exp_int_mul_two_pi_mul_I _
        rw [h5]; simp
    simp only [ContinuousMap.coe_mk] at h1
    simp_rw [h2] at h1
    have h6 := h1.unique (hasSum_ite_eq m (c m))
    have h7 : ∀ x : ℝ, (∑' n : ℤ, c n * exp (2 * π * I * n * x) * exp (2 * π * I * (-m : ℤ) * x)) =
        F x * exp (2 * π * I * (-m : ℤ) * x) := fun x => ((h x).mul_right _).tsum_eq
    simp_rw [h7] at h6
    rw [← h6]
    refine (intervalIntegral.norm_integral_le_of_norm_le_const (C := M) fun x _ => ?_).trans
      (by simp)
    rw [norm_mul, hne, mul_one]; exact hM x
  · refine hc.of_nonneg_of_le (fun _ => norm_nonneg _) fun n => ?_
    refine (ContinuousMap.norm_le _ (norm_nonneg _)).2 fun x => ?_
    simp only [ContinuousMap.restrict_apply, ContinuousMap.coe_mk]
    rw [norm_mul, norm_mul, hne, hne, mul_one, mul_one]

end QOU.MassTheory.McSpiritRolenModularResurgence
