import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
import Mathlib.Tactic.LinearCombination

/-!
# The trace factors that no root of unity kills

The Markov traces of the stabiliser words on three strands have, up to powers of `q` and `q² + 1`,
the factors `q⁴ + 1` and `G₁, G₂, G₃, G₄` below. This file shows that no cyclotomic polynomial divides
any of `G₁, …, G₄`, and that `Φ_n` divides `q² + 1` only for `n = 4` and `q⁴ + 1` only for `n = 8`.

The idea: the inverse of a primitive `n`-th root of unity is again one. So if `Φ_n` divides `G`, then
`G` vanishes at `ζ` and at `ζ⁻¹` (`exists_root_pair`). For each `G_i` a combination of `G_i(ζ)` and
`G_i(ζ⁻¹)` with polynomial coefficients is a non-zero integer, which is a contradiction.
-/

set_option autoImplicit false

open Polynomial

namespace QOU.LeastAction.CyclotomicTraceFactors

/-- `q⁶ + q² − 1`. -/
noncomputable def G₁ : ℤ[X] := X ^ 6 + X ^ 2 - 1
/-- `q⁸ + q⁴ − q² + 1`. -/
noncomputable def G₂ : ℤ[X] := X ^ 8 + X ^ 4 - X ^ 2 + 1
/-- `q⁸ + q⁴ + 2`. -/
noncomputable def G₃ : ℤ[X] := X ^ 8 + X ^ 4 + 2
/-- `q¹⁰ + q⁶ − q⁴ + q² − 1`. -/
noncomputable def G₄ : ℤ[X] := X ^ 10 + X ^ 6 - X ^ 4 + X ^ 2 - 1

/-- If `Φ_n` divides `G`, then `G` vanishes at a primitive `n`-th root of unity and at its inverse. -/
theorem exists_root_pair {n : ℕ} (hn : 0 < n) {G : ℤ[X]} (h : cyclotomic n ℤ ∣ G) :
    ∃ x y : AlgebraicClosure ℚ, IsPrimitiveRoot x n ∧ x * y = 1 ∧ aeval x G = 0 ∧
      aeval y G = 0 := by
  haveI : NeZero n := ⟨hn.ne'⟩
  haveI : NeZero ((n : ℕ) : AlgebraicClosure ℚ) := ⟨Nat.cast_ne_zero.2 hn.ne'⟩
  obtain ⟨ζ, h1⟩ := IsAlgClosed.exists_root (cyclotomic n (AlgebraicClosure ℚ))
    (degree_cyclotomic_pos n _ hn).ne'
  have hz : IsPrimitiveRoot ζ n := isRoot_cyclotomic_iff.1 h1
  have key : ∀ x : AlgebraicClosure ℚ, IsPrimitiveRoot x n → aeval x G = 0 := by
    intro x hx
    obtain ⟨H, rfl⟩ := h
    have h0 : aeval x (cyclotomic n ℤ) = 0 := by
      rw [aeval_def, eval₂_eq_eval_map, map_cyclotomic]
      exact hx.isRoot_cyclotomic hn
    rw [map_mul, h0, zero_mul]
  exact ⟨ζ, ζ⁻¹, hz, mul_inv_cancel₀ (hz.ne_zero hn.ne'), key _ hz, key _ hz.inv⟩

theorem not_dvd_X {n : ℕ} (hn : 0 < n) : ¬ cyclotomic n ℤ ∣ X := by
  intro h
  obtain ⟨x, y, -, hxy, hx, -⟩ := exists_root_pair hn h
  rw [aeval_X] at hx
  simp [hx] at hxy

theorem eq_four_of_dvd {n : ℕ} (hn : 0 < n) (h : cyclotomic n ℤ ∣ X ^ 2 + 1) : n = 4 := by
  obtain ⟨x, y, hp, hxy, hx, -⟩ := exists_root_pair hn h
  simp only [map_add, map_pow, aeval_X, map_one] at hx
  have h2 : ¬ x ^ 2 ^ 1 = 1 := by
    intro h1
    have : (2 : AlgebraicClosure ℚ) = 0 := by linear_combination hx - h1
    exact two_ne_zero this
  have h4 : x ^ 2 ^ (1 + 1) = 1 := by linear_combination (x ^ 2 - 1) * hx
  rw [hp.eq_orderOf, orderOf_eq_prime_pow h2 h4]; rfl

theorem eq_eight_of_dvd {n : ℕ} (hn : 0 < n) (h : cyclotomic n ℤ ∣ X ^ 4 + 1) : n = 8 := by
  obtain ⟨x, y, hp, hxy, hx, -⟩ := exists_root_pair hn h
  simp only [map_add, map_pow, aeval_X, map_one] at hx
  have h2 : ¬ x ^ 2 ^ 2 = 1 := by
    intro h1
    have : (2 : AlgebraicClosure ℚ) = 0 := by linear_combination hx - h1
    exact two_ne_zero this
  have h4 : x ^ 2 ^ (2 + 1) = 1 := by linear_combination (x ^ 4 - 1) * hx
  rw [hp.eq_orderOf, orderOf_eq_prime_pow h2 h4]; rfl

/-- The common step: a non-zero integer in the ideal of `G(ζ)` and `ζᵈ G(ζ⁻¹)`. -/
theorem reverse_zero {K : Type*} [CommRing K] {x y : K} (hxy : x * y = 1) (k m : ℕ) :
    x ^ (k + m) * y ^ m = x ^ k := by
  rw [pow_add, mul_assoc, ← mul_pow, hxy, one_pow, mul_one]

theorem not_dvd_G1 {n : ℕ} (hn : 0 < n) : ¬ cyclotomic n ℤ ∣ G₁ := by
  intro h
  obtain ⟨x, y, -, hxy, hx, hy⟩ := exists_root_pair hn h
  simp only [G₁, map_add, map_sub, map_pow, aeval_X, map_one] at hx hy
  have e6 := reverse_zero hxy 0 6
  have e2 := reverse_zero hxy 4 2
  norm_num only at e6 e2
  have hc : ((3 : ℕ) : AlgebraicClosure ℚ) = 0 := by
    push_cast
    linear_combination (2*x ^ 4 - x ^ 2 - 2) * hx + (2*x ^ 4 + x ^ 2 + 1) * (x ^ 6 * hy - ((1) * e6 + (1) * e2))
  exact absurd (Nat.cast_eq_zero.1 hc) (by norm_num)

theorem not_dvd_G2 {n : ℕ} (hn : 0 < n) : ¬ cyclotomic n ℤ ∣ G₂ := by
  intro h
  obtain ⟨x, y, -, hxy, hx, hy⟩ := exists_root_pair hn h
  simp only [G₂, map_add, map_sub, map_pow, aeval_X, map_one, map_ofNat] at hx hy
  have e8 := reverse_zero hxy 0 8
  have e4 := reverse_zero hxy 4 4
  have e2 := reverse_zero hxy 6 2
  norm_num only at e8 e4 e2
  have hc : ((8 : ℕ) : AlgebraicClosure ℚ) = 0 := by
    push_cast
    linear_combination (5*x ^ 6 - 6*x ^ 4 + 3*x ^ 2 + 1) * hx + (-5*x ^ 6 + x ^ 4 - 2*x ^ 2 + 7) * (x ^ 8 * hy - ((1) * e8 + (1) * e4 + (-1) * e2))
  exact absurd (Nat.cast_eq_zero.1 hc) (by norm_num)

theorem not_dvd_G3 {n : ℕ} (hn : 0 < n) : ¬ cyclotomic n ℤ ∣ G₃ := by
  intro h
  obtain ⟨x, y, -, hxy, hx, hy⟩ := exists_root_pair hn h
  simp only [G₃, map_add, map_sub, map_pow, aeval_X, map_one, map_ofNat] at hx hy
  have e8 := reverse_zero hxy 0 8
  have e4 := reverse_zero hxy 4 4
  norm_num only at e8 e4
  have hc : ((8 : ℕ) : AlgebraicClosure ℚ) = 0 := by
    push_cast
    linear_combination (5 - 2*x ^ 4) * hx + (x ^ 4 - 2) * (x ^ 8 * hy - ((1) * e8 + (1) * e4))
  exact absurd (Nat.cast_eq_zero.1 hc) (by norm_num)

theorem not_dvd_G4 {n : ℕ} (hn : 0 < n) : ¬ cyclotomic n ℤ ∣ G₄ := by
  intro h
  obtain ⟨x, y, -, hxy, hx, hy⟩ := exists_root_pair hn h
  simp only [G₄, map_add, map_sub, map_pow, aeval_X, map_one, map_ofNat] at hx hy
  have e10 := reverse_zero hxy 0 10
  have e6 := reverse_zero hxy 4 6
  have e4 := reverse_zero hxy 6 4
  have e2 := reverse_zero hxy 8 2
  norm_num only at e10 e6 e4 e2
  have hc : ((5 : ℕ) : AlgebraicClosure ℚ) = 0 := by
    push_cast
    linear_combination (3*x ^ 8 - 6*x ^ 6 + 4*x ^ 4 - 2*x ^ 2 + 2) * hx + (3*x ^ 8 - 3*x ^ 6 + x ^ 4 - 4*x ^ 2 + 7) * (x ^ 10 * hy - ((1) * e10 + (1) * e6 + (-1) * e4 + (1) * e2))
  exact absurd (Nat.cast_eq_zero.1 hc) (by norm_num)

end QOU.LeastAction.CyclotomicTraceFactors
