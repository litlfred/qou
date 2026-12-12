import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Data.Int.Cast.Basic
import Mathlib.Tactic.NormNum

/-!
# Fibre rank recurrence (register row N46)

Monoidality of the transcription functor `τ` and the fusion rule `V₁ ⊗ V_k = V_{k+1} ⊕ V_{k-1}`
give `r_{k+1} = n r_k - r_{k-1}` with `r₀ = 1`, `r₁ = n`, for `r_k = rank τ(V_k)`.
Here the recurrence is the definition `fibreRank`; that it is the rank sequence is the
fusion-rule premise, not proved here. Rank two gives `k + 1`; rank at least three gives
at-least-doubling, hence exponential growth. Scope: arithmetic of the recurrence only.
-/

namespace QOU.PreTranscription

/-- The rank recurrence for `n = rank τ(V₁)`. -/
def fibreRank (n : ℕ) : ℕ → ℤ
  | 0 => 1
  | 1 => n
  | (k + 2) => n * fibreRank n (k + 1) - fibreRank n k

theorem fibreRank_two (k : ℕ) : fibreRank 2 k = k + 1 := by
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    match k with
    | 0 => simp [fibreRank]
    | 1 => simp [fibreRank]
    | (k + 2) =>
      have h1 := ih (k + 1) (by omega)
      have h0 := ih k (by omega)
      simp only [fibreRank] at *
      push_cast at *
      rw [h1, h0]; ring

theorem fibreRank_ge_three (n : ℕ) (hn : 3 ≤ n) (k : ℕ) :
    fibreRank n (k + 1) ≥ 2 * fibreRank n k ∧ fibreRank n k ≥ 1 := by
  induction k with
  | zero => simp [fibreRank]; omega
  | succ k ih =>
    obtain ⟨h1, h2⟩ := ih
    have hk : fibreRank n (k + 2) = n * fibreRank n (k + 1) - fibreRank n k := rfl
    constructor
    · rw [hk]
      have : (3 : ℤ) ≤ n := by exact_mod_cast hn
      nlinarith
    · have : (3 : ℤ) ≤ n := by exact_mod_cast hn
      nlinarith

end QOU.PreTranscription
