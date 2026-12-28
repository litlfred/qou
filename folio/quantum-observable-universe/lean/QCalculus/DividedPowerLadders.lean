import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Evaluating truncated series by ladders without division

`ladder` is the general step: a sum of fractions `yₙ / Dₙ` over the common denominator `∏ Dₙ` is computed by a recurrence with
two multiplications and one addition per term, and no division. The other theorems apply it to the `q`-exponential, to the
logarithm of a finite `q`-Pochhammer product, to the first Wronskian series of the figure-eight knot, and to the colour weights
`[k+1] / [2]ᵏ`.
-/

namespace QCalculus.DividedPowerLadders

open Finset

variable {R : Type*} [CommRing R]

/-- The numerator of `∑ yₙ / Dₙ` over the common denominator `∏ Dₙ`. -/
def num (D y : ℕ → R) : ℕ → R
  | 0 => 0
  | n + 1 => D n * num D y n + (∏ k ∈ range n, D k) * y n

/-- If `Dₙ xₙ = yₙ` for every `n`, then the common denominator times the sum of the `xₙ` is the numerator of the ladder. -/
theorem ladder {D x y : ℕ → R} (h : ∀ n, D n * x n = y n) (N : ℕ) :
    (∏ k ∈ range N, D k) * ∑ n ∈ range N, x n = num D y N := by
  induction N with
  | zero => simp [num]
  | succ N ih => rw [prod_range_succ, sum_range_succ, num, ← ih, ← h]; ring

/-- For a sequence with `x₀ = 1` and `dₙ₊₁ xₙ₊₁ = eₙ₊₁ xₙ`, the numerators over the denominators `d₁ ⋯ d_N`. -/
def ratioNum (d e : ℕ → R) : ℕ → R
  | 0 => 1
  | n + 1 => d n * ratioNum d e n + ∏ k ∈ range (n + 1), e k

theorem ratio_ladder {d e x : ℕ → R} (h0 : x 0 = 1) (h : ∀ n, d n * x (n + 1) = e n * x n) (N : ℕ) :
    (∏ k ∈ range N, d k) * x N = ∏ k ∈ range N, e k ∧
      (∏ k ∈ range N, d k) * ∑ n ∈ range (N + 1), x n = ratioNum d e N := by
  have h1 : ∀ N, (∏ k ∈ range N, d k) * x N = ∏ k ∈ range N, e k := fun N => by
    induction N with
    | zero => simp [h0]
    | succ N ih =>
      rw [prod_range_succ, prod_range_succ, ← ih]
      linear_combination (∏ k ∈ range N, d k) * h N
  refine ⟨h1 N, ?_⟩
  induction N with
  | zero => simp [ratioNum, h0]
  | succ N ih =>
    rw [sum_range_succ, mul_add, h1, ratioNum, ← ih, prod_range_succ]
    ring

/-- **The `q`-exponential ladder.** Let `c₀ = 1` and `(1 - pⁿ⁺¹) cₙ₊₁ = p cₙ`. -/
theorem q_exponential {p : R} {c : ℕ → R} (h0 : c 0 = 1) (h : ∀ n, (1 - p ^ (n + 1)) * c (n + 1) = p * c n) (z : R) (N : ℕ) :
    (1 - p * z) * ∑ n ∈ range (N + 1), c n * z ^ n - ∑ n ∈ range (N + 1), c n * (p * z) ^ n = -p * c N * z ^ (N + 1) ∧
    (∏ k ∈ range N, (1 - p ^ (k + 1))) * c N = p ^ N ∧
    (∏ k ∈ range N, (1 - p ^ (k + 1))) * ∑ n ∈ range (N + 1), c n * z ^ n =
      ratioNum (fun n => 1 - p ^ (n + 1)) (fun _ => p * z) N := by
  refine ⟨?_, ?_, ?_⟩
  · induction N with
    | zero => simp [h0]
    | succ N ih =>
      rw [sum_range_succ, sum_range_succ (fun n => c n * (p * z) ^ n)]
      linear_combination ih + z ^ (N + 1) * h N
  · have := (ratio_ladder (d := fun n => 1 - p ^ (n + 1)) (e := fun _ => p) h0 h N).1
    simpa using this
  · refine (ratio_ladder (d := fun n => 1 - p ^ (n + 1)) (e := fun _ => p * z) (x := fun n => c n * z ^ n) (by simp [h0]) (fun n => ?_) N).2
    show (1 - p ^ (n + 1)) * (c (n + 1) * z ^ (n + 1)) = p * z * (c n * z ^ n)
    linear_combination z ^ (n + 1) * h n

/-- The power sums of `p, p², …, p^N`, with the denominator `1 - pⁿ` cleared. -/
theorem power_sum (p : R) (N n : ℕ) : (1 - p ^ n) * ∑ k ∈ range N, (p ^ (k + 1)) ^ n = p ^ n * (1 - p ^ (N * n)) := by
  induction N with
  | zero => simp
  | succ N ih => rw [sum_range_succ, mul_add, ih]; ring

/-- **The logarithm ladder.** If `ℓₙ` is the coefficient of `zⁿ⁺¹` in `-∑_{k=1}^N log(1 - pᵏ z)`, that is
`(n+1) ℓₙ = ∑ₖ p^{k(n+1)}`, then `(n+1)(1 - pⁿ⁺¹) ℓₙ = pⁿ⁺¹ (1 - p^{N(n+1)})`, and the partial sums have a ladder over `ℤ[p, z]`. -/
theorem logarithm {p : R} {N : ℕ} {l : ℕ → R} (h : ∀ n, ((n + 1 : ℕ) : R) * l n = ∑ k ∈ range N, (p ^ (k + 1)) ^ (n + 1)) (z : R) :
    (∀ n, ((n + 1 : ℕ) : R) * (1 - p ^ (n + 1)) * l n = p ^ (n + 1) * (1 - p ^ (N * (n + 1)))) ∧
    ∀ M, (∏ n ∈ range M, ((n + 1 : ℕ) : R) * (1 - p ^ (n + 1))) * ∑ n ∈ range M, l n * z ^ (n + 1) =
      num (fun n => ((n + 1 : ℕ) : R) * (1 - p ^ (n + 1))) (fun n => p ^ (n + 1) * (1 - p ^ (N * (n + 1))) * z ^ (n + 1)) M := by
  have k : ∀ n, ((n + 1 : ℕ) : R) * (1 - p ^ (n + 1)) * l n = p ^ (n + 1) * (1 - p ^ (N * (n + 1))) := fun n => by
    rw [← power_sum, ← h]; ring
  exact ⟨k, fun M => ladder (fun n => by rw [← k]; ring) M⟩

/-- **The figure-eight series.** Let `g₀ = 1` and `(1 - qⁿ⁺¹)² gₙ₊₁ = -qⁿ⁺¹ gₙ`. Then `(q;q)_N² g_N = (-1)^N q^{N(N+1)/2}`, and the
partial sums times `(q;q)_N²` have a ladder over `ℤ[q]`. -/
theorem figure_eight {q : R} {g : ℕ → R} (h0 : g 0 = 1) (h : ∀ n, (1 - q ^ (n + 1)) ^ 2 * g (n + 1) = -q ^ (n + 1) * g n) (N : ℕ) :
    (∏ k ∈ range N, (1 - q ^ (k + 1))) ^ 2 * g N = (-1) ^ N * q ^ (N * (N + 1) / 2) ∧
    (∏ k ∈ range N, (1 - q ^ (k + 1))) ^ 2 * ∑ n ∈ range (N + 1), g n =
      ratioNum (fun n => (1 - q ^ (n + 1)) ^ 2) (fun n => -q ^ (n + 1)) N := by
  obtain ⟨h1, h2⟩ := ratio_ladder (d := fun n => (1 - q ^ (n + 1)) ^ 2) (e := fun n => -q ^ (n + 1)) h0 h N
  rw [prod_pow] at h1 h2
  refine ⟨h1.trans ?_, h2⟩
  clear h1 h2
  induction N with
  | zero => simp
  | succ N ih =>
    rw [prod_range_succ, ih, show (N + 1) * (N + 1 + 1) / 2 = N * (N + 1) / 2 + (N + 1) by
      rw [show (N + 1) * (N + 1 + 1) = N * (N + 1) + (N + 1) * 2 by ring, Nat.add_mul_div_right _ _ (by norm_num)]]
    ring

/-- **The colour weights.** Let `[0] = 0`, `[1] = 1`, `[m+2] = (q + q⁻¹) [m+1] - [m]`, let `A₀ = 0`, `A₁ = 1`,
`Aⱼ₊₂ = (q² + 1) Aⱼ₊₁ - q² Aⱼ`, and let `w = [2]⁻¹`. -/
theorem colour_weight {q qi w : R} (hq : q * qi = 1) (hw : (q + qi) * w = 1) {b A : ℕ → R} (b0 : b 0 = 0) (b1 : b 1 = 1)
    (hb : ∀ m, b (m + 2) = (q + qi) * b (m + 1) - b m) (A0 : A 0 = 0) (A1 : A 1 = 1)
    (hA : ∀ j, A (j + 2) = (q ^ 2 + 1) * A (j + 1) - q ^ 2 * A j) :
    (∀ j, A (j + 1) = q ^ j * b (j + 1)) ∧ (∀ j, (q ^ 2 + 1) ^ j * (b (j + 1) * w ^ j) = A (j + 1)) ∧
    ∀ N, q ^ 2 * (q ^ 2 + 1) ^ N * ∑ j ∈ range N, b (j + 1) * w ^ j =
      (q ^ 2 + 1) ^ 2 * ((q ^ 2 + 1) ^ N - A (N + 1)) + (q ^ 2 + 1) * q ^ 2 * A N := by
  have e1 : ∀ j, A (j + 1) = q ^ j * b (j + 1) ∧ A (j + 2) = q ^ (j + 1) * b (j + 2) := fun j => by
    induction j with
    | zero => refine ⟨by simp [A1, b1], ?_⟩; rw [hA, hb, A1, A0, b1, b0]; linear_combination -hq
    | succ j ih =>
      refine ⟨ih.2, ?_⟩
      rw [hA (j + 1), ih.1, ih.2, hb (j + 1)]
      linear_combination (-q ^ (j + 1) * b (j + 2)) * hq
  have e2 : (q ^ 2 + 1) * w = q := by linear_combination q * hw - w * hq
  have e3 : ∀ j, (q ^ 2 + 1) ^ j * (b (j + 1) * w ^ j) = A (j + 1) := fun j => by
    rw [(e1 j).1, mul_left_comm, ← mul_pow, e2, mul_comm]
  refine ⟨fun j => (e1 j).1, e3, fun N => ?_⟩
  induction N with
  | zero => simp [A0, A1]
  | succ N ih =>
    rw [sum_range_succ, hA]
    linear_combination (q ^ 2 + 1) * ih + q ^ 2 * (q ^ 2 + 1) * e3 N

end QCalculus.DividedPowerLadders
