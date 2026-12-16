import QOU.Core.NewtonDifference

/-!
# The Hasse difference family over a commutative ring

Strangler paydown (Hasse family, owner card 2026-12-12 "B: Core delta family").

The Hasse term `Δ_n(s)` is the `n`-th forward difference of the sequence `k ↦ (k+1)^{−s}`.
Nothing about its two elementary identities is analytic; they use only three facts about that
sequence: it starts at `1`, and replacing `s` by `s − 1` multiplies the `k`-th entry by `k + 1`.
`PowerSequence R` packages exactly those facts, so the identities are stated once, over any
commutative ring. The complex realisation (`(k+1)^{−s}` via `cpow`) and its two realisation
lemmas live in `QOU.Transcendental.Zeta.HasseConvergence`.

* `delta_zero`: `Δ_0(s) = 1`.
* `delta_succ_sub_one`: `Δ_{m+1}(s − 1) = (m+2) Δ_{m+1}(s) − (m+1) Δ_m(s)`.
-/

set_option autoImplicit false

namespace QOU.Core.NewtonDifferencePower

open QOU.Core.NewtonDifference

/-- A family `s ↦ (k ↦ (k+1)^{−s})` of sequences over `R`, with the two properties the
elementary identities use. -/
class PowerSequence (R : Type*) [CommRing R] where
  /-- the sequence `k ↦ (k+1)^{−s}` -/
  seq : R → ℕ → R
  seq_zero : ∀ s, seq s 0 = 1
  seq_at_zero : ∀ k, seq 0 k = 1
  seq_shift : ∀ s k, seq (s - 1) k = ((k : R) + 1) * seq s k

variable {R : Type*} [CommRing R] [PowerSequence R]

/-- The `n`-th forward difference of the power sequence at `s`. -/
def delta (n : ℕ) (s : R) : R := fwdDiff n (PowerSequence.seq s)

theorem delta_zero (s : R) : delta 0 s = 1 := by
  rw [delta, fwdDiff_zero, PowerSequence.seq_zero]

/-- **The shift recurrence**: `Δ_{m+1}(s − 1) = (m+2) Δ_{m+1}(s) − (m+1) Δ_m(s)`. -/
theorem delta_succ_sub_one (m : ℕ) (s : R) :
    delta (m + 1) (s - 1) = ((m : R) + 2) * delta (m + 1) s - ((m : R) + 1) * delta m s := by
  unfold delta
  rw [show PowerSequence.seq (s - 1)
    = fun k : ℕ => ((k : R) + 1) * PowerSequence.seq s k from
    funext fun k => PowerSequence.seq_shift s k]
  exact fwdDiff_shift_mul m _

/-- At a nonpositive integer `-m`, the sequence is `(k + 1) ^ m`. -/
theorem seq_neg_nat (m k : ℕ) : PowerSequence.seq (-(m : R)) k = ((k : R) + 1) ^ m := by
  induction m with
  | zero =>
    simpa using PowerSequence.seq_at_zero (R := R) k
  | succ m ih =>
    rw [Nat.cast_succ, neg_add, ← sub_eq_add_neg, PowerSequence.seq_shift, ih, pow_succ']

/-- At `s = 1`, `(k + 1) · seq 1 k = 1`. -/
theorem mul_seq_one (k : ℕ) : ((k : R) + 1) * PowerSequence.seq (1 : R) k = 1 := by
  have h := PowerSequence.seq_shift (R := R) 1 k
  rw [sub_self, PowerSequence.seq_at_zero] at h
  exact h.symm

end QOU.Core.NewtonDifferencePower
