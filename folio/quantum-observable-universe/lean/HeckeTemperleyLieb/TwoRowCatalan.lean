import HeckeTemperleyLieb.BallotNumbers
import Mathlib.Tactic.LinearCombination

/-!
# Two-row Hecke blocks: the Catalan count and nonvanishing quantum integers

Counting core of Step 4 of
`docs/audits/2026-10-11-drinfeld-kohno-sl2-via-emvz.md`.

* `twoRow_sum_sq_eq_catalan`: with `f n k = C(n,k) − C(n,k−1)` — the number of standard Young tableaux of the two-row shape `(n − k, k)`
  (`QOU.SchurWeyl.TwoRowSYTBallot.numSYT_twoRow_eq_ballot`) — the sum of `(f n k)²` over the two-row
  shapes `0 ≤ k ≤ n/2` is the Catalan number `C_n` (a restatement of
  `QOU.Mathlib.ballot_sq_sum_catalan`, which proved it first). Read through Wedderburn,
  the two-row blocks of the Hecke algebra `H_n(q)` have total dimension
  `C_n = dim End_{gl₂}(V^{⊗n})`.
* `qint_num_ne_zero` / `qint_ne_zero`: over any commutative ring, if `q` is a
  unit and `q^(2m) ≠ 1` then the numerator `q^m − q⁻¹^m` of the quantum integer
  `[m]_q` is nonzero, and so is `[m]_q` itself. The quantum
  trace of a two-row minimal idempotent is a product of such quantum integers,
  hence nonzero under these hypotheses.
-/

namespace QOU.Mass.TwoRowCatalan

open Finset

/-- `f n k = C(n,k) − C(n,k−1)` (with `C(n,−1) = 0`): the number of standard
Young tableaux of the two-row shape `(n − k, k)`, by the hook formula. -/
def f (n k : ℕ) : ℤ :=
  (n.choose k : ℤ) - (if k = 0 then 0 else (n.choose (k - 1) : ℤ))


/-- `f` is the corpus ballot number `QOU.Mathlib.ballot`. -/
lemma f_eq_ballot (n k : ℕ) : f n k = QOU.Mathlib.ballot n k := by
  cases k with
  | zero => simp [f]
  | succ j => simp [f, QOU.Mathlib.ballot_succ]

/-- **Two-row Catalan identity.** `Σ_{0 ≤ k ≤ n/2} (C(n,k) − C(n,k−1))² = C_n`.
A restatement of `QOU.Mathlib.ballot_sq_sum_catalan` (proved there first); the count
`f n k = #SYT(n−k, k)` is `QOU.SchurWeyl.TwoRowSYTBallot.numSYT_twoRow_eq_ballot`. -/
theorem twoRow_sum_sq_eq_catalan (n : ℕ) :
    ∑ k ∈ Finset.range (n / 2 + 1), (f n k) ^ 2 = (catalan n : ℤ) := by
  simp only [f_eq_ballot]
  exact QOU.Mathlib.ballot_sq_sum_catalan n

/-- The numerator `q^m − q⁻¹^m` of `[m]_q` is nonzero when `q` is a unit and `q^(2m) ≠ 1`, over any
commutative ring. -/
theorem qint_num_ne_zero {R : Type*} [CommRing R] (q : Rˣ) {m : ℕ} (h2m : (q : R) ^ (2 * m) ≠ 1) :
    (q : R) ^ m - (↑q⁻¹ : R) ^ m ≠ 0 := by
  intro h
  apply h2m
  have e : (q : R) ^ m * (↑q⁻¹ : R) ^ m = 1 := by rw [← mul_pow, q.mul_inv, one_pow]
  linear_combination (q : R) ^ m * h + e

/-- The quantum integer `[m]_q`, any `x` with `(q − q⁻¹)·x = q^m − q⁻¹^m`, is nonzero when `q` is a
unit and `q^(2m) ≠ 1`. -/
theorem qint_ne_zero {R : Type*} [CommRing R] (q : Rˣ) {m : ℕ} (h2m : (q : R) ^ (2 * m) ≠ 1) {x : R}
    (hx : ((q : R) - ↑q⁻¹) * x = (q : R) ^ m - (↑q⁻¹ : R) ^ m) : x ≠ 0 := by
  rintro rfl
  exact qint_num_ne_zero q h2m (by rw [← hx, mul_zero])

end QOU.Mass.TwoRowCatalan
