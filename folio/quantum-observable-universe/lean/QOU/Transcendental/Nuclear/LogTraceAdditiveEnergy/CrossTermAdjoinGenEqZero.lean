import QOU.Transcendental.Nuclear.LogTraceAdditiveEnergy.LogEnergyTrMulAdjoinGen
import QOU.Transcendental.Nuclear.LogTraceAdditiveEnergy

/-!
# `LogTraceAdditiveEnergy`, step 6 of 10: `crossTerm_adjoin_gen_eq_zero`

Split from `QOU.Transcendental.Nuclear.LogTraceAdditiveEnergy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 crossTerm_adjoin_gen_eq_zero
-/

namespace QOU.QBeta.LogTraceAdditiveEnergy

open QOU.MathlibExt.DisjointBlockTrace

variable {A : Type*} [Ring A] [Algebra ℝ A] (T : QOU.MathlibExt.OcneanuTrace.MarkovTrace ℝ A)

/-- The cross term of a one-strand join is zero. -/
theorem crossTerm_adjoin_gen_eq_zero (κ : ℝ) (n : ℕ) (h : ℝ)
    (hq : T.g n * T.g n = h • T.g n + 1) (a : A) (ha : a ∈ T.H n)
    (b : A) (hb : b ∈ Algebra.adjoin ℝ ({T.g n} : Set A))
    (ha0 : T.tr a ≠ 0) (hb0 : T.tr b ≠ 0) :
    logEnergy κ (T.tr (a * b)) - (logEnergy κ (T.tr a) + logEnergy κ (T.tr b)) = 0 := by
  rw [logEnergy_tr_mul_adjoin_gen T κ n h hq a ha b hb ha0 hb0]
  ring

end QOU.QBeta.LogTraceAdditiveEnergy
