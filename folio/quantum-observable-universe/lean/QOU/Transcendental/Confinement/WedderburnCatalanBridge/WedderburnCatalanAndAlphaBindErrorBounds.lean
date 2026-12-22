import QOU.Transcendental.Confinement.WedderburnCatalanBridge.WedderburnCatalanGMemLeibniz1213
import QOU.Confinement.WedderburnMassFormula
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# `WedderburnCatalanBridge`, step 4 of 4: `wedderburn_catalan_and_alpha_bind_error_bounds`

Split from `QOU.Transcendental.Confinement.WedderburnCatalanBridge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 wedderburn_catalan_and_alpha_bind_error_bounds
-/

set_option autoImplicit false

open scoped BigOperators

namespace QOU.Interactions.WedderburnCatalanBridge


/-- **Certified Lean agreement between `QOU.Interactions.catalan_G`, `8 * catalan_G` (`vol_B3`), and
`alpha_bind` against the exact Dirichlet series (`qou-zsw6`).** -/
theorem wedderburn_catalan_and_alpha_bind_error_bounds :
    |QOU.Interactions.catalan_G - catalanDirichletSeries| < 9 / 10000 ∧
      |8 * QOU.Interactions.catalan_G - 8 * catalanDirichletSeries| < 8 / 1000 ∧
      |QOU.Interactions.alpha_bind - QOU.Interactions.m_e * (8 * catalanDirichletSeries)| <
        4 / 1000 := by
  obtain ⟨hGs_lo, hGs_hi⟩ := catalanDirichletSeries_leibniz_12_13
  have hG_lo :
      QOU.Interactions.catalan_G - (102476291858462752 / 111983464450883025 : ℝ) <
        9 / 10000 := by
    unfold QOU.Interactions.catalan_G; norm_num
  have hG_hi :
      ((102476291858462752 / 111983464450883025 : ℝ) + 1 / 625) -
        QOU.Interactions.catalan_G < 9 / 10000 := by
    unfold QOU.Interactions.catalan_G; norm_num
  have habsG : |QOU.Interactions.catalan_G - catalanDirichletSeries| < 9 / 10000 := by
    rw [abs_lt]
    constructor <;> linarith
  refine ⟨habsG, ?_, ?_⟩
  · have h8 : 8 * QOU.Interactions.catalan_G - 8 * catalanDirichletSeries =
        8 * (QOU.Interactions.catalan_G - catalanDirichletSeries) := by ring
    rw [h8, abs_mul, show |(8 : ℝ)| = 8 by norm_num]
    linarith
  · have hbind : QOU.Interactions.alpha_bind -
        QOU.Interactions.m_e * (8 * catalanDirichletSeries) =
        (8 * QOU.Interactions.m_e) * (QOU.Interactions.catalan_G - catalanDirichletSeries) := by
      unfold QOU.Interactions.alpha_bind; ring
    have hme_pos : 0 < 8 * QOU.Interactions.m_e := by
      unfold QOU.Interactions.m_e; norm_num
    have hme_hi : 8 * QOU.Interactions.m_e < 41 / 10 := by
      unfold QOU.Interactions.m_e; norm_num
    rw [hbind, abs_mul, abs_of_pos hme_pos]
    nlinarith [abs_nonneg (QOU.Interactions.catalan_G - catalanDirichletSeries)]


end QOU.Interactions.WedderburnCatalanBridge
