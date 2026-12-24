import QOU.Transcendental.MassTheory.DiprotonResponseClosedForm
import QOU.Transcendental.MassTheory.DiprotonSecondOrder
import QOU.Transcendental.MassTheory.DiprotonSecondOrder.BoundOnQInterval
import QOU.Core.DiprotonResponseClosedForm

/-!
# `DiprotonResponseClosedForm`, step 2 of 4: `diproton_unbound_of_response_closed_form`

Split from `QOU.Transcendental.MassTheory.DiprotonResponseClosedForm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 diproton_unbound_of_response_closed_form
-/


namespace QOU.Mass.DiprotonResponseClosedForm

open QOU.Mass.DiprotonSecondOrder
open QOU.Mass.GammaGammaVertexOrder


/-- **For EVERY `q > 1` the γγ-selected diproton is unbound.** Derived: `c > 0` on the whole
ray forces `μ > 1`, and step 8's log law turns that into `B < 0`. No measurement enters. -/
theorem diproton_unbound_of_response_closed_form {α q : ℝ} (hα : 0 < α) (hq : 1 < q) :
    -α * Real.log (1 + (q - q⁻¹) ^ 2 * respPP q) < 0 := by
  have hh : 0 < q - q⁻¹ := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith
  exact binding_negative_of_pos_response hα (respPP_pos hq) (ne_of_gt hh)


end QOU.Mass.DiprotonResponseClosedForm
