import Mathlib.Algebra.Module.BigOperators
import Mathlib.Algebra.Polynomial.Expand
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.LinearCombination
import MathlibExt.LadderCyclotomic

/-!
# The coefficients of the Fibonacci polynomials, and the curvature of a weighted sum

The Fibonacci polynomials are `F_0 = 0`, `F_1 = 1`, `F_{n+2} = s F_{n+1} + F_n`. They are the coefficients in
`T^n = F_n T + F_{n-1}` for a generator `T` with `T² = s T + 1`. The odd ones are polynomials in `u = s²`.

* `FibonacciCurvature.even m`: the polynomial `E_m` with `F_{2m+1} = E_m(s²)`, see `fib_split`.
* `FibonacciCurvature.coeff_even`: the coefficient of `u^k` in `E_m` is `C(m + k, 2k)`.
* `FibonacciCurvature.choose_eq_one_iff`: for `1 ≤ k ≤ m` this coefficient is `1` only if `k = m`. So it is the
  leading coefficient only at the top level.
* `FibonacciCurvature.curvature_form`: let `β_k` be elements of a module with `L β_k = k β_k`, and put
  `α = ∑_k C(m + k, 2k) β_k`. Then `q⁻¹(1 - q⁻¹) W(L α)` is the sum of the terms
  `q⁻¹(1 - q⁻¹) k C(m + k, 2k) W(β_k)`. For `L = ι_ξ d` and `W = ω ∧ (-)` this is the horizontal part of `d_q² α`.
* `FibonacciCurvature.level_ne_zero`: the term at level `k` is not zero if `1 - q` and the integer
  `k C(m + k, 2k)` act injectively and `W(β_k) ≠ 0`.
* `FibonacciCurvature.genus_curvature`: the collected statement.

All statements are over a commutative ring `R` with a unit `q`.
-/

open Polynomial Finset

namespace FibonacciCurvature

open LadderCyclotomic

/-- The polynomials `E_m` and `O_m` with `F_{2m+1} = E_m(s²)` and `F_{2m} = s O_m(s²)`. -/
noncomputable def parts : ℕ → ℤ[X] × ℤ[X]
  | 0 => (1, 0)
  | m + 1 => (X * ((parts m).1 + (parts m).2) + (parts m).1, (parts m).1 + (parts m).2)

/-- The polynomial `E_m` with `F_{2m+1} = E_m(s²)`. -/
noncomputable def even (m : ℕ) : ℤ[X] := (parts m).1

/-- **Parity**: the odd Fibonacci polynomials are polynomials in `s²`, the even ones are `s` times such. -/
theorem fib_split (m : ℕ) : fib (X : ℤ[X]) (2 * m + 1) = expand ℤ 2 (even m) ∧
    fib (X : ℤ[X]) (2 * m) = X * expand ℤ 2 (parts m).2 := by
  induction m with
  | zero => exact ⟨(map_one _).symm, by rw [parts, map_zero, mul_zero, mul_zero]; rfl⟩
  | succ m ih =>
    have h₀ : fib (X : ℤ[X]) (2 * (m + 1)) = X * expand ℤ 2 (parts (m + 1)).2 := by
      change X * fib X (2 * m + 1) + fib X (2 * m) = _
      rw [ih.1, ih.2, parts, map_add, mul_add]
      rfl
    refine ⟨?_, h₀⟩
    change X * fib X (2 * (m + 1)) + fib X (2 * m + 1) = expand ℤ 2 (X * (parts (m + 1)).2 + even m)
    rw [h₀, ih.1, map_add, map_mul, expand_X, pow_two, mul_assoc]

/-- The coefficients of `E_m` and `O_m`. -/
theorem coeff_both (m : ℕ) : (∀ k, (parts m).1.coeff k = ((m + k).choose (2 * k) : ℤ)) ∧
    ∀ k, (parts m).2.coeff k = ((m + k).choose (2 * k + 1) : ℤ) := by
  induction m with
  | zero =>
    refine ⟨fun k => ?_, fun k => ?_⟩
    · rcases k with _ | k
      · simp [parts]
      · rw [Nat.choose_eq_zero_of_lt (by omega)]
        simp [parts, coeff_one]
    · rw [Nat.choose_eq_zero_of_lt (by omega)]
      simp [parts]
  | succ m ih =>
    have hO (k : ℕ) : (parts (m + 1)).2.coeff k = ((m + 1 + k).choose (2 * k + 1) : ℤ) := by
      change ((parts m).1 + (parts m).2).coeff k = _
      rw [coeff_add, ih.1, ih.2, show m + 1 + k = m + k + 1 by ring, Nat.choose_succ_succ']
      push_cast
      rfl
    refine ⟨fun k => ?_, hO⟩
    change (X * (parts (m + 1)).2 + (parts m).1).coeff k = _
    rcases k with _ | k
    · rw [coeff_add, mul_coeff_zero, coeff_X_zero, zero_mul, zero_add, ih.1]
      simp
    · rw [coeff_add, coeff_X_mul, hO, ih.1, show m + 1 + (k + 1) = m + 1 + k + 1 by ring,
        show 2 * (k + 1) = 2 * k + 1 + 1 by ring, Nat.choose_succ_succ', show m + (k + 1) = m + 1 + k by ring]
      push_cast
      rfl

/-- **The coefficient of `u^k` in `E_m` is `C(m + k, 2k)`.** -/
theorem coeff_even (m k : ℕ) : (even m).coeff k = ((m + k).choose (2 * k) : ℤ) := (coeff_both m).1 k

/-- The coefficient of `u^k` in `O_m` is `C(m + k, 2k + 1)`. -/
theorem coeff_odd (m k : ℕ) : (parts m).2.coeff k = ((m + k).choose (2 * k + 1) : ℤ) := (coeff_both m).2 k

/-- `E_m` is monic of degree `m`. -/
theorem even_monic (m : ℕ) : (even m).natDegree = m ∧ (even m).Monic := by
  have h₁ : (even m).coeff m = 1 := by rw [coeff_even, ← two_mul, Nat.choose_self, Nat.cast_one]
  have h : (even m).natDegree = m := le_antisymm
    (natDegree_le_iff_coeff_eq_zero.2 fun k hk => by
      rw [coeff_even, Nat.choose_eq_zero_of_lt (by omega), Nat.cast_zero])
    (le_natDegree_of_ne_zero (h₁ ▸ one_ne_zero))
  exact ⟨h, (congrArg _ h).trans h₁⟩

/-- **The coefficient at a level below the top is not `1`.** -/
theorem choose_eq_one_iff {m k : ℕ} (hk : 0 < k) (hkm : k ≤ m) : (m + k).choose (2 * k) = 1 ↔ k = m := by
  refine ⟨fun h => ?_, fun h => by rw [h, ← two_mul, Nat.choose_self]⟩
  by_contra hne
  obtain ⟨n, hn⟩ : ∃ n, m + k = n + 1 := ⟨m + k - 1, by omega⟩
  obtain ⟨j, hj⟩ : ∃ j, 2 * k = j + 1 := ⟨2 * k - 1, by omega⟩
  rw [hn, hj, Nat.choose_succ_succ'] at h
  have h₁ := Nat.choose_pos (show j ≤ n by omega)
  have h₂ := Nat.choose_pos (show j + 1 ≤ n by omega)
  omega

section Curvature

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M] (q : Rˣ) (W L : M →ₗ[R] M) (β : ℕ → M)

/-- The factor `q⁻¹(1 - q⁻¹)` of the curvature. -/
def factor : R := ((q⁻¹ : Rˣ) : R) * (1 - ((q⁻¹ : Rˣ) : R))

/-- The horizontal part `q⁻¹(1 - q⁻¹) ω ∧ Lα` of `d_q² α`. -/
def horizontal (α : M) : M := factor q • W (L α)

/-- The form `∑_k c_k β_k` of a polynomial `∑_k c_k u^k`. -/
def form (f : ℤ[X]) : M := ∑ k ∈ range (f.natDegree + 1), ((f.coeff k : ℤ) : R) • β k

/-- The term at level `k` of the curvature of `F_{2m+1}`. -/
def level (m k : ℕ) : M := (factor q * (k * ((m + k).choose (2 * k) : R))) • W (β k)

variable {L β}

/-- **The curvature of an odd Fibonacci polynomial is the sum of its levels.** -/
theorem curvature_form (hβ : ∀ k, L (β k) = (k : R) • β k) (m : ℕ) :
    horizontal q W L (form (R := R) β (even m)) = ∑ k ∈ range (m + 1), level q W β m k := by
  rw [horizontal, form, (even_monic m).1, map_sum, map_sum, smul_sum]
  refine sum_congr rfl fun k _ => ?_
  rw [map_smul, hβ, map_smul, map_smul, coeff_even, smul_smul, smul_smul, level]
  refine congrArg (· • W (β k)) ?_
  push_cast
  ring

variable (β)

/-- There is no term above the top level. -/
theorem level_eq_zero {m k : ℕ} (h : m < k) : level q W β m k = 0 := by
  rw [level, Nat.choose_eq_zero_of_lt (by omega), Nat.cast_zero, mul_zero, mul_zero, zero_smul]

/-- At the top level the coefficient is the leading coefficient `1`. -/
theorem level_top (m : ℕ) : level q W β m m = (factor q * m) • W (β m) := by
  rw [level, ← two_mul, Nat.choose_self, Nat.cast_one, mul_one]

/-- **The term at a level `k` is not zero** if `1 - q` and `k C(m + k, 2k)` act injectively and `ω ∧ β_k ≠ 0`. -/
theorem level_ne_zero {m k : ℕ} (hq : ∀ x : M, (1 - (q : R)) • x = 0 → x = 0)
    (hk : ∀ x : M, ((k * (m + k).choose (2 * k) : ℕ) : R) • x = 0 → x = 0) (hν : W (β k) ≠ 0) :
    level q W β m k ≠ 0 := fun h => hν (hk _ (hq _ (by
  have e : (1 - (q : R)) * ((k * (m + k).choose (2 * k) : ℕ) : R) =
      -(q : R) ^ 2 * (factor q * (k * ((m + k).choose (2 * k) : R))) := by
    rw [factor]
    push_cast
    linear_combination (k * ((m + k).choose (2 * k) : R)) * ((q : R) - 1 - ((q⁻¹ : Rˣ) : R) * q) * q.inv_mul
  rw [smul_smul, e, mul_smul]
  exact (congrArg _ h).trans (smul_zero _))))

variable {β}

/-- **The curvature of an odd Fibonacci polynomial, level by level.** The polynomial `F_{2m+1}` is `E_m(s²)` with `E_m`
monic of degree `m` and with coefficients `C(m + k, 2k)`. For elements `β_k` with `L β_k = k β_k` the expression
`q⁻¹(1 - q⁻¹) W(L α)` at `α = ∑_k C(m + k, 2k) β_k` is the sum of its levels. The coefficient at a level `1 ≤ k ≤ m`
equals the leading coefficient exactly at the top level `k = m`. The term at level `k` is not zero if `1 - q` and
`k C(m + k, 2k)` act injectively and `W(β_k) ≠ 0`. -/
theorem genus_curvature (hβ : ∀ k, L (β k) = (k : R) • β k) (m : ℕ) :
    fib (X : ℤ[X]) (2 * m + 1) = expand ℤ 2 (even m) ∧ (even m).Monic ∧ (even m).natDegree = m ∧
      (∀ k, (even m).coeff k = ((m + k).choose (2 * k) : ℤ)) ∧
      horizontal q W L (form (R := R) β (even m)) = ∑ k ∈ range (m + 1), level q W β m k ∧
      (∀ k, 0 < k → k ≤ m → ((even m).coeff k = (even m).leadingCoeff ↔ k = m)) ∧
      ∀ k, (∀ x : M, (1 - (q : R)) • x = 0 → x = 0) →
        (∀ x : M, ((k * (m + k).choose (2 * k) : ℕ) : R) • x = 0 → x = 0) → W (β k) ≠ 0 → level q W β m k ≠ 0 := by
  refine ⟨(fib_split m).1, (even_monic m).2, (even_monic m).1, coeff_even m, curvature_form q W hβ m,
    fun k hk hkm => ?_, fun k hq hk hν => level_ne_zero q W β hq hk hν⟩
  rw [(even_monic m).2.leadingCoeff, coeff_even]
  exact Nat.cast_eq_one.trans (choose_eq_one_iff hk hkm)

end Curvature

end FibonacciCurvature
