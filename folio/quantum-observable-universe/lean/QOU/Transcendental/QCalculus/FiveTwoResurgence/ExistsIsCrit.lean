import QOU.Transcendental.QCalculus.FiveTwoResurgence.CritDefs
import QOU.Transcendental.MathlibExt.StateHeight.ExistsCrit

/-!
# The critical point exists

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 exists_isCrit
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

/-- **The critical point exists.** -/
theorem exists_isCrit : ∃ (z : ℂ) (p c : ℝ), IsCrit z p c := by
  obtain ⟨z, p, h1, h2, h3, h4, h5, h6, h7, -⟩ := Complex.StateHeight.exists_crit
  exact ⟨z, p, _, ⟨h1, h2, h3, h4, h5, h6, h7, rfl⟩⟩

end QOU.QCalculus.FiveTwoResurgence
