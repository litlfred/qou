import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Asymptotic.IsAsymptoticAtUnique

/-!
# The asymptotic series of a ray integral, and uniqueness of asymptotic series

Archimedean step: T2 ray_asymptotic
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open scoped Real

/-- The expansion of the ray integral, with a bound. -/
theorem ray_asymptotic {G : ℂ → ℂ} (hG : RayDecay G) {p : ℝ} {ℓ : ℕ} (hp : |p| ≤ ℓ) {β : ℝ}
    (h1 : 0 < β) (h2 : β < π) (hβ : Real.sin (π / 2 - β) ≠ 0) :
    (fun t : ℝ => ray G (p + 1) p β (I * t) -
      ∑ n ∈ Finset.range ℓ, bc p n * moment G p n * (I * t) ^ n) =O[𝓝[>] 0]
        fun t : ℝ => (t : ℂ) ^ ℓ := by
  have hs := Real.sin_pos_of_pos_of_lt_pi h1 h2
  obtain ⟨C, hC, hrem⟩ := rem_ray hp (abs_pos.2 hβ) (Real.abs_sin_le_one _)
  have hi : Integrable fun x : ℝ => ‖intg G (p + 1 - ℓ) 0 0 (x + β * I)‖ := by
    have h5 := integrable_intg hG (p + 1 - ℓ) 0 hs (w := I * exp (β * I)) (by
      rw [mul_assoc, ← exp_add, add_neg_cancel, exp_zero, mul_one]; right; simp)
    simpa [intg] using h5.norm
  refine IsBigO.of_bound (C * ∫ x : ℝ, ‖intg G (p + 1 - ℓ) 0 0 (x + β * I)‖) ?_
  filter_upwards [self_mem_nhdsWithin] with t ht
  have ht' : (0 : ℝ) < t := ht
  have harg : (I * t : ℂ).arg = π / 2 := by
    rw [mul_comm, arg_real_mul _ ht', arg_I]
  have hw0 : (I * t : ℂ) ≠ 0 := mul_ne_zero I_ne_zero (by exact_mod_cast ht'.ne')
  have hmem := neg_factor_mem hw0 (β := β) (by rwa [harg])
  rw [(ray_eq_poly_add hG p ℓ h1 h2 hmem).2, add_sub_cancel_left, norm_pow, Complex.norm_real,
    Real.norm_of_nonneg ht'.le]
  have hbd : ∀ x : ℝ, ‖G (exp (x + β * I)) * exp (((p + 1 : ℝ) : ℂ) * (x + β * I)) *
      rem p ℓ (I * t * exp (-(x + β * I)))‖ ≤
        C * t ^ ℓ * ‖intg G (p + 1 - ℓ) 0 0 (x + β * I)‖ := fun x => by
    have e1 := abs_sin_le_factor (I * t) (x + β * I)
    rw [harg, show ((x : ℂ) + β * I).im = β by simp] at e1
    have e2 := hrem _ e1
    have e3 : ‖intg G (p + 1 - ℓ) 0 0 (x + β * I)‖ = ‖G (exp (x + β * I)) *
        exp (((p + 1 : ℝ) : ℂ) * (x + β * I))‖ * ‖exp (-(x + β * I))‖ ^ ℓ := by
      rw [← norm_pow, ← norm_mul, ← exp_nat_mul, intg]
      congr 1
      have : exp (((p + 1 - ℓ : ℝ) : ℂ) * (x + β * I)) =
          exp (((p + 1 : ℝ) : ℂ) * (x + β * I)) * exp (ℓ * -(x + β * I)) := by
        rw [← exp_add]; congr 1; push_cast; ring
      rw [this]; simp; ring
    rw [norm_mul, e3]
    rw [norm_mul (I * t : ℂ), norm_mul I, norm_I, one_mul, Complex.norm_real,
      Real.norm_of_nonneg ht'.le, mul_pow] at e2
    calc _ ≤ _ * (C * (t ^ ℓ * ‖exp (-(x + β * I))‖ ^ ℓ)) := by gcongr
      _ = _ := by ring
  calc _ ≤ ∫ x : ℝ, C * t ^ ℓ * ‖intg G (p + 1 - ℓ) 0 0 (x + β * I)‖ :=
        norm_integral_le_of_norm_le (hi.const_mul _) (.of_forall hbd)
    _ = _ := by rw [integral_const_mul]; ring

end QOU.MassTheory.McSpiritRolenModularResurgence
