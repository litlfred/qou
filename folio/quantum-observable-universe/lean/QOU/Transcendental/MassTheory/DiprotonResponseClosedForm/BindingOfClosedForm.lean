import QOU.Transcendental.MassTheory.DiprotonResponseClosedForm.BindingCeilingOnInterval
import QOU.Transcendental.MassTheory.DiprotonSecondOrder
import QOU.Transcendental.MassTheory.DiprotonSecondOrder.BoundOnQInterval
import QOU.Core.DiprotonResponseClosedForm

/-!
# `DiprotonResponseClosedForm`, step 4 of 4: `binding_of_closedForm`

Split from `QOU.Transcendental.MassTheory.DiprotonResponseClosedForm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 binding_of_closedForm
-/


namespace QOU.Mass.DiprotonResponseClosedForm

open QOU.Mass.DiprotonSecondOrder
open QOU.Mass.GammaGammaVertexOrder


/-- **What the carrier buys**: given the closed form, the binding computed from the measured
traces *is* the derived `Θ(h⁴)` quantity, so the ceiling above applies to it. -/
theorem binding_of_closedForm {α q trFree trAtom : ℝ} (hα : 0 < α) (hq1 : 1 < q)
    (hq2 : q ≤ 23 / 20) (hcf : ResponseClosedForm q trFree trAtom) :
    |-α * Real.log (trAtom / trFree)| ≤ α / 100 := by
  rw [hcf.ratio_eq]
  exact binding_ceiling_on_interval hα hq1 hq2


end QOU.Mass.DiprotonResponseClosedForm
