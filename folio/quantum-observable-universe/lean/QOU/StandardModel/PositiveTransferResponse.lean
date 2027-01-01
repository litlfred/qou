import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic

/-!
# The charge response of a positive transfer matrix

A system on a circle of `N` time steps with transfer matrix `T ≥ 0`. In the eigenbasis of `T`, with
eigenvalues `w i ≥ 0`, let `Y i j ≥ 0` be the squared size of the matrix entries of a charge operator, a
symmetric array. Its response to a wave in time is

`∑ i j, Y i j * ∑ n < N, (w i)^(N-n) * (w j)^n * C n`,

where `C n` is the cosine of `n` steps of the wave. Only two facts about the wave are used: the recursion
`C (n+2) = 2 c C (n+1) - C n` with `C 0 = 1`, `C 1 = c`, and that it closes up after `N` steps.

* `wave_sum`: the sum over time in closed form, over any commutative ring.
* `pair_nonneg`, `response_nonneg`: the response is never negative.
* `response_antitone`: the response does not rise with the frequency (`c < 1` is the cosine of the frequency).
* `response_mul_monotone`: the response times `2 - 2 c` does not fall with the frequency.

The levels form a finite set here. No probability law is used, so the argument applies to one spin 1/2 strand
whose determinant changes sign. The passage to infinitely many levels, and that the transfer matrix is
positive for bare mass above `-1`, are proved by hand in
`docs/audits/2026-12-29-fine-structure-spin-half-negative-mass.md`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.PositiveTransferResponse

open Finset

/-- The cosine of `n` steps of a wave, as a polynomial in the cosine `c` of one step. -/
def wave {R : Type*} [CommRing R] (c : R) : ℕ → R
  | 0 => 1
  | 1 => c
  | n + 2 => 2 * c * wave c (n + 1) - wave c n

/-- The sum over time for one ordered pair of levels. -/
def timeSum {R : Type*} [CommRing R] (x y c : R) (N : ℕ) : R :=
  ∑ n ∈ range N, x ^ (N - n) * y ^ n * wave c n

section Ring
variable {R : Type*} [CommRing R]

theorem timeSum_succ (x y c : R) (N : ℕ) :
    timeSum x y c (N + 1) = x * (timeSum x y c N + y ^ N * wave c N) := by
  unfold timeSum
  rw [sum_range_succ, mul_add, mul_sum]
  congr 1
  · refine sum_congr rfl fun n hn => ?_
    have h : N + 1 - n = (N - n) + 1 := by have := mem_range.1 hn; omega
    rw [h, pow_succ]; ring
  · simp [mul_assoc]

theorem wave_sum (x y c : R) (N : ℕ) :
    (x ^ 2 + y ^ 2 - 2 * x * y * c) * timeSum x y c (N + 1) =
      x * (x ^ (N + 1) * (x - y * c) - y ^ (N + 1) * (x * wave c (N + 1) - y * wave c N)) := by
  induction N with
  | zero => simp [timeSum, wave]; ring
  | succ N ih =>
    rw [timeSum_succ, show wave c (N + 1 + 1) = 2 * c * wave c (N + 1) - wave c N from rfl]
    linear_combination x * ih

/-- For a wave that closes up after `N + 1` steps, both orders of a pair of levels together. -/
theorem pair_sum (x y c : R) (N : ℕ) (h1 : wave c (N + 1) = 1) (h0 : wave c N = c) :
    (x ^ 2 + y ^ 2 - 2 * x * y * c) * (timeSum x y c (N + 1) + timeSum y x c (N + 1)) =
      (x ^ (N + 1) - y ^ (N + 1)) * (x ^ 2 - y ^ 2) := by
  have a := wave_sum x y c N
  have b := wave_sum y x c N
  rw [h1, h0] at a b
  linear_combination a + b

theorem wave_one (n : ℕ) : wave (1 : R) n = 1 := by
  induction n using Nat.twoStepInduction with
  | zero => rfl
  | one => rfl
  | more n a b => rw [wave, a, b]; ring

end Ring

section Order
variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

theorem gap_nonneg (x y : K) (hx : 0 ≤ x) (hy : 0 ≤ y) (N : ℕ) :
    0 ≤ (x ^ (N + 1) - y ^ (N + 1)) * (x ^ 2 - y ^ 2) := by
  rcases le_total x y with h | h
  · exact mul_nonneg_of_nonpos_of_nonpos (sub_nonpos.2 (pow_le_pow_left₀ hx h _))
      (sub_nonpos.2 (pow_le_pow_left₀ hx h _))
  · exact mul_nonneg (sub_nonneg.2 (pow_le_pow_left₀ hy h _))
      (sub_nonneg.2 (pow_le_pow_left₀ hy h _))

theorem denom_nonneg (x y c : K) (hx : 0 ≤ x) (hy : 0 ≤ y) (hc : c ≤ 1) :
    0 ≤ x ^ 2 + y ^ 2 - 2 * x * y * c := by
  nlinarith [sq_nonneg (x - y), mul_nonneg (mul_nonneg hx hy) (sub_nonneg.2 hc)]

/-- The denominator vanishes only if both levels vanish or the wave is constant and the levels agree. -/
theorem denom_zero (x y c : K) (hx : 0 ≤ x) (hy : 0 ≤ y) (hc : c ≤ 1)
    (h : x ^ 2 + y ^ 2 - 2 * x * y * c = 0) : x = y ∧ (x = 0 ∨ c = 1) := by
  have p := mul_nonneg (mul_nonneg hx hy) (sub_nonneg.2 hc)
  have e : x = y := by
    have : (x - y) ^ 2 = 0 := le_antisymm (by nlinarith) (sq_nonneg _)
    exact sub_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 this)
  subst e
  refine ⟨rfl, ?_⟩
  have : x * x * (1 - c) = 0 := by
    have h2 : 2 * (x * x * (1 - c)) = 0 := by linear_combination h
    exact (mul_eq_zero.1 h2).resolve_left two_ne_zero
  rcases mul_eq_zero.1 this with q | q
  · exact Or.inl (mul_self_eq_zero.1 q)
  · exact Or.inr (by linarith)

theorem pair_nonneg (x y c : K) (hx : 0 ≤ x) (hy : 0 ≤ y) (hc : c ≤ 1) (N : ℕ)
    (h1 : wave c (N + 1) = 1) (h0 : wave c N = c) :
    0 ≤ timeSum x y c (N + 1) + timeSum y x c (N + 1) := by
  rcases (denom_nonneg x y c hx hy hc).eq_or_lt with h | h
  · obtain ⟨rfl, rfl | rfl⟩ := denom_zero x y c hx hy hc h.symm
    · simp [timeSum_succ]
    · have : 0 ≤ timeSum x x (1 : K) (N + 1) :=
        sum_nonneg fun n _ => by rw [wave_one]; positivity
      linarith
  · refine nonneg_of_mul_nonneg_right ?_ h
    rw [pair_sum x y c N h1 h0]; exact gap_nonneg x y hx hy N

variable {ι : Type*} [Fintype ι]

/-- The response to a wave of cosine `c` on `N` time steps, up to positive factors: `1 / ∑ (w i)^N` and
the size of the background. -/
def response (w : ι → K) (Y : ι → ι → K) (c : K) (N : ℕ) : K :=
  ∑ i, ∑ j, Y i j * timeSum (w i) (w j) c N

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem two_response (w : ι → K) (Y : ι → ι → K) (hs : ∀ i j, Y i j = Y j i) (c : K) (N : ℕ) :
    2 * response w Y c N =
      ∑ i, ∑ j, Y i j * (timeSum (w i) (w j) c N + timeSum (w j) (w i) c N) := by
  have e : response w Y c N = ∑ i, ∑ j, Y i j * timeSum (w j) (w i) c N := by
    unfold response
    rw [sum_comm]
    exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by rw [hs j i]
  rw [two_mul]
  nth_rewrite 2 [e]
  simp only [response, ← sum_add_distrib, mul_add]

theorem response_nonneg (w : ι → K) (hw : ∀ i, 0 ≤ w i) (Y : ι → ι → K) (hY : ∀ i j, 0 ≤ Y i j)
    (hs : ∀ i j, Y i j = Y j i) (c : K) (hc : c ≤ 1) (N : ℕ)
    (h1 : wave c (N + 1) = 1) (h0 : wave c N = c) : 0 ≤ response w Y c (N + 1) := by
  have h := two_response w Y hs c (N + 1)
  have : 0 ≤ 2 * response w Y c (N + 1) := h ▸ sum_nonneg fun i _ => sum_nonneg fun j _ =>
    mul_nonneg (hY i j) (pair_nonneg _ _ c (hw i) (hw j) hc N h1 h0)
  linarith

/-- For two waves of cosines `c' ≤ c < 1` that both close up: the faster one gets the smaller response. -/
theorem pair_antitone (x y c c' : K) (hx : 0 ≤ x) (hy : 0 ≤ y) (hc : c < 1) (hcc : c' ≤ c) (N : ℕ)
    (h1 : wave c (N + 1) = 1) (h0 : wave c N = c) (h1' : wave c' (N + 1) = 1) (h0' : wave c' N = c') :
    timeSum x y c' (N + 1) + timeSum y x c' (N + 1) ≤ timeSum x y c (N + 1) + timeSum y x c (N + 1) := by
  rcases (denom_nonneg x y c hx hy hc.le).eq_or_lt with h | h
  · obtain ⟨rfl, rfl | rfl⟩ := denom_zero x y c hx hy hc.le h.symm
    · simp [timeSum_succ]
    · exact absurd hc (lt_irrefl _)
  · have a := pair_sum x y c N h1 h0
    have b := pair_sum x y c' N h1' h0'
    have p := pair_nonneg x y c' hx hy (hcc.trans hc.le) N h1' h0'
    refine le_of_mul_le_mul_left ?_ h
    rw [a, ← b]
    refine mul_le_mul_of_nonneg_right ?_ p
    nlinarith [mul_nonneg (mul_nonneg hx hy) (sub_nonneg.2 hcc)]

theorem response_antitone (w : ι → K) (hw : ∀ i, 0 ≤ w i) (Y : ι → ι → K) (hY : ∀ i j, 0 ≤ Y i j)
    (hs : ∀ i j, Y i j = Y j i) (c c' : K) (hc : c < 1) (hcc : c' ≤ c) (N : ℕ)
    (h1 : wave c (N + 1) = 1) (h0 : wave c N = c) (h1' : wave c' (N + 1) = 1) (h0' : wave c' N = c') :
    response w Y c' (N + 1) ≤ response w Y c (N + 1) := by
  have a := two_response w Y hs c (N + 1)
  have b := two_response w Y hs c' (N + 1)
  have : 2 * response w Y c' (N + 1) ≤ 2 * response w Y c (N + 1) := by
    rw [a, b]
    exact sum_le_sum fun i _ => sum_le_sum fun j _ => mul_le_mul_of_nonneg_left
      (pair_antitone _ _ c c' (hw i) (hw j) hc hcc N h1 h0 h1' h0') (hY i j)
  linarith

theorem pair_mul_monotone (x y c c' : K) (hx : 0 ≤ x) (hy : 0 ≤ y) (hc : c < 1) (hcc : c' ≤ c) (N : ℕ)
    (h1 : wave c (N + 1) = 1) (h0 : wave c N = c) (h1' : wave c' (N + 1) = 1) (h0' : wave c' N = c') :
    (2 - 2 * c) * (timeSum x y c (N + 1) + timeSum y x c (N + 1)) ≤
      (2 - 2 * c') * (timeSum x y c' (N + 1) + timeSum y x c' (N + 1)) := by
  rcases (denom_nonneg x y c hx hy hc.le).eq_or_lt with h | h
  · obtain ⟨rfl, rfl | rfl⟩ := denom_zero x y c hx hy hc.le h.symm
    · simp [timeSum_succ]
    · exact absurd hc (lt_irrefl _)
  · have a := pair_sum x y c N h1 h0
    have b := pair_sum x y c' N h1' h0'
    have p := pair_nonneg x y c' hx hy (hcc.trans hc.le) N h1' h0'
    refine le_of_mul_le_mul_left ?_ h
    have e : (x ^ 2 + y ^ 2 - 2 * x * y * c) * ((2 - 2 * c) *
        (timeSum x y c (N + 1) + timeSum y x c (N + 1))) = (2 - 2 * c) *
        ((x ^ 2 + y ^ 2 - 2 * x * y * c') * (timeSum x y c' (N + 1) + timeSum y x c' (N + 1))) := by
      rw [b, ← a]; ring
    rw [e, ← mul_assoc, ← mul_assoc]
    refine mul_le_mul_of_nonneg_right ?_ p
    nlinarith [mul_nonneg (sq_nonneg (x - y)) (sub_nonneg.2 hcc)]

theorem response_mul_monotone (w : ι → K) (hw : ∀ i, 0 ≤ w i) (Y : ι → ι → K)
    (hY : ∀ i j, 0 ≤ Y i j) (hs : ∀ i j, Y i j = Y j i) (c c' : K) (hc : c < 1) (hcc : c' ≤ c) (N : ℕ)
    (h1 : wave c (N + 1) = 1) (h0 : wave c N = c) (h1' : wave c' (N + 1) = 1) (h0' : wave c' N = c') :
    (2 - 2 * c) * response w Y c (N + 1) ≤ (2 - 2 * c') * response w Y c' (N + 1) := by
  have a := two_response w Y hs c (N + 1)
  have b := two_response w Y hs c' (N + 1)
  have : (2 - 2 * c) * (2 * response w Y c (N + 1)) ≤ (2 - 2 * c') * (2 * response w Y c' (N + 1)) := by
    rw [a, b]
    simp only [mul_sum]
    refine sum_le_sum fun i _ => sum_le_sum fun j _ => ?_
    have h := mul_le_mul_of_nonneg_left
      (pair_mul_monotone _ _ c c' (hw i) (hw j) hc hcc N h1 h0 h1' h0') (hY i j)
    linarith
  linarith

end Order

end QOU.StandardModel.PositiveTransferResponse
