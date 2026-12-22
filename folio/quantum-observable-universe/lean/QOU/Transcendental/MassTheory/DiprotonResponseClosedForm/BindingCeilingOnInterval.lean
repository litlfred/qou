import QOU.Transcendental.MassTheory.DiprotonResponseClosedForm.DiprotonUnboundOfResponseClosedForm
import QOU.Transcendental.MassTheory.DiprotonSecondOrder
import QOU.Transcendental.MassTheory.DiprotonSecondOrder.BoundOnQInterval
import QOU.Core.DiprotonResponseClosedForm

/-!
# `DiprotonResponseClosedForm`, step 3 of 4: `binding_ceiling_on_interval`

Split from `QOU.Transcendental.MassTheory.DiprotonResponseClosedForm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 binding_ceiling_on_interval
-/


namespace QOU.Mass.DiprotonResponseClosedForm

open QOU.Mass.DiprotonSecondOrder
open QOU.Mass.GammaGammaVertexOrder


/-- **A fully derived keV ceiling.** On `1 < q ≤ 23/20` the magnitude is at most `α/100`:
`h⁴ ≤ 1/100` from the interval and `c ≤ 1` from the polynomial gap. Nothing measured enters —
`α` is a closed form in `q` and the CAL-1 electron mass. -/
theorem binding_ceiling_on_interval {α q : ℝ} (hα : 0 < α) (hq1 : 1 < q) (hq2 : q ≤ 23 / 20) :
    |-α * Real.log (1 + (q - q⁻¹) ^ 2 * respPP q)| ≤ α / 100 := by
  have hupper := (binding_magnitude_fourth_order hα hq1).2
  have hsq : (q - q⁻¹) ^ 2 ≤ 1 / 10 := h_sq_le_of_q_le hq1.le hq2
  have hsqnn : (0:ℝ) ≤ (q - q⁻¹) ^ 2 := sq_nonneg _
  have hfour : (q - q⁻¹) ^ 4 ≤ 1 / 100 := by
    have : (q - q⁻¹) ^ 4 = ((q - q⁻¹) ^ 2) ^ 2 := by ring
    rw [this]
    nlinarith [hsqnn, hsq]
  have hc0 : 0 < responseCoeff q := responseCoeff_pos hq1.le
  have hc1 : responseCoeff q ≤ 1 := responseCoeff_le_one hq1.le
  have hprod : (q - q⁻¹) ^ 4 * responseCoeff q ≤ 1 / 100 := by
    have h4nn : (0:ℝ) ≤ (q - q⁻¹) ^ 4 := by positivity
    calc (q - q⁻¹) ^ 4 * responseCoeff q ≤ (q - q⁻¹) ^ 4 * 1 :=
          mul_le_mul_of_nonneg_left hc1 h4nn
      _ = (q - q⁻¹) ^ 4 := by ring
      _ ≤ 1 / 100 := hfour
  calc |-α * Real.log (1 + (q - q⁻¹) ^ 2 * respPP q)|
        ≤ α * ((q - q⁻¹) ^ 4 * responseCoeff q) := hupper
    _ ≤ α * (1 / 100) := mul_le_mul_of_nonneg_left hprod hα.le
    _ = α / 100 := by ring


end QOU.Mass.DiprotonResponseClosedForm
