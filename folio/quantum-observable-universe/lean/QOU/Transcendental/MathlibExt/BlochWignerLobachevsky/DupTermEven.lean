import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky.SinSuccMulPiSub

/-!
# `BlochWignerLobachevsky`, step 7 of 16: `dupTerm_even`

Split from `QOU.Transcendental.MathlibExt.BlochWignerLobachevsky` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochWignerLobachevsky.lean`.

Archimedean step: T1 dupTerm_even
-/

namespace BlochWignerLobachevsky
open _root_.ClausenFunctionMathlibFiller
open Complex

/-- The termwise bracket of `2·Cl₂(θ) − 2·Cl₂(π−θ)`. -/
noncomputable def dupTerm (θ : ℝ) (k : ℕ) : ℝ :=
  2 * (1 + (-1) ^ (k + 1)) * Real.sin (((k : ℝ) + 1) * θ) / (((k : ℝ) + 1) ^ 2)

/-- Odd `n = k+1` (i.e. even `k`) kills the term. -/
lemma dupTerm_even (θ : ℝ) (m : ℕ) : dupTerm θ (2 * m) = 0 := by
  unfold dupTerm
  have h : (-1 : ℝ) ^ (2 * m + 1) = -1 := by
    rw [pow_succ, pow_mul]; norm_num
  rw [h]; ring

end BlochWignerLobachevsky
