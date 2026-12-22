import QOU.Transcendental.Bridges.Periods.BaezDuarte
import QOU.Core.BaezDuarteTower
import Mathlib.NumberTheory.LSeries.HurwitzZetaValues
import Mathlib.NumberTheory.LSeries.Nonvanishing
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# `BaezDuarte`, step 2 of 3: `baezDuarteC_eq`

Split from `QOU.Transcendental.Bridges.Periods.BaezDuarte` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 baezDuarteC_eq
-/


namespace QOU.Transcendental.Bridges.Periods.BaezDuarte

open QOU.Core.BaezDuarteTower Polynomial Real


/-- **The archimedean step.** `c_k = bdPoly k (1/π²)`. -/
theorem baezDuarteC_eq (k : ℕ) :
    baezDuarteC k = ((aeval ((π ^ 2)⁻¹ : ℝ) (bdPoly k) : ℝ) : ℂ) := by
  have h := bdTower_eq_sum ((π ^ 2)⁻¹ : ℝ) k
  simp only [bdTower] at h
  rw [h, baezDuarteC]
  push_cast
  refine Finset.sum_congr rfl fun j _ => ?_
  have e : (2 * (j : ℂ) + 2) = 2 * ((j + 1 : ℕ) : ℂ) := by push_cast; ring
  rw [e, div_eq_mul_one_div, inv_riemannZeta_two_mul (m := j + 1) (Nat.add_one_ne_zero j)]
  simp only [eq_ratCast]
  push_cast
  ring

/-- **Báez-Duarte (2005)**, cited, a named hypothesis: RH iff
`c_k = O(k^{−3/4+ε})` for every `ε > 0`. -/
def BaezDuarteCriterion : Prop :=
  RiemannHypothesis ↔ ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, ∀ k : ℕ, 1 ≤ k →
    ‖baezDuarteC k‖ ≤ C * (k : ℝ) ^ (-(3 / 4 : ℝ) + ε)


end QOU.Transcendental.Bridges.Periods.BaezDuarte
