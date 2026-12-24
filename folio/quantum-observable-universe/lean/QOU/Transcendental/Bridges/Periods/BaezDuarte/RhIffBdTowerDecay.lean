import QOU.Transcendental.Bridges.Periods.BaezDuarte.BaezDuarteCEq
import QOU.Core.BaezDuarteTower
import Mathlib.NumberTheory.LSeries.HurwitzZetaValues
import Mathlib.NumberTheory.LSeries.Nonvanishing
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# `BaezDuarte`, step 3 of 3: `rh_iff_bdTower_decay`

Split from `QOU.Transcendental.Bridges.Periods.BaezDuarte` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 rh_iff_bdTower_decay
-/


namespace QOU.Transcendental.Bridges.Periods.BaezDuarte

open QOU.Core.BaezDuarteTower Polynomial Real


/-- **RH as decay of a rational polynomial tower at `1/π²`** (given the cited
criterion). -/
theorem rh_iff_bdTower_decay (h : BaezDuarteCriterion) :
    RiemannHypothesis ↔ ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, ∀ k : ℕ, 1 ≤ k →
      |aeval ((π ^ 2)⁻¹ : ℝ) (bdPoly k)| ≤ C * (k : ℝ) ^ (-(3 / 4 : ℝ) + ε) := by
  unfold BaezDuarteCriterion at h
  rw [h]
  simp only [baezDuarteC_eq, Complex.norm_real, Real.norm_eq_abs]


end QOU.Transcendental.Bridges.Periods.BaezDuarte
