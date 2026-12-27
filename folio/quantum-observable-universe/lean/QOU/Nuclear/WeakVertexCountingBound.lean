import Mathlib.Data.Nat.Choose.Basic

/-!
# The `q = 1` counting factor of an `N`-strand weight block never exceeds `3/8` for `N ≥ 3`

Bean `qou-sbgk`. Context: `QOU/Nuclear/QBetaErrorBudget.lean` (`rClosed_one`) shows that the
scored `Q_β` cell at `q = 1` is `2 · 3 · (1/8)`. The `3` is the trace of the identity on the
3-dimensional weight space of `V^{⊗3}`, and the `1/8 = 1/2³` is the global `[2]³` normalisation.
So the counting factor is `dim(weight space) / 2^N = C(3,1)/2³ = 3/8`.

If the nucleon's three strands sit in `N` strands and the vertex is read on one `T³`-weight
space of `(C²)^{⊗N}` (dimension `C(N,j)` for `j` down-type strands), the same `q = 1` counting
factor is `C(N,j)/2^N`. This file proves that it never exceeds `3/8` once `N ≥ 3`. So the
`q = 1` value `2 · C(N,j)/2^N` of this counting stays at most `3/4`.

## What is proved

* `choose_mul_eight_le`: `8 · C(N,j) ≤ 3 · 2^N` for every `N ≥ 3` and every `j`. The proof is
  induction on `N` through Pascal's rule; equality holds at `(N,j) = (3,1), (3,2), (4,2)`.
* `two_choose_mul_four_le`: the same bound written as `4 · (2 · C(N,j)) ≤ 3 · 2^N`, i.e.
  `2 · C(N,j)/2^N ≤ 3/4`.

## Scope

This is a statement about counting only (the `q → 1` limit of the trace on one weight block).
It does not compute the weak-vertex words of the bean. `e⁻V³` and the `W*` loop, as read by the
ruling of 2026-12-26, are computed in `WeakVertexElectronTraces`, where both are `3/4` at `q = 1` and
exceed `3/4` just above it. It adds no premise and uses no
measured value.
-/

namespace QOU.Nuclear.WeakVertexCountingBound

/-- `8 · C(N,j) ≤ 3 · 2^N` for `N ≥ 3`: the counting factor `C(N,j)/2^N` is at most `3/8`. -/
theorem choose_mul_eight_le : ∀ (N : ℕ), 3 ≤ N → ∀ j : ℕ, 8 * N.choose j ≤ 3 * 2 ^ N
  | 0, h, _ => absurd h (by decide)
  | 1, h, _ => absurd h (by decide)
  | 2, h, _ => absurd h (by decide)
  | 3, _, j => by
      match j with
      | 0 => decide
      | 1 => decide
      | 2 => decide
      | 3 => decide
      | j + 4 => simp [Nat.choose_eq_zero_of_lt (by omega : 3 < j + 4)]
  | N + 4, _, j => by
      have ih := choose_mul_eight_le (N + 3) (by omega)
      match j with
      | 0 =>
          have h0 := ih 0
          rw [Nat.choose_zero_right] at h0 ⊢
          rw [Nat.pow_succ]
          omega
      | j + 1 =>
          rw [Nat.choose_succ_succ', Nat.pow_succ]
          have h1 := ih j
          have h2 := ih (j + 1)
          omega

/-- The same bound as `2 · C(N,j)/2^N ≤ 3/4`. -/
theorem two_choose_mul_four_le (N : ℕ) (hN : 3 ≤ N) (j : ℕ) :
    4 * (2 * N.choose j) ≤ 3 * 2 ^ N := by
  have := choose_mul_eight_le N hN j
  omega

/-- The bound is attained: `C(3,1) = 3` gives exactly `3/8`. -/
theorem choose_three_one_attains : 8 * (3 : ℕ).choose 1 = 3 * 2 ^ 3 := by decide

end QOU.Nuclear.WeakVertexCountingBound
