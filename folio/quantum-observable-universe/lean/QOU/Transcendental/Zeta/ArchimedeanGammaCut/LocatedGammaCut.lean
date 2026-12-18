import QOU.Transcendental.Zeta.ArchimedeanGammaCut.LogGammaMemGammaCut
import QOU.Transcendental.Zeta.ArchimedeanGammaCut
import QOU.Core.BracketCut
import Mathlib.Analysis.SpecialFunctions.Gamma.BohrMollerup

/-!
# `ArchimedeanGammaCut`, step 3 of 3: `located_gammaCut`

Split from `QOU.Transcendental.Zeta.ArchimedeanGammaCut` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `ArchimedeanGammaCut.lean`, which holds step 1.

Archimedean step: T1 located_gammaCut
-/

namespace QOU.Transcendental.Zeta.ArchimedeanGammaCut
open QOU.Core.LawvereCut QOU.Core.BracketCut
open Real

/-- **The cut is located**, with modulus: the bracket at level `n + 1` has width at most
`x / (n + 1)`. -/
theorem located_gammaCut {x : ℝ} (hx : 0 < x) (hx1 : x ≤ 1) : (gammaCut hx hx1).Located := by
  refine located_bracketCut _ _ _ ?_
  intro ε hε
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  refine ⟨n, ?_⟩
  have hn1 : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  have hlog : log (((n + 1 : ℕ) : ℝ) + 1) - log ((n + 1 : ℕ) : ℝ) ≤ 1 / ((n : ℝ) + 1) := by
    push_cast
    rw [← log_div (by positivity) hn1.ne']
    refine (log_le_sub_one_of_pos (by positivity)).trans (le_of_eq ?_)
    field_simp
    ring
  have hlog0 : 0 ≤ log (((n + 1 : ℕ) : ℝ) + 1) - log ((n + 1 : ℕ) : ℝ) := by
    push_cast
    rw [sub_nonneg]
    exact log_le_log hn1 (by linarith)
  show gammaHi x n - gammaLo x n ≤ ε
  unfold gammaHi gammaLo
  have : x * (log (((n + 1 : ℕ) : ℝ) + 1) - log ((n + 1 : ℕ) : ℝ)) ≤ 1 / ((n : ℝ) + 1) :=
    calc _ ≤ 1 * (log (((n + 1 : ℕ) : ℝ) + 1) - log ((n + 1 : ℕ) : ℝ)) :=
          mul_le_mul_of_nonneg_right hx1 hlog0
      _ ≤ 1 / ((n : ℝ) + 1) := by rw [one_mul]; exact hlog
  linarith

end QOU.Transcendental.Zeta.ArchimedeanGammaCut
