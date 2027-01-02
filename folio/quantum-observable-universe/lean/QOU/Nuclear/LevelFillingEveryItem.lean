import QOU.Nuclear.LevelFillingAnySpectrum

/-!
# Filled levels: every item of the symmetry-energy proposition

`prop:level-filling-symmetry-energy`. `fill e n` is the energy of `n` nucleons of one species in the
twofold levels `e₀, e₁, …`. The theorem puts together the cost of a neutron excess, its sign for
ordered levels, the odd–even filter, and the statement that a polynomial has no odd–even term.
-/

namespace QOU.Nuclear.LevelFilling

open Finset Polynomial

universe u

variable {R : Type u} [CommRing R]

/-- The `m`-th difference at `j` depends only on the values at `j, …, j + m`. -/
theorem diff_iter_congr (m : ℕ) : ∀ (f g : ℕ → R) (j : ℕ), (∀ Z, Z ≤ j + m → f Z = g Z) →
    diff^[m] f j = diff^[m] g j := by
  induction m with
  | zero => exact fun f g j h => h j le_rfl
  | succ m ih =>
    intro f g j h
    rw [Function.iterate_succ_apply, Function.iterate_succ_apply]
    refine ih _ _ j fun Z hZ => ?_
    show f (Z + 1) - f Z = g (Z + 1) - g Z
    rw [h (Z + 1) (by omega), h Z (by omega)]

/-- A polynomial of degree less than `m` with the values `p (-1)^Z` at `Z = 0, …, m`. -/
theorem no_parity_upto (P : R[X]) (p : R) (m : ℕ) (hP : P.degree < m)
    (h : ∀ Z : ℕ, Z ≤ m → P.eval (Z : R) = p * (-1) ^ Z) : 2 ^ m * p = 0 := by
  have h1 : diff^[m] (fun Z : ℕ => P.eval (Z : R)) 0 = 0 := by
    by_cases h0 : P = 0
    · have h2 := diff_iter_parity (0 : R) m
      simp only [zero_mul, mul_zero] at h2
      simp only [h0, eval_zero]
      exact congrFun h2 0
    · exact congrFun (diff_iter_poly P m ((natDegree_lt_iff_degree_lt h0).mpr hP)) 0
  rw [diff_iter_congr m _ (fun Z => p * (-1) ^ Z) 0 fun Z hZ => h Z (by omega),
    diff_iter_parity] at h1
  simp only [pow_zero, mul_one] at h1
  rw [neg_pow] at h1
  have h3 : ((-1 : R) ^ m) * (-1) ^ m = 1 := by rw [← mul_pow]; simp
  linear_combination (-1) ^ m * h1 - 2 ^ m * p * h3

/-- Levels with equal steps, an even number `n = 2a` and an even change `k = 2b`. -/
theorem equal_steps (d : R) (a b : ℕ) (hb : b ≤ a) : fill (fun j => (j : R) * d) (2 * a + 2 * b)
      + fill (fun j => (j : R) * d) (2 * a - 2 * b) - 2 * fill (fun j => (j : R) * d) (2 * a)
        = 2 * d * b ^ 2 := by
  have h : ∀ c : ℕ, fill (fun j => (j : R) * d) (2 * c) = d * c * (c - 1) := by
    intro c
    induction c with
    | zero => simp [fill]
    | succ c ih =>
      rw [show 2 * (c + 1) = 2 * c + 1 + 1 by ring, fill_succ, fill_succ, ih,
        show (2 * c + 1) / 2 = c by omega, show 2 * c / 2 = c by omega]
      push_cast
      ring
  obtain ⟨c, rfl⟩ := Nat.exists_eq_add_of_le hb
  rw [show 2 * (b + c) + 2 * b = 2 * (b + c + b) by ring,
    show 2 * (b + c) - 2 * b = 2 * c by omega, h, h, h]
  push_cast
  ring

/-- The levels `0, 1, 2, …`: `8 E(n) = 2n(n - 2) + 1 - (-1)^n`. -/
theorem integer_levels (n : ℕ) :
    8 * fill (fun j => (j : R)) n = 2 * n * (n - 2) + (1 - (-1) ^ n) := by
  induction n with
  | zero => simp [fill]
  | succ n ih =>
    rw [fill_succ, mul_add, ih]
    rcases Nat.even_or_odd' n with ⟨c, rfl | rfl⟩
    · rw [show 2 * c / 2 = c by omega, pow_succ, pow_mul]
      push_cast
      ring
    · have h : (-1 : R) ^ (2 * c) = 1 := by rw [pow_mul, neg_one_sq, one_pow]
      rw [show (2 * c + 1) / 2 = c by omega, pow_succ _ (2 * c + 1), pow_succ _ (2 * c), h]
      push_cast
      ring

/-- **`prop:level-filling-symmetry-energy`, every item.** Over a commutative ring `R`:
(a) the change of `k` of `2n` nucleons from one species to the other costs the sum of the steps
`e_{⌊(n+j)/2⌋} - e_{⌊(n-1-j)/2⌋}`, which is not negative if `R` is ordered and the levels increase;
for equal steps `d` and even `n`, `k = 2b` it is `2db²`;
(b) the second difference of the energy is `e_{m+1} - e_m` around `2m+2` and `0` around `2m+1`;
(c) if a polynomial of degree less than `m` takes the values `p (-1)^Z` at `Z = 0, …, m`, then
`2^m p = 0`; for the levels `0, 1, 2, …` the energy is `8 E(n) = 2n(n - 2) + 1 - (-1)^n`. -/
theorem level_filling_every_item :
    (∀ {R : Type u} [CommRing R] (e : ℕ → R),
      (∀ n k : ℕ, k ≤ n → fill e (n + k) + fill e (n - k) - 2 * fill e n
        = ∑ j ∈ range k, (e ((n + j) / 2) - e ((n - 1 - j) / 2))) ∧
      (∀ (d : R) (a b : ℕ), b ≤ a → fill (fun j => (j : R) * d) (2 * a + 2 * b)
        + fill (fun j => (j : R) * d) (2 * a - 2 * b) - 2 * fill (fun j => (j : R) * d) (2 * a)
          = 2 * d * b ^ 2) ∧
      (∀ m : ℕ, fill e (2 * m + 1) - 2 * fill e (2 * m + 2) + fill e (2 * m + 3) = e (m + 1) - e m ∧
        fill e (2 * m) - 2 * fill e (2 * m + 1) + fill e (2 * m + 2) = 0) ∧
      (∀ (P : R[X]) (p : R) (m : ℕ), P.degree < m →
        (∀ Z : ℕ, Z ≤ m → P.eval (Z : R) = p * (-1) ^ Z) → 2 ^ m * p = 0) ∧
      ∀ n : ℕ, 8 * fill (fun j => (j : R)) n = 2 * n * (n - 2) + (1 - (-1) ^ n)) ∧
    ∀ {R : Type u} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (e : ℕ → R), Monotone e →
      ∀ n k : ℕ, k ≤ n → 0 ≤ fill e (n + k) + fill e (n - k) - 2 * fill e n :=
  ⟨fun e => ⟨sym_eq_sum e, fun d a b hb => equal_steps d a b hb,
    fun m => ⟨filter_even e m, filter_odd e m⟩, no_parity_upto, integer_levels⟩,
    fun e he n k hk => sym_nonneg e he n k hk⟩

end QOU.Nuclear.LevelFilling
