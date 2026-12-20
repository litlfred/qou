import QOU.Transcendental.MassTheory.DiprotonSecondOrder

/-!
# `DiprotonSecondOrder`, step 2 of 6: `le_log_one_add`

Split from `QOU.Transcendental.MassTheory.DiprotonSecondOrder` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 le_log_one_add
-/

namespace QOU.Mass.DiprotonSecondOrder

open QOU.Mass.GammaGammaWordSelection

open QOU.Mass.GammaGammaVertexOrder

/-- `x/(1+x) ≤ log(1 + x)` for `x > -1`. Together with `log_one_add_le` this brackets
`log(1+x)` between two quantities of the same order in `x`. -/
theorem le_log_one_add {x : ℝ} (hx : -1 < x) : x / (1 + x) ≤ Real.log (1 + x) := by
  have h1 : (0:ℝ) < 1 + x := by linarith
  have hinv := Real.log_le_sub_one_of_pos (show (0:ℝ) < (1 + x)⁻¹ by positivity)
  rw [Real.log_inv] at hinv
  have heq : x / (1 + x) = 1 - (1 + x)⁻¹ := by field_simp; ring
  rw [heq]
  linarith

end QOU.Mass.DiprotonSecondOrder
