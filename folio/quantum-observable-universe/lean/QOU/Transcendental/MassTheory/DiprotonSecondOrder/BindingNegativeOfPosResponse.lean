import QOU.Transcendental.MassTheory.DiprotonSecondOrder.BindingMagnitudeSecondOrder
import QOU.Transcendental.MassTheory.DiprotonSecondOrder

/-!
# `DiprotonSecondOrder`, step 4 of 6: `binding_negative_of_pos_response`

Split from `QOU.Transcendental.MassTheory.DiprotonSecondOrder` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 binding_negative_of_pos_response
-/

namespace QOU.Mass.DiprotonSecondOrder

open QOU.Mass.GammaGammaWordSelection

open QOU.Mass.GammaGammaVertexOrder

/-- **The sign, from step 8's law.** A positive relative response — the bond moves the
interface trace upward — makes the binding negative, i.e. unbound. -/
theorem binding_negative_of_pos_response {α h r : ℝ} (hα : 0 < α) (hr : 0 < r) (hh : h ≠ 0) :
    -α * Real.log (1 + h ^ 2 * r) < 0 := by
  have hh2 : 0 < h ^ 2 := by positivity
  have hlogpos : 0 < Real.log (1 + h ^ 2 * r) := Real.log_pos (by nlinarith)
  nlinarith

end QOU.Mass.DiprotonSecondOrder
