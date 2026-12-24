import QOU.Transcendental.Nuclear.LogTraceAdditiveEnergy.LogEnergyListProd
import QOU.Transcendental.Nuclear.LogTraceAdditiveEnergy

/-!
# `LogTraceAdditiveEnergy`, step 4 of 10: `crossTerm_eq_log_ratio`

Split from `QOU.Transcendental.Nuclear.LogTraceAdditiveEnergy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 crossTerm_eq_log_ratio
-/

namespace QOU.QBeta.LogTraceAdditiveEnergy

open QOU.MathlibExt.DisjointBlockTrace

/-- **The cross term is a log ratio.** On any word, the log-energy defect against two pieces is
`κ · log |tr W / (tr a · tr b)|`. It vanishes exactly when `|tr W| = |tr a · tr b|`. -/
theorem crossTerm_eq_log_ratio (κ tW a b : ℝ) (hW : tW ≠ 0) (ha : a ≠ 0) (hb : b ≠ 0) :
    logEnergy κ tW - (logEnergy κ a + logEnergy κ b) = κ * Real.log |tW / (a * b)| := by
  rw [← logEnergy_mul κ a b ha hb]
  unfold logEnergy
  rw [abs_div, Real.log_div (abs_ne_zero.mpr hW) (abs_ne_zero.mpr (mul_ne_zero ha hb))]
  ring

end QOU.QBeta.LogTraceAdditiveEnergy
