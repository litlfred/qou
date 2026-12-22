import QOU.Transcendental.Nuclear.LogTraceAdditiveEnergy.LogEnergyDisjointOfTowerSpan
import QOU.Transcendental.Nuclear.LogTraceAdditiveEnergy

/-!
# `LogTraceAdditiveEnergy`, step 8 of 10: `logEnergy_qsq_ratio`

Split from `QOU.Transcendental.Nuclear.LogTraceAdditiveEnergy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 logEnergy_qsq_ratio
-/

namespace QOU.QBeta.LogTraceAdditiveEnergy

open QOU.MathlibExt.DisjointBlockTrace

/-- **P3's index character.** If `χ(p) = q² χ(n)` with `q > 0`, `χ(n) ≠ 0`, the log-energy
difference is `κ · 2 log q`. -/
theorem logEnergy_qsq_ratio (κ q c : ℝ) (hq : 0 < q) (hc : c ≠ 0) :
    logEnergy κ (q ^ 2 * c) - logEnergy κ c = κ * (2 * Real.log q) := by
  have hq2 : q ^ 2 ≠ 0 := pow_ne_zero 2 hq.ne'
  rw [logEnergy_mul κ _ _ hq2 hc]
  unfold logEnergy
  rw [abs_of_pos (pow_pos hq 2), Real.log_pow]
  push_cast
  ring

end QOU.QBeta.LogTraceAdditiveEnergy
