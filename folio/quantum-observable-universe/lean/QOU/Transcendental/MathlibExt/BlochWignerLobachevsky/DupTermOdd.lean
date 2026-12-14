import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky.DupTermEven

/-!
# `BlochWignerLobachevsky`, step 8 of 16: `dupTerm_odd`

Split from `QOU.Transcendental.MathlibExt.BlochWignerLobachevsky` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochWignerLobachevsky.lean`.

Archimedean step: T1 dupTerm_odd
-/

namespace BlochWignerLobachevsky
open _root_.ClausenFunctionMathlibFiller
open Complex

/-- Even `n = k+1` doubles it, and the reindexing `n = 2(m+1)` turns the term
into the `Cl₂(2θ)` term at index `m`. -/
lemma dupTerm_odd (θ : ℝ) (m : ℕ) :
    dupTerm θ (2 * m + 1)
      = Real.sin (((m : ℝ) + 1) * (2 * θ)) / (((m : ℝ) + 1) ^ 2) := by
  unfold dupTerm
  have h1 : (-1 : ℝ) ^ (2 * m + 1 + 1) = 1 := by
    rw [show 2 * m + 1 + 1 = 2 * (m + 1) by ring, pow_mul]; norm_num
  have h2 : ((2 * m + 1 : ℕ) : ℝ) + 1 = 2 * ((m : ℝ) + 1) := by push_cast; ring
  rw [h1, h2, show (2 : ℝ) * ((m : ℝ) + 1) * θ = ((m : ℝ) + 1) * (2 * θ) by ring]
  have hne : ((m : ℝ) + 1) ≠ 0 := by positivity
  field_simp
  ring

end BlochWignerLobachevsky
