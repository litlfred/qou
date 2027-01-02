import QOU.Transcendental.MathlibExt.ConvergentSeries.Evals

/-!
# The value of a product of power series

Archimedean step: T3 evals_mul
-/

set_option autoImplicit false

namespace ConvergentSeries

open PowerSeries

theorem evals_mul {ρ M N : ℝ} {κ v w : ℂ} {p q : ℂ⟦X⟧} (hρ : 0 ≤ ρ) (hκ : ‖κ‖ ≤ ρ) (hp : Evals ρ κ p M v)
    (hq : Evals ρ κ q N w) : Evals ρ κ (p * q) (M * N) (v * w) := by
  obtain ⟨⟨S, hS, h1⟩, h2⟩ := hp
  obtain ⟨⟨T, hT, h3⟩, h4⟩ := hq
  have S0 : 0 ≤ S := h1.nonneg fun n => by positivity
  have T0 : 0 ≤ T := h3.nonneg fun n => by positivity
  have n1 : ∀ n, 0 ≤ ‖coeff n p‖ * ρ ^ n := fun n => by positivity
  have n2 : ∀ n, 0 ≤ ‖coeff n q‖ * ρ ^ n := fun n => by positivity
  have cauchy : ∀ f g : ℕ → ℝ, Summable f → Summable g → (∀ n, 0 ≤ f n) → (∀ n, 0 ≤ g n) →
      (∑' n, f n) * (∑' n, g n) = ∑' n, ∑ a ∈ Finset.antidiagonal n, f a.1 * g a.2 ∧
        Summable fun n => ∑ a ∈ Finset.antidiagonal n, f a.1 * g a.2 := fun f g hf hg f0 g0 =>
    ⟨tsum_mul_tsum_eq_tsum_sum_antidiagonal_of_summable_norm
      (hf.congr fun n => (Real.norm_of_nonneg (f0 n)).symm) (hg.congr fun n => (Real.norm_of_nonneg (g0 n)).symm),
      summable_sum_mul_antidiagonal_of_summable_mul (hf.mul_of_nonneg hg f0 g0)⟩
  have s := summable_mul hρ h1.summable h3.summable
  refine ⟨⟨_, ?_, s.hasSum⟩, ?_⟩
  · obtain ⟨t, t'⟩ := cauchy _ _ h1.summable h3.summable n1 n2
    rw [h1.tsum_eq, h3.tsum_eq] at t
    refine le_trans ?_ (mul_le_mul hS hT T0 (S0.trans hS))
    rw [t]
    refine s.tsum_le_tsum (fun n => ?_) t'
    rw [coeff_mul]
    refine (mul_le_mul_of_nonneg_right (norm_sum_le _ _) (by positivity)).trans_eq ?_
    rw [Finset.sum_mul]
    refine Finset.sum_congr rfl fun a ha => ?_
    rw [norm_mul, ← Finset.mem_antidiagonal.1 ha, pow_add]; ring
  · have b : ∀ (u : ℂ⟦X⟧), (Summable fun n => ‖coeff n u‖ * ρ ^ n) → Summable fun n => ‖coeff n u * κ ^ n‖ :=
      fun u hu => hu.of_nonneg_of_le (fun _ => norm_nonneg _) fun n => by
        rw [norm_mul, norm_pow]
        exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (norm_nonneg _) hκ n) (norm_nonneg _)
    have c : ∀ f g : ℕ → ℂ, (Summable fun n => ‖f n‖) → (Summable fun n => ‖g n‖) →
        (∑' n, f n) * (∑' n, g n) = ∑' n, ∑ a ∈ Finset.antidiagonal n, f a.1 * g a.2 := fun f g hf hg =>
      tsum_mul_tsum_eq_tsum_sum_antidiagonal_of_summable_norm hf hg
    have t := c _ _ (b p h1.summable) (b q h3.summable)
    rw [h2.tsum_eq, h4.tsum_eq] at t
    rw [t]
    have e : ∀ n, coeff n (p * q) * κ ^ n =
        ∑ a ∈ Finset.antidiagonal n, coeff a.1 p * κ ^ a.1 * (coeff a.2 q * κ ^ a.2) := fun n => by
      rw [coeff_mul, Finset.sum_mul]
      refine Finset.sum_congr rfl fun a ha => ?_
      rw [← Finset.mem_antidiagonal.1 ha, pow_add]; ring
    have s' := (b _ s).of_norm
    simp only [e] at s' ⊢
    exact s'.hasSum

end ConvergentSeries
