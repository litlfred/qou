import QOU.PreTranscription.T2VacuumAetherHypothesisStrata
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# Rank recurrence from the fusion rule (pre-transcription, ring-only)

Fusion `V_1 ⊗ V_a = V_{a+1} ⊕ V_{a-1}` with `V_1` of rank `n` gives
`r_{k+1} = n * r_k - r_{k-1}`, `r_0 = 1`, `r_1 = n`.  Here `r_k` is
`u_{k+1}(n)`, the canonical second-kind Chebyshev sequence `chebU`, over `ℤ`; no module, no
division.
-/

namespace QOU.PreTranscription.RankRecurrence

/-- `rank n k = u_{k+1}(n)`: `r_0 = 1`, `r_1 = n`, `r_{k+2} = n * r_{k+1} - r_k`. -/
def rank (n : ℤ) (k : ℕ) : ℤ := T2VacuumAetherHypothesisStrata.chebU n (k + 1)

theorem rank_zero (n : ℤ) : rank n 0 = 1 := rfl
theorem rank_one (n : ℤ) : rank n 1 = n := by
  simp [rank, T2VacuumAetherHypothesisStrata.chebU]
theorem rank_succ_succ (n : ℤ) (k : ℕ) :
    rank n (k + 2) = n * rank n (k + 1) - rank n k := rfl

/-- For `n = 2` the ranks are `k + 1`. -/
theorem rank_two (k : ℕ) : rank 2 k = (k : ℤ) + 1 := by
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    match k, ih with
    | 0, _ => simp [rank_zero]
    | 1, _ => simp [rank_one]
    | (k + 2), ih =>
      rw [rank_succ_succ, ih (k + 1) (by omega), ih k (by omega)]
      push_cast; ring

/-- For `n ≥ 3`: `r_k ≥ 1` and `r_{k+1} ≥ 2 r_k`. -/
theorem rank_step (n : ℤ) (hn : 3 ≤ n) (k : ℕ) :
    1 ≤ rank n k ∧ 2 * rank n k ≤ rank n (k + 1) := by
  induction k with
  | zero => rw [rank_zero, rank_one]; omega
  | succ k ih =>
    obtain ⟨h1, h2⟩ := ih
    refine ⟨by linarith, ?_⟩
    rw [rank_succ_succ]
    nlinarith

/-- For `n ≥ 3` the ranks grow at least like `2^k`. -/
theorem two_pow_le_rank (n : ℤ) (hn : 3 ≤ n) (k : ℕ) : (2 : ℤ) ^ k ≤ rank n k := by
  induction k with
  | zero => simp [rank_zero]
  | succ k ih =>
    have := (rank_step n hn k).2
    rw [pow_succ]; linarith

end QOU.PreTranscription.RankRecurrence
