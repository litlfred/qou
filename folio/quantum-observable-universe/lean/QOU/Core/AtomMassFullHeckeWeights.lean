import QOU.Core.WenzlWeightsAreYLambda

/-!
# The three-channel weights of `rem:atom-mass-full-hecke`, proved

The producer `computations/atom_mass_full_hecke_qdeformed.py` writes three assertions into
`atom-mass-full-hecke.witness.json`, and the table `tbl:atom-mass-full-hecke-table-data` prints
`tr_full = ŷ_sym·tr_sym + ŷ_std·tr_std + ŷ_alt·tr_alt` per atom. This file proves them at the
Markov parameter `z_D = q³/(q²+1)`, with the effective weights `ŷ_λ = d_λ · y_λ`
(`d_(3) = d_(1³) = 1`, `d_(2,1) = 2`):

* `yhatSym_eq`, `yhatStd_eq`: `ŷ_(3) = [4]_q/[2]_q³` and `ŷ_(2,1) = 2·[2]_q/[2]_q³`
  (from `ocneanuWeight_twoRow_eq_yw`);
* `yhatAlt_eq_zero`: `ŷ_(1³) = 0` (assertion `alt_channel_vanishes_two_row_cap`);
* `yhatSym_closed`, `yhatStd_closed`: `(q⁴+1)/(q²+1)²` and `2q²/(q²+1)²`;
* `yhat_two_row_sum`: `ŷ_(3) + ŷ_(2,1) = 1` for every real `q > 0`, `q ≠ 1` (assertions
  `qdeformed_weights_normalised` and `two_row_weights_carry_all_of_the_trace`);

**Prior result.** The `H₃` weights themselves are already proved from the Markov trace on all of
`H₃(q)`, over any commutative ring, as `QOU.MassTheory.Backing.H3MarkovWenzlWeights.h3_markov_wenzl_weights`
(`y_(3) = [4]/[2]³`, `y_(2,1) = 1/[2]²`, `y_(1³) = 0`, unique). This file states them as the
table's effective weights `ŷ_λ` through the Ocneanu-weight route in closed form.

**Scope.** Every statement is exact in `q`; no numerical value of `q` enters. The printed
`tr_full` column at the pinned `q₀` is checked outside Lean, in exact rational arithmetic, by
`computations/audits/y_lambda_closed_form_drift_audit.py`.
-/

namespace QOU.Core.AtomMassFullHeckeWeights

open QOU.Mathlib QOU.SchurWeyl YoungDiagram QOU.QBeta.TemperleyLiebTower

/-- `ŷ_(3) = y_(3)` at `z_D`. -/
noncomputable def yhatSym (q : ℝ) : ℝ :=
  ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) (twoRow 3 0 (by omega))

/-- `ŷ_(2,1) = 2·y_(2,1)` at `z_D`. -/
noncomputable def yhatStd (q : ℝ) : ℝ :=
  2 * ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) (twoRow 2 1 (by omega))

theorem yhatSym_eq (q : ℝ) (hq : 0 < q) (hq1 : q ≠ 1) : yhatSym q = yw q 3 4 :=
  QOU.Core.WenzlWeightsAreYLambda.ocneanuWeight_twoRow_eq_yw q hq hq1 3 0 (by omega)

theorem yhatStd_eq (q : ℝ) (hq : 0 < q) (hq1 : q ≠ 1) : yhatStd q = 2 * yw q 3 2 := by
  unfold yhatStd
  rw [QOU.Core.WenzlWeightsAreYLambda.ocneanuWeight_twoRow_eq_yw q hq hq1 2 1 (by omega)]

/-- **The alternating channel is absent.** Every shape with a third row, `(1³)` included, has
weight `0` at `z_D`. -/
theorem yhatAlt_eq_zero (q : ℝ) (mu : YoungDiagram) (h : 0 < mu.rowLen 2) :
    ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) mu = 0 :=
  ocneanuWeight_conventionD_eq_zero_of_three_rows q (by positivity) mu h

private theorem aux (q : ℝ) (hq : 0 < q) (hq1 : q ≠ 1) :
    q * q⁻¹ = 1 ∧ q - q⁻¹ ≠ 0 ∧ q + q⁻¹ ≠ 0 ∧ q ^ 2 + 1 ≠ 0 := by
  have hq0 : q ≠ 0 := hq.ne'
  have hqr : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0
  refine ⟨hqr, ?_, ?_, by positivity⟩
  · intro h0
    have hq21 : q ^ 2 - 1 = 0 := by linear_combination q * h0 + hqr
    have : (q - 1) * (q + 1) = 0 := by linear_combination hq21
    rcases mul_eq_zero.mp this with h3 | h3
    · exact hq1 (by linarith)
    · linarith
  · have := inv_pos.mpr hq
    positivity

/-- `ŷ_(3) = [4]_q/[2]_q³ = (q⁴+1)/(q²+1)²`. -/
theorem yhatSym_closed (q : ℝ) (hq : 0 < q) (hq1 : q ≠ 1) :
    yhatSym q = (q ^ 4 + 1) / (q ^ 2 + 1) ^ 2 := by
  obtain ⟨hqr, hs, ht, h2⟩ := aux q hq hq1
  rw [yhatSym_eq q hq hq1]
  unfold yw qint
  rw [div_div, div_eq_div_iff (mul_ne_zero hs (pow_ne_zero _ ht)) (pow_ne_zero _ h2)]
  linear_combination (-2 * q * (q - q⁻¹) * (q + q⁻¹) * (q ^ 3 - q⁻¹)) * hqr

/-- `ŷ_(2,1) = 2·[2]_q/[2]_q³ = 2q²/(q²+1)²`. -/
theorem yhatStd_closed (q : ℝ) (hq : 0 < q) (hq1 : q ≠ 1) :
    yhatStd q = 2 * q ^ 2 / (q ^ 2 + 1) ^ 2 := by
  obtain ⟨hqr, hs, ht, h2⟩ := aux q hq hq1
  rw [yhatStd_eq q hq hq1]
  unfold yw qint
  rw [div_div, ← mul_div_assoc, div_eq_div_iff (mul_ne_zero hs (pow_ne_zero _ ht)) (pow_ne_zero _ h2)]
  linear_combination (-2 * ((q - q⁻¹) * (q + q⁻¹) * (2 * q ^ 2 + q * q⁻¹ + 1))) * hqr

/-- **The two-row weights carry the whole trace:** `ŷ_(3) + ŷ_(2,1) = 1` (assertions
`qdeformed_weights_normalised` and `two_row_weights_carry_all_of_the_trace`). -/
theorem yhat_two_row_sum (q : ℝ) (hq : 0 < q) (hq1 : q ≠ 1) : yhatSym q + yhatStd q = 1 := by
  obtain ⟨-, -, -, h2⟩ := aux q hq hq1
  rw [yhatSym_closed q hq hq1, yhatStd_closed q hq hq1, ← add_div,
    div_eq_one_iff_eq (pow_ne_zero _ h2)]
  ring

end QOU.Core.AtomMassFullHeckeWeights
