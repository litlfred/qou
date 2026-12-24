import QOU.Transcendental.Nuclear.IsospinCountLogShapeReal.LogWeightBounds
import QOU.Nuclear.IsospinCountLogShape
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# `IsospinCountLogShapeReal`, step 3 of 3: `flavourEnergy_bounds`

Split from `QOU.Transcendental.Nuclear.IsospinCountLogShapeReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 flavourEnergy_bounds
-/


namespace QOU.Nuclear.IsospinCountLogShape


/-- What such a map would give: `−κ_F s²/(M−s+1) ≤ E_F(s) ≤ −κ_F s²/(M+s)`. -/
theorem flavourEnergy_bounds (M : ℕ) [F : FlavourCountEnergy M] (s : ℕ) (hs : s ≤ M) (hM : 0 < M) :
    -(F.κF * ((s : ℝ) ^ 2 / (M - s + 1))) ≤ F.energy s ∧
      F.energy s ≤ -(F.κF * ((s : ℝ) ^ 2 / (M + s))) := by
  obtain ⟨hl, hu⟩ := log_weight_bounds M s hs hM
  rw [F.energy_eq]
  constructor <;> nlinarith [F.κF_nonneg]


end QOU.Nuclear.IsospinCountLogShape
