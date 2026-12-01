/-
F18d: premise C's two remaining named choices. Pre-registered in `f18d_preregistration.md`.
Y = F ⊗ E (so Fⁿ ⊗ Eⁿ = Yⁿ); P n stands for P_{S_n}(q²) = q^{n(n−1)/2}[n]! (any nonzero values).

* `fermionic_char`  e_n = (−1/h²)ⁿ · c̄_n for every n, where e_n = 1/(hⁿ P_n) are our E's coefficients and
                    c̄_n = (−h)ⁿ/P_n the bar quasi-R coefficients: the evaluation reproducing E is the
                    character Y ↦ −x/h² (multiplicative in n).
* `bosonic_char`    b_n = (1/h²)ⁿ · c_n, with b_n = qⁿ⁽ⁿ⁻¹⁾/(hⁿ P_n) the coefficients of 1/∏(1 − x q^{−(2m+1)})
                    and c_n = qⁿ⁽ⁿ⁻¹⁾hⁿ/P_n the unbarred quasi-R coefficients: Θ evaluates by the character
                    Y ↦ x/h² onto the BOSONIC product.
* `theta_inv_1/2/3` Θ·Θ̄ = 1 through order 3 in the commuting variable Y (P₁ = 1, P₂ = q² + 1,
                    P₃ = (q² + 1)(q⁴ + q² + 1)).
* `unbarred_not_char_on_E` matching the unbarred Θ to OUR E needs μ_n = e_n/c_n with μ₀μ₂ ≠ μ₁²
                    when q² ≠ 1: not a character.
* `qweyl_no_char`   in a commutative domain, u v = q² v u with q² ≠ 1 forces u v = 0: the quantum plane has
                    no character with both values nonzero.
-/
import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

namespace F18d

variable {K : Type*} [Field K]

theorem fermionic_char (h : K) (hh : h ≠ 0) (P : ℕ → K) (n : ℕ) :
    1 / (h ^ n * P n) = (-1 / h ^ 2) ^ n * ((-h) ^ n / P n) := by
  have e : (-1 / h ^ 2) * (-h) = 1 / h := by field_simp
  rw [← mul_div_assoc, ← mul_pow, e, div_pow, one_pow, div_div]

theorem bosonic_char (q h : K) (hh : h ≠ 0) (P : ℕ → K) (n : ℕ) :
    q ^ (n * (n - 1)) / (h ^ n * P n) = (1 / h ^ 2) ^ n * (q ^ (n * (n - 1)) * h ^ n / P n) := by
  by_cases hP : P n = 0
  · simp [hP]
  · have hpow : h ^ n ≠ 0 := pow_ne_zero _ hh
    rw [div_pow, one_pow, ← pow_mul]
    field_simp
    ring

section ThetaInverse
variable (q h : K)

/-- c_n = q^{n(n−1)} hⁿ / P_n and c̄_n = (−h)ⁿ / P_n; order-n coefficient of Θ Θ̄ is Σ_k c_k c̄_{n−k}. -/
theorem theta_inv_1 : h + (-h) = 0 := by ring

theorem theta_inv_2 (h1 : q ^ 2 + 1 ≠ 0) :
    q ^ 2 * h ^ 2 / (q ^ 2 + 1) + h * (-h) + h ^ 2 / (q ^ 2 + 1) = 0 := by
  have h1' : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  field_simp
  ring

theorem theta_inv_3 (h1 : q ^ 2 + 1 ≠ 0) (h2 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    q ^ 6 * h ^ 3 / ((q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1))
      + q ^ 2 * h ^ 2 / (q ^ 2 + 1) * (-h)
      + h * (h ^ 2 / (q ^ 2 + 1))
      + (-h) ^ 3 / ((q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1)) = 0 := by
  have key : (q ^ 6 * h ^ 3 + (-h) ^ 3) / ((q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1))
      = (q ^ 2 - 1) * h ^ 3 / (q ^ 2 + 1) := by
    rw [div_eq_div_iff (mul_ne_zero h1 h2) h1]; ring
  linear_combination key
end ThetaInverse

/-- μ_n = e_n / c_n = 1/(h^{2n} q^{n(n−1)}): μ₀ = 1, μ₁ = 1/h², μ₂ = 1/(h⁴ q²). -/
theorem unbarred_not_char_on_E (q h : K) (hh : h ≠ 0) (hq0 : q ≠ 0) (hq : q ^ 2 ≠ 1) :
    (1 : K) * (1 / (h ^ 4 * q ^ 2)) ≠ (1 / h ^ 2) ^ 2 := by
  intro H
  have hh4 : h ^ 4 ≠ 0 := pow_ne_zero _ hh
  have hq2 : q ^ 2 ≠ 0 := pow_ne_zero _ hq0
  field_simp at H
  exact hq H.symm

theorem qweyl_no_char {R : Type*} [CommRing R] [IsDomain R] (u v q : R)
    (huv : u * v = q ^ 2 * (v * u)) (hq : q ^ 2 ≠ 1) : u * v = 0 := by
  have : (1 - q ^ 2) * (u * v) = 0 := by linear_combination huv
  rcases mul_eq_zero.mp this with h | h
  · exact absurd (by linear_combination -h) hq
  · exact h

end F18d
