import QOU.Observations.QCltMarkovTopWindow
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.RingTheory.PowerSeries.WellKnown
import Mathlib.RingTheory.PowerSeries.NoZeroDivisors
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Data.List.GetD
import Batteries.Data.List.Scan

/-!
# Tangent numbers from a recursion on chords of a circle

`chord K j` counts the ways to grow a chain of `K + 1` chords on a circle, each new chord crossing the
one before it, so that the last chord has `j` of the other `2K` end points on one side. Its total
`S_K = Σ_j chord K j` satisfies

    2^K S_K = T_{2K+1}                                             (`chordTotal_eq`),

`T` the tangent numbers `1, 2, 16, 272, …`, taken here as the odd entries of the Seidel–Entringer
triangle (`zigzag`, `QCltMarkovTopWindow`). `CrossingChainTangentNumbers` applies this to the top window
of the q-CLT cumulants.

## How the proof goes

1. *The triangle is a difference array* (`arr_succ`). With signs, entry `(i, j)` is the value of a linear
   functional `L` on `X^i (X + 1)^j`. The zeros on the two edges of the triangle say that `L` is even
   about `0` and about `-1`, up to the constant term.
2. *The two parities give the functional equation* of `tanh t (e^t + e^{-t}) = e^t - e^{-t}` on
   monomials (`tanSeq_functional`), with integer coefficients and no exponential series.
3. *The chord recursion has a generating identity* (`chord_step`):
   `(x - 1)² P_{K+1} = x (S_K (x^{2K+2} + 1) - 2 x P_K)`, `P_K = Σ_j (chord K j) x^j`.
4. *Put `x = 1 + 2X`.* The factor `(x - 1)² = 4X²` pushes everything but the constant term `S_K` to
   higher order, so the recursion determines `S_K` one at a time, and the functional equation says that
   the tangent numbers are the solution (`tangent_of_recursion`).

Everything is over `ℤ`; no fractions, no limits.
-/

namespace QOU.Observations.TangentNumberChordRecursion

open Finset
open QOU.Observations.QCltMarkovTopWindow

/-! ## 1. The boustrophedon triangle as a difference array -/

/-- Entry `j` of row `n` of the Seidel–Entringer triangle. -/
def ent (n j : ℕ) : ℤ := ((entringerRow n).getD j 0 : ℕ)

theorem length_entringerRow : ∀ n, (entringerRow n).length = n + 1
  | 0 => rfl
  | n + 1 => by simp [entringerRow, length_entringerRow n]

theorem ent_succ_zero (n : ℕ) : ent (n + 1) 0 = 0 := by
  simp [ent, entringerRow]

theorem ent_succ_succ (n j : ℕ) (hj : j ≤ n) :
    ent (n + 1) (j + 1) = ent (n + 1) j + ent n (n - j) := by
  have hl := length_entringerRow n
  have h1 : j < (entringerRow n).reverse.length := by simp [hl]; omega
  simp only [ent, entringerRow]
  rw [List.getD_eq_getElem _ _ (by simp [hl]; omega), List.getD_eq_getElem _ _ (by simp [hl]; omega),
    List.getElem_succ_scanl, List.getD_eq_getElem _ _ (by omega)]
  push_cast
  congr 2
  rw [List.getElem_reverse]
  congr 1
  omega

theorem zigzag_eq_ent (n : ℕ) : (zigzag n : ℤ) = ent n n := by
  have hl := length_entringerRow n
  have hne : entringerRow n ≠ [] := by intro h; rw [h] at hl; simp at hl
  simp only [zigzag, ent]
  rw [List.getD_eq_getElem _ _ (by omega), List.getLastD_eq_getLast?, List.getLast?_eq_getLast hne,
    Option.getD_some, List.getLast_eq_getElem]
  congr 2
  omega

/-- The signed difference array of the triangle. -/
def arr (i j : ℕ) : ℤ :=
  (-1) ^ ((i + j + 1) / 2) * (if Even (i + j) then ent (i + j) j else ent (i + j) i)

theorem arr_succ (i j : ℕ) : arr i (j + 1) = arr i j + arr (i + 1) j := by
  have e : i + 1 + j = i + j + 1 := by omega
  simp only [arr, ← add_assoc, e]
  rcases Nat.even_or_odd' (i + j) with ⟨m, hm | hm⟩
  · have h1 : ¬ Even (i + j + 1) := by rw [hm]; simp [parity_simps]
    have h2 : Even (i + j) := by rw [hm]; simp
    rw [if_neg h1, if_pos h2, if_neg h1, ent_succ_succ (i + j) i (by omega),
      show i + j - i = j by omega, hm, show (2 * m + 1 + 1) / 2 = m + 1 by omega,
      show (2 * m + 1) / 2 = m by omega]
    ring
  · have h1 : Even (i + j + 1) := by rw [hm]; exact ⟨m + 1, by ring⟩
    have h2 : ¬ Even (i + j) := by rw [hm]; simp [parity_simps]
    rw [if_pos h1, if_neg h2, if_pos h1, ent_succ_succ (i + j) j (by omega),
      show i + j - j = i by omega, hm, show (2 * m + 1 + 1 + 1) / 2 = m + 1 by omega,
      show (2 * m + 1 + 1) / 2 = m + 1 by omega]
    ring

theorem arr_even (m : ℕ) (hm : 0 < m) : arr (2 * m) 0 = 0 := by
  obtain ⟨n, rfl⟩ : ∃ n, m = n + 1 := ⟨m - 1, by omega⟩
  simp only [arr, add_zero]
  rw [if_pos (by simp), show 2 * (n + 1) = (2 * n + 1) + 1 by ring, ent_succ_zero, mul_zero]

theorem arr_zero_odd (m : ℕ) : arr 0 (2 * m + 1) = 0 := by
  simp only [arr, zero_add]
  rw [if_neg (by simp [parity_simps]), ent_succ_zero, mul_zero]

theorem arr_odd (m : ℕ) : arr (2 * m + 1) 0 = -(-1) ^ m * zigzag (2 * m + 1) := by
  simp only [arr, add_zero]
  rw [if_neg (by simp [parity_simps]), zigzag_eq_ent, show (2 * m + 1 + 1) / 2 = m + 1 by omega]
  ring

theorem arr_zero_zero : arr 0 0 = 1 := by decide

/-! ## 2. The functional equation of the tangent numbers -/

/-- The signed tangent sequence: `0` at even places, `(-1)^m T_{2m+1}` at `2m + 1`. -/
def tanSeq (n : ℕ) : ℤ := 0 ^ n - arr n 0

theorem tanSeq_even (m : ℕ) : tanSeq (2 * m) = 0 := by
  rcases Nat.eq_zero_or_pos m with rfl | h
  · simp [tanSeq, arr_zero_zero]
  · rw [tanSeq, arr_even m h, zero_pow (by omega), sub_zero]

theorem tanSeq_odd (m : ℕ) : tanSeq (2 * m + 1) = (-1) ^ m * zigzag (2 * m + 1) := by
  rw [tanSeq, arr_odd, zero_pow (by omega)]; ring

open Polynomial in
/-- `T(x) + T(x - 2) = p(0) - p(-2)` on monomials: the coefficient form of
`tanh t · (e^t + e^{-t}) = e^t - e^{-t}`. -/
theorem tanSeq_functional (n : ℕ) :
    tanSeq n + ∑ m ∈ range (n + 1), (n.choose m : ℤ) * (-2) ^ (n - m) * tanSeq m
      = 0 ^ n - (-2) ^ n := by
  -- the functional `L (X^n) = arr n 0`
  let L : ℤ[X] →+ ℤ := AddMonoidHom.mk' (fun p => p.sum fun n a => a * arr n 0) fun p q =>
    Polynomial.sum_add_index p q _ (fun _ => zero_mul _) (fun _ _ _ => add_mul _ _ _)
  have hLX : ∀ n, L (X ^ n) = arr n 0 := fun n => by
    simp [L, ← Polynomial.monomial_one_right_eq_X_pow, Polynomial.sum_monomial_index]
  have hLarr : ∀ j i, L (X ^ i * (X + 1) ^ j) = arr i j := by
    intro j
    induction j with
    | zero => intro i; simpa using hLX i
    | succ j ih =>
      intro i
      rw [arr_succ, ← ih i, ← ih (i + 1), ← map_add]
      congr 1; ring
  -- parity of `L` about `0` and about `-1`
  have hP2 : ∀ p : ℤ[X], L (p.comp (-X)) + L p = 2 * p.eval 0 := by
    intro p
    induction p using Polynomial.induction_on' with
    | add p q hp hq => simp only [add_comp, map_add, eval_add]; linear_combination hp + hq
    | monomial n a =>
      rw [← C_mul_X_pow_eq_monomial]
      simp only [mul_comp, C_comp, pow_comp, X_comp, eval_mul, eval_C, eval_pow, eval_X]
      rw [← smul_eq_C_mul, ← smul_eq_C_mul, map_zsmul, map_zsmul, hLX, neg_pow,
        show ((-1 : ℤ[X]) ^ n * X ^ n) = ((-1 : ℤ) ^ n) • X ^ n by
          rw [smul_eq_C_mul]; simp, map_zsmul, hLX]
      simp only [smul_eq_mul]
      rcases Nat.even_or_odd' n with ⟨m, rfl | rfl⟩
      · rcases Nat.eq_zero_or_pos m with rfl | h
        · simp [arr_zero_zero]; ring
        · rw [arr_even m h, zero_pow (by omega)]; ring
      · rw [zero_pow (by omega), pow_succ, pow_mul]; ring
  have hP1 : ∀ p : ℤ[X], L ((p.comp (-X)).comp (X + 1)) = L (p.comp (X + 1)) := by
    intro p
    induction p using Polynomial.induction_on' with
    | add p q hp hq => simp only [add_comp, map_add, hp, hq]
    | monomial n a =>
      rw [← C_mul_X_pow_eq_monomial]
      simp only [mul_comp, C_comp, pow_comp, X_comp, neg_comp]
      have h0 := hLarr n 0
      rw [pow_zero, one_mul] at h0
      rw [← smul_eq_C_mul, ← smul_eq_C_mul, map_zsmul, map_zsmul, neg_pow (X + 1 : ℤ[X]) n,
        show ((-1 : ℤ[X]) ^ n * (X + 1) ^ n) = ((-1 : ℤ) ^ n) • (X + 1) ^ n by
          rw [smul_eq_C_mul]; simp, map_zsmul, h0]
      simp only [smul_eq_mul]
      rcases Nat.even_or_odd' n with ⟨m, rfl | rfl⟩
      · rw [pow_mul]; ring
      · rw [arr_zero_odd]; ring
  have key : L (X ^ n) + L ((X - 2) ^ n) = 2 * (-2) ^ n := by
    have a := hP2 ((X - 2) ^ n)
    have b := hP1 ((X - 1) ^ n)
    have e1 : (((X - 1 : ℤ[X]) ^ n).comp (-X)).comp (X + 1) = ((X - 2 : ℤ[X]) ^ n).comp (-X) := by
      simp only [pow_comp, sub_comp, X_comp, one_comp, neg_comp, ofNat_comp]; congr 1; ring
    have e2 : ((X - 1 : ℤ[X]) ^ n).comp (X + 1) = X ^ n := by
      simp only [pow_comp, sub_comp, X_comp, one_comp]; congr 1; ring
    rw [e1, e2] at b
    rw [b] at a
    rw [a]; simp
  have expand : L ((X - 2) ^ n)
      = ∑ m ∈ range (n + 1), (n.choose m : ℤ) * (-2) ^ (n - m) * arr m 0 := by
    rw [sub_eq_add_neg, add_pow, map_sum]
    refine sum_congr rfl (fun m _ => ?_)
    rw [show (X ^ m * (-2) ^ (n - m) * (n.choose m : ℤ[X]))
        = ((n.choose m : ℤ) * (-2) ^ (n - m)) • X ^ m by
          rw [smul_eq_C_mul]; simp; ring, map_zsmul, hLX, smul_eq_mul]
  have binom : ∑ m ∈ range (n + 1), (n.choose m : ℤ) * (-2) ^ (n - m) * 0 ^ m = (-2) ^ n := by
    rw [sum_range_succ', sum_eq_zero (fun m _ => by simp)]; simp
  rw [hLX, expand] at key
  simp only [tanSeq, mul_sub, sum_sub_distrib, binom]
  linear_combination -key

/-! ## 3. A power-series recursion solved by the tangent numbers -/

section Series

open PowerSeries

/-- `w = 1 + 2X`. -/
local notation "w" => (1 + 2 * (X : ℤ⟦X⟧))

/-- `X^m (1 + 2X)^{-(m+1)}`, by its coefficients. -/
def shiftSeries (m : ℕ) : ℤ⟦X⟧ := PowerSeries.mk (fun n => (n.choose m : ℤ) * (-2) ^ (n - m))

theorem w_mul_shift_zero : w * shiftSeries 0 = 1 := by
  ext n
  rw [add_mul, one_mul, map_add, show (2 : ℤ⟦X⟧) * X * shiftSeries 0 = X * (C 2 * shiftSeries 0) by
    rw [show (C (2 : ℤ) : ℤ⟦X⟧) = 2 from rfl]; ring]
  cases n with
  | zero => simp [shiftSeries]
  | succ n =>
    rw [coeff_succ_X_mul, coeff_C_mul, shiftSeries, coeff_mk, coeff_mk, coeff_one,
      if_neg (Nat.succ_ne_zero n)]
    simp [pow_succ]; ring

theorem w_mul_shift_succ (m : ℕ) : w * shiftSeries (m + 1) = X * shiftSeries m := by
  ext n
  rw [add_mul, one_mul, map_add,
    show (2 : ℤ⟦X⟧) * X * shiftSeries (m + 1) = X * (C 2 * shiftSeries (m + 1)) by
    rw [show (C (2 : ℤ) : ℤ⟦X⟧) = 2 from rfl]; ring]
  cases n with
  | zero => simp [shiftSeries]
  | succ n =>
    rw [coeff_succ_X_mul, coeff_succ_X_mul, coeff_C_mul, shiftSeries, shiftSeries, coeff_mk,
      coeff_mk, coeff_mk, Nat.choose_succ_succ, show n + 1 - (m + 1) = n - m by omega]
    push_cast
    rcases lt_or_ge n (m + 1) with h | h
    · rw [Nat.choose_eq_zero_of_lt h]; simp
    · rw [show n - m = (n - (m + 1)) + 1 by omega, pow_succ]; ring

theorem w_pow_mul_shift (m : ℕ) : w ^ (m + 1) * shiftSeries m = X ^ m := by
  induction m with
  | zero => rw [zero_add, pow_one, pow_zero, w_mul_shift_zero]
  | succ m ih =>
    rw [pow_succ, mul_assoc, w_mul_shift_succ, ← mul_assoc, mul_comm _ (X : ℤ⟦X⟧), mul_assoc, ih,
      pow_succ']

/-- Partial sums of the odd terms. -/
noncomputable def oddSum (K : ℕ) : ℤ⟦X⟧ :=
  ∑ i ∈ range K, C (tanSeq (2 * i + 1)) * (X ^ (2 * i + 1) + shiftSeries (2 * i + 1))

theorem oddSum_eq (K : ℕ) :
    oddSum K = ∑ m ∈ range (2 * K), C (tanSeq m) * (X ^ m + shiftSeries m) := by
  induction K with
  | zero => simp [oddSum]
  | succ K ih =>
    rw [show 2 * (K + 1) = 2 * K + 1 + 1 by ring, sum_range_succ, sum_range_succ, ← ih,
      tanSeq_even, map_zero, zero_mul, add_zero, oddSum, sum_range_succ, ← oddSum]

/-- The partial sums converge to `1 - (1 + 2X)^{-1}` in the `X`-adic topology. -/
theorem X_pow_dvd (K : ℕ) : (X : ℤ⟦X⟧) ^ (2 * K) ∣ 1 - shiftSeries 0 - oddSum K := by
  rw [X_pow_dvd_iff]
  intro n hn
  rw [oddSum_eq, map_sub, map_sub, map_sum]
  simp only [coeff_C_mul, map_add, coeff_X_pow, shiftSeries, coeff_mk, mul_add, sum_add_distrib,
    mul_ite, mul_one, mul_zero]
  rw [sum_ite_eq (range (2 * K)) n, if_pos (mem_range.mpr hn), coeff_one]
  have h1 : ∑ m ∈ range (2 * K), tanSeq m * ((n.choose m : ℤ) * (-2) ^ (n - m))
      = ∑ m ∈ range (n + 1), (n.choose m : ℤ) * (-2) ^ (n - m) * tanSeq m := by
    rw [← sum_subset (range_mono (show n + 1 ≤ 2 * K by omega))
      (fun m _ hm => by
        rw [mem_range, not_lt] at hm
        rw [Nat.choose_eq_zero_of_lt (by omega)]; simp)]
    exact sum_congr rfl (fun m _ => by ring)
  have h2 := tanSeq_functional n
  rw [h1]
  have h3 : (if n = 0 then (1 : ℤ) else 0) = 0 ^ n := by
    split_ifs with h <;> simp [h]
  rw [h3]
  simp only [Nat.choose_zero_right, Nat.cast_one, one_mul, Nat.sub_zero]
  linear_combination -h2

/-- **The recursion determines the tangent numbers.** If `P₀ = 1` and
`4X² P_{K+1} = w (S_K (w^{2K+2} + 1) - 2 w P_K)`, `S_K` the constant term of `P_K`, then
`2^K S_K = T_{2K+1}`. -/
theorem tangent_of_recursion (P : ℕ → ℤ⟦X⟧) (h0 : P 0 = 1)
    (hrec : ∀ K, 4 * X ^ 2 * P (K + 1)
      = w * (C (constantCoeff (P K)) * (w ^ (2 * K + 2) + 1) - 2 * w * P K)) (K : ℕ) :
    2 ^ K * constantCoeff (P K) = (zigzag (2 * K + 1) : ℤ) := by
  have hw0 : w * (1 - shiftSeries 0) = 2 * X := by
    rw [mul_sub, w_mul_shift_zero]; ring
  have hX : (X : ℤ⟦X⟧) ≠ 0 := X_ne_zero
  -- extraction of the constant term from the closed form
  have extract : ∀ K, w ^ (2 * K) * (w * (1 - shiftSeries 0 - oddSum K))
        = 2 * C ((-2) ^ K) * X ^ (2 * K + 1) * P K →
      (-2) ^ K * constantCoeff (P K) = tanSeq (2 * K + 1) := by
    intro K hK
    obtain ⟨Y, hY⟩ := X_pow_dvd (K + 1)
    have hs : oddSum (K + 1) = oddSum K
        + C (tanSeq (2 * K + 1)) * (X ^ (2 * K + 1) + shiftSeries (2 * K + 1)) := by
      rw [oddSum, sum_range_succ, ← oddSum]
    have hU := w_pow_mul_shift (2 * K + 1)
    have e : X ^ (2 * K + 1) * (2 * C ((-2) ^ K) * (w * P K))
        = X ^ (2 * K + 1) * (C (tanSeq (2 * K + 1)) * (w ^ (2 * K + 2) + 1)
            + X * (w ^ (2 * K + 2) * Y)) := by
      rw [hs] at hY
      have hU' : w ^ (2 * K + 2) * shiftSeries (2 * K + 1) = X ^ (2 * K + 1) := hU
      linear_combination (-w) * hK + w ^ (2 * K + 2) * hY + C (tanSeq (2 * K + 1)) * hU'
    have e' := mul_left_cancel₀ (pow_ne_zero _ hX) e
    have c := congrArg constantCoeff e'
    simp only [map_mul, map_add, map_one, map_pow, constantCoeff_X, constantCoeff_C, mul_zero,
      add_zero, one_pow, one_mul, zero_mul, map_ofNat] at c
    linarith
  have main : ∀ K, w ^ (2 * K) * (w * (1 - shiftSeries 0 - oddSum K))
        = 2 * C ((-2) ^ K) * X ^ (2 * K + 1) * P K := by
    intro K
    induction K with
    | zero => simp [oddSum, h0, hw0]
    | succ K ih =>
      have hs : oddSum (K + 1) = oddSum K
          + C (tanSeq (2 * K + 1)) * (X ^ (2 * K + 1) + shiftSeries (2 * K + 1)) := by
        rw [oddSum, sum_range_succ, ← oddSum]
      have hU' : w ^ (2 * K + 2) * shiftSeries (2 * K + 1) = X ^ (2 * K + 1) :=
        w_pow_mul_shift (2 * K + 1)
      have hS := extract K ih
      rw [← hS, map_mul] at hs
      have hc : (C ((-2 : ℤ) ^ (K + 1)) : ℤ⟦X⟧) = -2 * C ((-2) ^ K) := by
        rw [pow_succ, map_mul, show (C (-2 : ℤ) : ℤ⟦X⟧) = -2 by simp]; ring
      rw [hs, hc]
      linear_combination w ^ 2 * ih + C ((-2) ^ K) * X ^ (2 * K + 1) * hrec K
        - w * C ((-2) ^ K) * C (constantCoeff (P K)) * hU'
  have h := extract K (main K)
  rw [tanSeq_odd] at h
  have : ((-1 : ℤ) ^ K) * (2 ^ K * constantCoeff (P K)) = (-1) ^ K * zigzag (2 * K + 1) := by
    rw [← h, ← mul_assoc, ← mul_pow]; norm_num
  exact mul_left_cancel₀ (pow_ne_zero _ (by norm_num)) this

end Series

/-! ## 4. The chord recursion -/

/-- `chord K j`: the number of ways to grow a chain of `K + 1` chords on a circle, each new chord
crossing the previous one, so that the last chord cuts off `j` of the other `2K` end points. -/
def chord : ℕ → ℕ → ℤ
  | 0, j => if j = 0 then 1 else 0
  | K + 1, j => ∑ d ∈ range j, ∑ e ∈ range (2 * K + 2 - j), chord K (d + e)

theorem chord_symm (K j : ℕ) (hj : j ≤ 2 * K) : chord K (2 * K - j) = chord K j := by
  cases K with
  | zero => simp only [Nat.mul_zero, Nat.le_zero] at hj; simp [hj]
  | succ K =>
    simp only [chord]
    rw [show 2 * K + 2 - (2 * (K + 1) - j) = j by omega,
      show 2 * (K + 1) - j = 2 * K + 2 - j by omega, sum_comm]
    simp only [add_comm]

/-- The total count `S_K`. -/
def chordTotal (K : ℕ) : ℤ := ∑ j ∈ range (2 * K + 1), chord K j

/-- The generating identity of one step of the recursion, over any commutative ring. -/
theorem chord_step {R : Type*} [CommRing R] (K : ℕ) (x : R) :
    (x - 1) ^ 2 * ∑ j ∈ range (2 * (K + 1) + 1), (chord (K + 1) j : R) * x ^ j
      = x * ((chordTotal K : R) * (x ^ (2 * K + 2) + 1)
          - 2 * x * ∑ i ∈ range (2 * K + 1), (chord K i : R) * x ^ i) := by
  have h1 : ∑ j ∈ range (2 * (K + 1) + 1), (chord (K + 1) j : R) * x ^ j
      = ∑ i ∈ range (2 * K + 1), (chord K i : R)
          * (x * (∑ d ∈ range (i + 1), x ^ d) * ∑ c ∈ range (2 * K + 1 - i), x ^ c) := by
    have l : ∑ j ∈ range (2 * (K + 1) + 1), (chord (K + 1) j : R) * x ^ j
        = ∑ p ∈ (range (2 * (K + 1) + 1)).sigma
            (fun j => (range j) ×ˢ (range (2 * K + 2 - j))),
            (chord K (p.2.1 + p.2.2) : R) * x ^ p.1 := by
      rw [sum_sigma]
      refine sum_congr rfl (fun j _ => ?_)
      rw [sum_product, chord]
      push_cast
      simp only [sum_mul]
    have r : ∑ i ∈ range (2 * K + 1), (chord K i : R)
          * (x * (∑ d ∈ range (i + 1), x ^ d) * ∑ c ∈ range (2 * K + 1 - i), x ^ c)
        = ∑ p ∈ (range (2 * K + 1)).sigma
            (fun i => (range (i + 1)) ×ˢ (range (2 * K + 1 - i))),
            (chord K p.1 : R) * x ^ (p.2.1 + 1 + p.2.2) := by
      rw [sum_sigma]
      refine sum_congr rfl (fun i _ => ?_)
      rw [sum_product, mul_assoc, sum_mul_sum, mul_sum, mul_sum]
      refine sum_congr rfl (fun d _ => ?_)
      rw [mul_sum, mul_sum]
      exact sum_congr rfl (fun c _ => by ring)
    rw [l, r]
    refine sum_nbij' (fun p => ⟨p.2.1 + p.2.2, (p.2.1, p.1 - p.2.1 - 1)⟩)
      (fun p => ⟨p.2.1 + 1 + p.2.2, (p.2.1, p.1 - p.2.1)⟩) ?_ ?_ ?_ ?_ ?_
    · rintro ⟨j, d, e⟩ h
      simp only [mem_sigma, mem_product, mem_range] at h ⊢; omega
    · rintro ⟨i, d, c⟩ h
      simp only [mem_sigma, mem_product, mem_range] at h ⊢; omega
    · rintro ⟨j, d, e⟩ h
      simp only [mem_sigma, mem_product, mem_range] at h
      simp only [Sigma.mk.injEq, heq_eq_eq, Prod.mk.injEq, true_and]; omega
    · rintro ⟨i, d, c⟩ h
      simp only [mem_sigma, mem_product, mem_range] at h
      simp only [Sigma.mk.injEq, heq_eq_eq, Prod.mk.injEq, true_and]; omega
    · rintro ⟨j, d, e⟩ h
      simp only [mem_sigma, mem_product, mem_range] at h
      simp only
      rw [show d + 1 + (j - d - 1) = j by omega]
  have hsym : ∑ i ∈ range (2 * K + 1), (chord K i : R) * x ^ (2 * K - i)
      = ∑ i ∈ range (2 * K + 1), (chord K i : R) * x ^ i := by
    rw [← sum_range_reflect]
    refine sum_congr rfl (fun i hi => ?_)
    rw [mem_range] at hi
    rw [show 2 * K + 1 - 1 - i = 2 * K - i by omega, chord_symm K i (by omega),
      show 2 * K - (2 * K - i) = i by omega]
  rw [h1, mul_sum]
  have h2 : ∀ i ∈ range (2 * K + 1), (x - 1) ^ 2 * ((chord K i : R)
          * (x * (∑ d ∈ range (i + 1), x ^ d) * ∑ c ∈ range (2 * K + 1 - i), x ^ c))
      = x * ((chord K i : R) * (x ^ (2 * K + 2) + 1)) - x * (x * ((chord K i : R) * x ^ i))
          - x * (x * ((chord K i : R) * x ^ (2 * K - i))) := by
    intro i hi
    rw [mem_range] at hi
    have g1 := geom_sum_mul x (i + 1)
    have g2 := geom_sum_mul x (2 * K + 1 - i)
    rw [show 2 * K + 1 - i = (2 * K - i) + 1 by omega] at g2 ⊢
    have g3 : x ^ (2 * K + 2) = x ^ (i + 1) * x ^ (2 * K - i + 1) := by
      rw [← pow_add]; congr 1; omega
    rw [g3]
    linear_combination (chord K i : R) * x * ((x - 1) * ∑ c ∈ range (2 * K - i + 1), x ^ c) * g1
      + (chord K i : R) * x * (x ^ (i + 1) - 1) * g2
  rw [sum_congr rfl h2, sum_sub_distrib, sum_sub_distrib, ← mul_sum, ← mul_sum, ← mul_sum,
    ← mul_sum, ← mul_sum, hsym, ← sum_mul, chordTotal]
  push_cast
  ring

/-- **The chord chains are counted by the tangent numbers**: `2^K S_K = T_{2K+1}`. -/
theorem chordTotal_eq (K : ℕ) : 2 ^ K * chordTotal K = (zigzag (2 * K + 1) : ℤ) := by
  let P : ℕ → PowerSeries ℤ := fun K =>
    ∑ j ∈ range (2 * K + 1), (chord K j : PowerSeries ℤ) * (1 + 2 * PowerSeries.X) ^ j
  have hc : ∀ K, PowerSeries.constantCoeff (P K) = chordTotal K := fun K => by
    simp [P, chordTotal]
  have h0 : P 0 = 1 := by simp [P, chord]
  rw [← hc K]
  refine tangent_of_recursion P h0 (fun K => ?_) K
  have h := chord_step K (1 + 2 * PowerSeries.X : PowerSeries ℤ)
  rw [hc K, show (PowerSeries.C (chordTotal K) : PowerSeries ℤ) = (chordTotal K : PowerSeries ℤ) by
    simp]
  rw [← h]
  simp only [P]
  ring

end QOU.Observations.TangentNumberChordRecursion
