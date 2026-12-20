import QOU.Transcendental.Nuclear.LogTraceAdditiveEnergy.CrossTermEqLogRatio
import QOU.Transcendental.Nuclear.LogTraceAdditiveEnergy

/-!
# `LogTraceAdditiveEnergy`, step 5 of 10: `logEnergy_tr_mul_adjoin_gen`

Split from `QOU.Transcendental.Nuclear.LogTraceAdditiveEnergy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 logEnergy_tr_mul_adjoin_gen
-/

namespace QOU.QBeta.LogTraceAdditiveEnergy

open QOU.MathlibExt.DisjointBlockTrace

variable {A : Type*} [Ring A] [Algebra ℝ A] (T : QOU.MathlibExt.OcneanuTrace.MarkovTrace ℝ A)

/-- **One-strand joins: the log-energy is additive, unconditionally.** For `a` at level `n` and
`b` any polynomial in the single generator `g n`, with non-zero traces. -/
theorem logEnergy_tr_mul_adjoin_gen (κ : ℝ) (n : ℕ) (h : ℝ)
    (hq : T.g n * T.g n = h • T.g n + 1) (a : A) (ha : a ∈ T.H n)
    (b : A) (hb : b ∈ Algebra.adjoin ℝ ({T.g n} : Set A))
    (ha0 : T.tr a ≠ 0) (hb0 : T.tr b ≠ 0) :
    logEnergy κ (T.tr (a * b)) = logEnergy κ (T.tr a) + logEnergy κ (T.tr b) := by
  rw [tr_mul_adjoin_gen T n h hq a ha b hb]
  exact logEnergy_mul κ _ _ ha0 hb0

end QOU.QBeta.LogTraceAdditiveEnergy
