import QOU.Transcendental.Confinement.WedderburnCatalanBridge.CatalanDirichletSeriesLeibniz1213
import QOU.Confinement.WedderburnMassFormula
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# `WedderburnCatalanBridge`, step 3 of 4: `wedderburn_catalan_G_mem_leibniz_12_13`

Split from `QOU.Transcendental.Confinement.WedderburnCatalanBridge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 wedderburn_catalan_G_mem_leibniz_12_13
-/

set_option autoImplicit false

open scoped BigOperators

namespace QOU.Interactions.WedderburnCatalanBridge


/-- The 50-digit literal `QOU.Interactions.catalan_G` lies strictly inside the certified Leibniz
bracket `(S₁₂, S₁₃)`. -/
theorem wedderburn_catalan_G_mem_leibniz_12_13 :
    (102476291858462752 / 111983464450883025 : ℝ) < QOU.Interactions.catalan_G ∧
      QOU.Interactions.catalan_G <
        (102476291858462752 / 111983464450883025 : ℝ) + 1 / 625 := by
  unfold QOU.Interactions.catalan_G
  constructor <;> norm_num


end QOU.Interactions.WedderburnCatalanBridge
