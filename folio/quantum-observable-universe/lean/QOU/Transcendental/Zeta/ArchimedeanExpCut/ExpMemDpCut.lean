import QOU.Transcendental.Zeta.ArchimedeanExpCut
import QOU.Core.BracketCut
import Mathlib.Analysis.SpecialFunctions.Exponential

/-!
# `ArchimedeanExpCut`, step 2 of 2: `exp_mem_dpCut`

Split from `QOU.Transcendental.Zeta.ArchimedeanExpCut` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `ArchimedeanExpCut.lean`, which holds step 1.

Archimedean step: T2 exp_mem_dpCut
-/

namespace QOU.Transcendental.Zeta.ArchimedeanExpCut
open QOU.Core.LawvereCut QOU.Core.BracketCut
open Filter Topology
open scoped Nat

/-- **`e^x` as a located cut.** For real `x` and `2|x| ≤ n₀ + 2`, `Real.exp x` lies in the
divided-power cut of `Σ x^j / j!` (coefficients `1`, bound `1`), which is located. -/
theorem exp_mem_dpCut (x : ℝ) (n₀ : ℕ) (hx : 2 * |x| ≤ n₀ + 2) :
    (dpCut (fun _ => (1 : ℝ)) 1 x (fun _ => by simp) n₀ hx).Contains (Real.exp x) ∧
      (dpCut (fun _ => (1 : ℝ)) 1 x (fun _ => by simp) n₀ hx).Located := by
  refine ⟨dpCut_contains_of_hasSum _ _ _ _ _ _ ?_, located_dpCut _ _ _ _ _ _⟩
  have h := NormedSpace.expSeries_div_hasSum_exp ℝ x
  rw [← Real.exp_eq_exp_ℝ] at h
  simpa using h

end QOU.Transcendental.Zeta.ArchimedeanExpCut
