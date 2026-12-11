/-
  The single-site rule for the photon vertex `V = σ₁σ₂⁻¹`.

  Part 1 (generic `CommRing`): the traces `tr (Vᵏ)` are the Chebyshev-type
  sequence `chebTrace t k` with `t = tr V = −(1 + x)`, `x = (q − qi)²`, and
  explicit closed forms in `x` for `k = 1, …, 6`.

  Part 2 (ordered field, after the algebraic→archimedean wall): for
  `0 ≤ x < 1/6`, among `k = 1, …, 6` the trace `tr (Vᵏ)` is nonnegative
  exactly for `k = 3` and `k = 6`.

  The bound `1/6` is a clean rational below the sharp threshold
  `x* = 2 cos(3π/10) − 1 ≈ 0.1756`, where `tr (V⁵)` changes sign
  (`t = 2 cos θ` with `θ = 7π/10`).  No measured number enters any statement.

  Ref: [leitner2026] chapter "Braids and knots", photon vertex `σ₀σ₁⁻¹`.
-/
import QOU.Confinement.PhotonVertexCubic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.IntervalCases

namespace QOU.Confinement

/-! ### Part 1: the Chebyshev trace sequence (generic commutative ring) -/

section Generic

variable {R : Type*} [CommRing R]

/-- The trace sequence of a determinant-one 2×2 matrix with trace `t`:
`2, t, t·(…) − (…), …`. -/
def chebTrace (t : R) : ℕ → R
  | 0 => 2
  | 1 => t
  | (k + 2) => t * chebTrace t (k + 1) - chebTrace t k

@[simp] theorem chebTrace_zero (t : R) : chebTrace t 0 = 2 := rfl

@[simp] theorem chebTrace_one (t : R) : chebTrace t 1 = t := rfl

theorem chebTrace_add_two (t : R) (k : ℕ) :
    chebTrace t (k + 2) = t * chebTrace t (k + 1) - chebTrace t k := rfl

/-- `tr (Vᵏ) = chebTrace (−(1 + (q − qi)²)) k` for every `k`. -/
theorem photonVertex_trace_pow_eq_chebTrace (q qi : R) (hq : q * qi = 1) (k : ℕ) :
    (photonVertex q qi ^ k).trace = chebTrace (-(1 + (q - qi) ^ 2)) k := by
  have key : ∀ n : ℕ,
      (photonVertex q qi ^ n).trace = chebTrace (-(1 + (q - qi) ^ 2)) n ∧
      (photonVertex q qi ^ (n + 1)).trace =
        chebTrace (-(1 + (q - qi) ^ 2)) (n + 1) := by
    intro n
    induction n with
    | zero =>
      refine ⟨photonVertex_trace_pow_zero q qi, ?_⟩
      rw [zero_add, pow_one, photonVertex_trace q qi hq, chebTrace_one]
    | succ n ih =>
      refine ⟨ih.2, ?_⟩
      rw [show n + 1 + 1 = n + 2 from rfl, photonVertex_trace_pow_add_two q qi hq n,
        ih.1, ih.2, chebTrace_add_two]
  exact (key k).1

/-! Closed forms in `x` for `k = 1, …, 6` (with `t = −(1 + x)`). -/

theorem chebTrace_neg_one_add_one (x : R) :
    chebTrace (-(1 + x)) 1 = -1 - x := by
  rw [chebTrace_one]; ring

theorem chebTrace_neg_one_add_two (x : R) :
    chebTrace (-(1 + x)) 2 = x ^ 2 + 2 * x - 1 := by
  rw [chebTrace_add_two, zero_add, chebTrace_one, chebTrace_zero]; ring

theorem chebTrace_neg_one_add_three (x : R) :
    chebTrace (-(1 + x)) 3 = 2 - 3 * x ^ 2 - x ^ 3 := by
  rw [chebTrace_add_two, chebTrace_neg_one_add_two, chebTrace_neg_one_add_one]; ring

theorem chebTrace_neg_one_add_four (x : R) :
    chebTrace (-(1 + x)) 4 = x ^ 4 + 4 * x ^ 3 + 2 * x ^ 2 - 4 * x - 1 := by
  rw [chebTrace_add_two, chebTrace_neg_one_add_three, chebTrace_neg_one_add_two]; ring

theorem chebTrace_neg_one_add_five (x : R) :
    chebTrace (-(1 + x)) 5 =
      -x ^ 5 - 5 * x ^ 4 - 5 * x ^ 3 + 5 * x ^ 2 + 5 * x - 1 := by
  rw [chebTrace_add_two, chebTrace_neg_one_add_four, chebTrace_neg_one_add_three]; ring

theorem chebTrace_neg_one_add_six (x : R) :
    chebTrace (-(1 + x)) 6 =
      x ^ 6 + 6 * x ^ 5 + 9 * x ^ 4 - 4 * x ^ 3 - 12 * x ^ 2 + 2 := by
  rw [chebTrace_add_two, chebTrace_neg_one_add_five, chebTrace_neg_one_add_four]; ring

end Generic

/-! ### Part 2: the sign pattern (ordered commutative ring) -/

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Single-site rule in `x`: for `0 ≤ x < 1/6` (stated as `6x < 1`) and `1 ≤ k ≤ 6`,
`chebTrace (−(1 + x)) k ≥ 0` iff `k = 3` or `k = 6`. -/
theorem chebTrace_nonneg_iff_of_small (x : R) (hx0 : 0 ≤ x) (hx1 : 6 * x < 1)
    (k : ℕ) (hk1 : 1 ≤ k) (hk6 : k ≤ 6) :
    0 ≤ chebTrace (-(1 + x)) k ↔ k = 3 ∨ k = 6 := by
  have h2 : 0 ≤ x ^ 2 := pow_nonneg hx0 2
  have h3 : 0 ≤ x ^ 3 := pow_nonneg hx0 3
  have h4 : 0 ≤ x ^ 4 := pow_nonneg hx0 4
  have h5 : 0 ≤ x ^ 5 := pow_nonneg hx0 5
  have h6 : 0 ≤ x ^ 6 := pow_nonneg hx0 6
  have hsq : 6 * x ^ 2 ≤ x := by nlinarith
  have hcube : 6 * x ^ 3 ≤ x ^ 2 := by nlinarith
  interval_cases k
  · rw [chebTrace_neg_one_add_one]
    simp only [show ¬ ((1 : ℕ) = 3 ∨ (1 : ℕ) = 6) by decide, iff_false, not_le]
    linarith
  · rw [chebTrace_neg_one_add_two]
    simp only [show ¬ ((2 : ℕ) = 3 ∨ (2 : ℕ) = 6) by decide, iff_false, not_le]
    nlinarith
  · rw [chebTrace_neg_one_add_three]
    exact iff_of_true (by nlinarith) (by decide)
  · rw [chebTrace_neg_one_add_four]
    simp only [show ¬ ((4 : ℕ) = 3 ∨ (4 : ℕ) = 6) by decide, iff_false, not_le]
    have : 6 * x ^ 4 ≤ x ^ 3 := by nlinarith
    nlinarith
  · rw [chebTrace_neg_one_add_five]
    simp only [show ¬ ((5 : ℕ) = 3 ∨ (5 : ℕ) = 6) by decide, iff_false, not_le]
    nlinarith
  · rw [chebTrace_neg_one_add_six]
    exact iff_of_true (by nlinarith) (by decide)

/-- `Finset.Icc 1 6` form of `chebTrace_nonneg_iff_of_small`. -/
theorem chebTrace_nonneg_iff_of_small_Icc (x : R) (hx0 : 0 ≤ x) (hx1 : 6 * x < 1)
    (k : ℕ) (hk : k ∈ Finset.Icc 1 6) :
    0 ≤ chebTrace (-(1 + x)) k ↔ k = 3 ∨ k = 6 := by
  rw [Finset.mem_Icc] at hk
  exact chebTrace_nonneg_iff_of_small x hx0 hx1 k hk.1 hk.2

/-- Single-site rule for the photon vertex: for `q * qi = 1` and
`(q − qi)² < 1/6`, among `1 ≤ k ≤ 6` the trace `tr (Vᵏ)` is nonnegative
exactly for `k = 3` and `k = 6`. -/
theorem photonVertex_trace_pow_nonneg_iff (q qi : R) (hq : q * qi = 1)
    (hx : 6 * (q - qi) ^ 2 < 1) (k : ℕ) (hk1 : 1 ≤ k) (hk6 : k ≤ 6) :
    0 ≤ (photonVertex q qi ^ k).trace ↔ k = 3 ∨ k = 6 := by
  rw [photonVertex_trace_pow_eq_chebTrace q qi hq]
  exact chebTrace_nonneg_iff_of_small _ (sq_nonneg _) hx k hk1 hk6

end Ordered

end QOU.Confinement
