import MathlibExt.QExponentialRegimes

/-!
# The `q`-exponential in every regime of `q`

Backs `prop:q-exponential-taylor-regimes`. `coeff q n = 1 / [n]_q!`, and the radius is that of the power
series `∑ xⁿ / [n]_q!`. Items 1, 2 and 5 are proved over more general fields in `MathlibExt`.
-/

set_option autoImplicit false

open Filter Topology MathlibExt.QExponential FormalMultilinearSeries

open scoped ENNReal NNReal

namespace QOU.QExponentialRegimes

theorem factorial_one (n : ℕ) : factorial (1 : ℂ) n = n.factorial := by
  induction n with
  | zero => simp [factorial]
  | succ n ih => rw [factorial_succ, ih, bracket, Nat.factorial_succ]; simp; ring

/-- **The `q`-exponential series for every complex `q`.** -/
theorem q_exponential_regimes :
    (∀ q : ℂ, 1 < ‖q‖ → (ofScalars ℂ (coeff q)).radius = ⊤ ∧
      ∀ ε > 0, ∃ C, ∀ x : ℂ, Summable (fun n => ‖coeff q n * x ^ n‖) ∧
        ∑' n, ‖coeff q n * x ^ n‖ ≤ C * Real.exp (‖x‖ ^ (ε : ℝ))) ∧
    (∀ q : ℂ, ‖q‖ < 1 → (ofScalars ℂ (coeff q)).radius = ((‖1 - q‖₊⁻¹ : ℝ≥0) : ℝ≥0∞) ∧
      ∏' k : ℕ, (1 - q ^ (k + 1)) ≠ 0 ∧ ∃ C, ∀ n,
        ‖(1 - q) ^ n * factorial q n - ∏' k : ℕ, (1 - q ^ (k + 1))‖ ≤ C * ‖q‖ ^ n) ∧
    (∀ q : ℂ, ‖q‖ = 1 → (∀ n, q ^ (n + 1) ≠ 1) →
      (ofScalars ℂ (coeff q)).radius
        = liminf (fun n : ℕ => ((‖1 - q ^ n‖₊ ^ (1 / (n : ℝ)) : ℝ≥0) : ℝ≥0∞)) atTop / (‖1 - q‖₊ : ℝ≥0∞) ∧
      (ofScalars ℂ (coeff q)).radius ≤ (‖1 - q‖₊ : ℝ≥0∞)⁻¹) ∧
    (∀ θ c τ : ℝ, 0 < c → (∀ n : ℕ, 1 ≤ n → ∀ m : ℤ, c * (n : ℝ) ^ (-τ) ≤ |n * θ - m|) →
      (ofScalars ℂ (coeff (ee θ))).radius = (‖1 - ee θ‖₊ : ℝ≥0∞)⁻¹) ∧
    Dense {θ : ℝ | Irrational θ ∧ (ofScalars ℂ (coeff (ee θ))).radius = 0} ∧
    (∀ q : ℂ, q ≠ 0 → ∀ n, factorial q n = q ^ (n * (n - 1) / 2) * factorial q⁻¹ n) ∧
    (∀ n, Tendsto (fun q : ℝ => factorial q n / q ^ (n * (n - 1) / 2)) atTop (𝓝 1)) ∧
    (∀ n, factorial (1 : ℂ) n = n.factorial) :=
  ⟨fun _ hq => ⟨radius_of_one_lt hq, fun _ hε => order_zero hq hε⟩,
    fun _ hq => ⟨radius_of_lt_one hq, factorial_asymptotic hq⟩,
    fun _ h1 hq => ⟨radius_of_norm_eq_one h1 hq, radius_le h1 hq⟩,
    fun _ _ _ hc h => radius_of_diophantine_angle hc h, dense_radius_eq_zero,
    fun _ hq n => factorial_inversion (mul_inv_cancel₀ hq) n, tendsto_factorial_div, factorial_one⟩

end QOU.QExponentialRegimes
