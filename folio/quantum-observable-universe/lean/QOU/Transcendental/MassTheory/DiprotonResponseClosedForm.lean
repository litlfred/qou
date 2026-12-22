import QOU.Transcendental.MassTheory.DiprotonSecondOrder
import QOU.Transcendental.MassTheory.DiprotonSecondOrder.BoundOnQInterval
import QOU.Core.DiprotonResponseClosedForm

/-!
# The γγ-selected diproton response in closed form — and it is FOURTH order, not second: the archimedean step

The algebraic part of this module lives in `QOU.Core.DiprotonResponseClosedForm` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `binding_magnitude_fourth_order` (kept with it, because their statements or proofs are analytic or use it: `respPP_eq_hSq_mul_coeff`, `respPP_pos`, `ratio_deviation_is_fourth_order`, `diproton_unbound_of_response_closed_form`, `binding_ceiling_on_interval`, `binding_of_closedForm`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 binding_magnitude_fourth_order

Archimedean step: T3 `binding_magnitude_fourth_order`. The remaining 3 statement(s) of this file are one per module in the `DiprotonResponseClosedForm/` chain; import `QOU.Transcendental.MassTheory.DiprotonResponseClosedForm.BindingOfClosedForm` for all of them.

-/

namespace QOU.Mass.DiprotonResponseClosedForm

open QOU.Mass.DiprotonSecondOrder
open QOU.Mass.GammaGammaVertexOrder

/-- **The factorisation — the step-9 correction in one line.** `r = h²·c`, because
`(q² − 1)² = q²·h²`. -/
theorem respPP_eq_hSq_mul_coeff {q : ℝ} (hq : 1 ≤ q) :
    respPP q = (q - q⁻¹) ^ 2 * responseCoeff q := by
  have hqpos : (0:ℝ) < q := by linarith
  have hq0 : q ≠ 0 := ne_of_gt hqpos
  have hD : (q ^ 2 + 1) * nucleonPoly q ≠ 0 := ne_of_gt (denom_pos hq)
  unfold respPP responseCoeff
  field_simp

/-- `0 < r(q)` for every `q > 1`. -/
theorem respPP_pos {q : ℝ} (hq : 1 < q) : 0 < respPP q := by
  have hq1 : (1:ℝ) ≤ q := hq.le
  have hh : 0 < q - q⁻¹ := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith
  rw [respPP_eq_hSq_mul_coeff hq1]
  exact mul_pos (pow_pos hh 2) (responseCoeff_pos hq1)

/-- **`μ − 1 = h⁴·c`**: the interface ratio deviates at FOURTH order in the deformation. -/
theorem ratio_deviation_is_fourth_order {q : ℝ} (hq : 1 ≤ q) :
    (q - q⁻¹) ^ 2 * respPP q = (q - q⁻¹) ^ 4 * responseCoeff q := by
  rw [respPP_eq_hSq_mul_coeff hq]; ring

/-- **The headline.** Step 9's bracket instantiated at the derived `r`: both ends carry `h⁴`,
so the γγ-selected diproton binding is `Θ(h⁴)`. -/
theorem binding_magnitude_fourth_order {α q : ℝ} (hα : 0 < α) (hq : 1 < q) :
    α * ((q - q⁻¹) ^ 4 * responseCoeff q) / (1 + (q - q⁻¹) ^ 4 * responseCoeff q)
        ≤ |-α * Real.log (1 + (q - q⁻¹) ^ 2 * respPP q)|
      ∧ |-α * Real.log (1 + (q - q⁻¹) ^ 2 * respPP q)|
        ≤ α * ((q - q⁻¹) ^ 4 * responseCoeff q) := by
  have hh : 0 < q - q⁻¹ := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith
  have hbr := binding_magnitude_second_order hα (respPP_pos hq) (ne_of_gt hh)
  rw [ratio_deviation_is_fourth_order hq.le] at hbr ⊢
  exact hbr


end QOU.Mass.DiprotonResponseClosedForm
