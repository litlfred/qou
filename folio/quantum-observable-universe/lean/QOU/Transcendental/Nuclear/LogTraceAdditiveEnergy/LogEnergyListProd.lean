import QOU.Transcendental.Nuclear.LogTraceAdditiveEnergy.LogEnergyOne
import QOU.Transcendental.Nuclear.LogTraceAdditiveEnergy

/-!
# `LogTraceAdditiveEnergy`, step 3 of 10: `logEnergy_list_prod`

Split from `QOU.Transcendental.Nuclear.LogTraceAdditiveEnergy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 logEnergy_list_prod
-/

namespace QOU.QBeta.LogTraceAdditiveEnergy

open QOU.MathlibExt.DisjointBlockTrace

/-- Additivity over a finite list of non-zero factors. -/
theorem logEnergy_list_prod (κ : ℝ) :
    ∀ l : List ℝ, (∀ t ∈ l, t ≠ 0) → logEnergy κ l.prod = (l.map (logEnergy κ)).sum
  | [], _ => by simp [logEnergy_one]
  | t :: l, h => by
    have ht : t ≠ 0 := h t (by simp)
    have hl : ∀ s ∈ l, s ≠ 0 := fun s hs => h s (by simp [hs])
    have hp : l.prod ≠ 0 := List.prod_ne_zero (fun h0 => hl 0 h0 rfl)
    rw [List.prod_cons, logEnergy_mul κ t _ ht hp, logEnergy_list_prod κ l hl]
    simp

end QOU.QBeta.LogTraceAdditiveEnergy
