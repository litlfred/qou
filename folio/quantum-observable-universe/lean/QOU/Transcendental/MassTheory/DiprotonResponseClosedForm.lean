import QOU.Transcendental.MassTheory.DiprotonSecondOrder
import QOU.Transcendental.MassTheory.DiprotonSecondOrder.BoundOnQInterval
import QOU.Core.DiprotonResponseClosedForm

/-!
# The γγ-selected diproton response in closed form — and it is FOURTH order, not second: the archimedean step

The algebraic part of this module lives in `QOU.Core.DiprotonResponseClosedForm` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `binding_magnitude_fourth_order` (kept with it, because their statements or proofs are analytic or use it: `respPP_eq_hSq_mul_coeff`, `respPP_pos`, `ratio_deviation_is_fourth_order`, `diproton_unbound_of_response_closed_form`, `binding_ceiling_on_interval`, `binding_of_closedForm`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 binding_magnitude_fourth_order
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

/-- **For EVERY `q > 1` the γγ-selected diproton is unbound.** Derived: `c > 0` on the whole
ray forces `μ > 1`, and step 8's log law turns that into `B < 0`. No measurement enters. -/
theorem diproton_unbound_of_response_closed_form {α q : ℝ} (hα : 0 < α) (hq : 1 < q) :
    -α * Real.log (1 + (q - q⁻¹) ^ 2 * respPP q) < 0 := by
  have hh : 0 < q - q⁻¹ := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith
  exact binding_negative_of_pos_response hα (respPP_pos hq) (ne_of_gt hh)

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

/-- **What the carrier buys**: given the closed form, the binding computed from the measured
traces *is* the derived `Θ(h⁴)` quantity, so the ceiling above applies to it. -/
theorem binding_of_closedForm {α q trFree trAtom : ℝ} (hα : 0 < α) (hq1 : 1 < q)
    (hq2 : q ≤ 23 / 20) (hcf : ResponseClosedForm q trFree trAtom) :
    |-α * Real.log (trAtom / trFree)| ≤ α / 100 := by
  rw [hcf.ratio_eq]
  exact binding_ceiling_on_interval hα hq1 hq2

end QOU.Mass.DiprotonResponseClosedForm
