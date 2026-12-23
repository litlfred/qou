/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Topology.Order.IntermediateValue
import QOU.Core.TwoLoopCubicWindow
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.DefectBounds

/-!
# The two-loop coefficient of `1/α` is not fixed by the other terms

Write `T(q) = q[9][10] + 2/(3π)`, `H = [2]/(8π)`, `h = q − q⁻¹`. For every `q > 1` and **every**
coefficient `c ≥ 0`, the equation `1/α = T + α H (1 − h² α) + c α²` has exactly one solution in the
window `0 < α`, `T α ≤ 1` (`existsUnique_window`), and different `c` give different `α`
(`coeff_injective`). So the tree term, the zero mode and the one-loop factor leave `c` free: the
two-loop statement (`c = H Δ/(8π)`) and the zero-defect statement (`c = 0`) are each satisfiable at
every `q > 1` (`formC_existsUnique_window`, `independent`).

Without the window the two-loop conjecture does not name one number: once `π < 48 h` the pinned
equation has another positive solution, with `T α > 1` (`formC_second_root`).
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open QOU.QInteger (qIntBal)
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm hHecke)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger
open QOU.Archimedean.AlphaEmFormCConditionalContent
open QOU.Core.TwoLoopCubicWindow

/-- Tree term plus zero mode. -/
noncomputable def treeZero (q : ℝ) : ℝ :=
  q * qIntBal q 9 * qIntBal q 10 + (2 * 4) / bringSurfaceArea

/-- The fixed-point equation with the two-loop coefficient `c` left free. -/
def FixedPoint (q c α : ℝ) : Prop :=
  IsTwoLoopBringFixedPoint (q * qIntBal q 9 * qIntBal q 10) 4 q ((hHecke q) ^ 2) c α

/-- The coefficient of the two-loop conjecture. -/
noncomputable def formCCoeff (q : ℝ) : ℝ :=
  habiroNorm q * (deltaB3 q / (Real.pi * firstBetti 4))

theorem fixedPoint_iff_cubic {q c α : ℝ} (hα : α ≠ 0) :
    FixedPoint q c α ↔ cubic (treeZero q) (habiroNorm q) ((hHecke q) ^ 2) c α = 0 := by
  unfold FixedPoint
  rw [twoLoopBringFixedPoint_iff_cubic _ _ _ _ _ α hα]
  rfl

theorem formCCoeff_nonneg {q : ℝ} (hq : 1 < q) : 0 ≤ formCCoeff q :=
  mul_nonneg (habiroNorm_pos (by linarith)).le
    (div_nonneg (deltaB3_nonneg hq.le) (mul_pos Real.pi_pos firstBetti_four_pos).le)

theorem formCPinned_iff_fixedPoint {q α : ℝ} (hq : 1 < q) (hα : 0 < α) :
    FormCPinned q α ↔ FixedPoint q (formCCoeff q) α :=
  ⟨fun h => h.two_loop_self_consistent, fun h => ⟨hq, deltaB3_nonneg hq.le, hα, h⟩⟩

theorem hHecke_eq (q : ℝ) : hHecke q = q - q⁻¹ := by
  simp [hHecke, QStep.stepTwo]

theorem hHecke_pos {q : ℝ} (hq : 1 < q) : 0 < hHecke q := by
  rw [hHecke_eq]; have := inv_lt_one_of_one_lt₀ hq; linarith

private theorem qInt_mono {q : ℝ} (hq : 1 < q) {m n : ℕ} (hmn : m ≤ n) :
    qIntBal q m ≤ qIntBal q n := by
  rw [QOU.QInteger.qIntBal_def, QOU.QInteger.qIntBal_def]
  have hi := inv_lt_one_of_one_lt₀ hq
  have hi0 : 0 ≤ q⁻¹ := by positivity
  apply div_le_div_of_nonneg_right _ (by linarith)
  have h1 := pow_le_pow_right₀ hq.le hmn
  have h2 := pow_le_pow_of_le_one hi0 hi.le hmn
  linarith

private theorem qInt_three {q : ℝ} (hq : 1 < q) : qIntBal q 3 = (hHecke q) ^ 2 + 3 := by
  have hi := inv_lt_one_of_one_lt₀ hq
  have hqi : q * q⁻¹ = 1 := mul_inv_cancel₀ (by linarith)
  rw [QOU.QInteger.qIntBal_def, div_eq_iff (by linarith), hHecke_eq]
  linear_combination (3 * q - 3 * q⁻¹) * hqi

/-- Size of the tree term: it dominates `h²` and `9 q`. -/
theorem treeZero_bounds {q : ℝ} (hq : 1 < q) :
    (hHecke q) ^ 2 + 3 ≤ treeZero q ∧ 9 * q ≤ treeZero q := by
  have h3 := qInt_three hq
  have h9 := h3 ▸ qInt_mono hq (show 3 ≤ 9 by norm_num)
  have h10 := h3 ▸ qInt_mono hq (show 3 ≤ 10 by norm_num)
  have hs := sq_nonneg (hHecke q)
  have ha : 0 < (2 * 4 : ℝ) / bringSurfaceArea := by
    unfold bringSurfaceArea bringFundamentalTriangleArea
    have := Real.pi_pos
    apply div_pos (by norm_num); linarith
  have h910 : 3 * ((hHecke q) ^ 2 + 3) ≤ qIntBal q 9 * qIntBal q 10 := by nlinarith
  have hq' : qIntBal q 9 * qIntBal q 10 ≤ q * (qIntBal q 9 * qIntBal q 10) :=
    le_mul_of_one_le_left (by nlinarith) hq.le
  have hq9 : q * 9 ≤ q * (qIntBal q 9 * qIntBal q 10) :=
    mul_le_mul_of_nonneg_left (by nlinarith) (by linarith)
  unfold treeZero
  constructor <;> nlinarith

theorem treeZero_pos {q : ℝ} (hq : 1 < q) : 0 < treeZero q := by
  have := (treeZero_bounds hq).2; linarith

theorem habiroNorm_lt {q : ℝ} (hq : 1 < q) : habiroNorm q < treeZero q ^ 2 := by
  have hb := (treeZero_bounds hq).2
  have hi := inv_lt_one_of_one_lt₀ hq
  have hH : habiroNorm q ≤ q + q⁻¹ := by
    unfold habiroNorm
    apply div_le_self (by positivity)
    have := Real.two_le_pi; linarith
  nlinarith

/-- The cubic is positive at the end of the window. -/
theorem cubic_end_pos {q c : ℝ} (hq : 1 < q) (hc : 0 ≤ c) :
    0 < cubic (treeZero q) (habiroNorm q) ((hHecke q) ^ 2) c (1 / treeZero q) := by
  have hT := treeZero_pos hq
  have hH := habiroNorm_pos (show 0 < q by linarith)
  have hk : (hHecke q) ^ 2 * (1 / treeZero q) < 1 := by
    rw [mul_one_div, div_lt_one hT]; have := (treeZero_bounds hq).1; linarith
  have e : cubic (treeZero q) (habiroNorm q) ((hHecke q) ^ 2) c (1 / treeZero q) =
      c * (1 / treeZero q) ^ 3 +
        habiroNorm q * (1 / treeZero q) ^ 2 * (1 - (hHecke q) ^ 2 * (1 / treeZero q)) +
        (treeZero q * (1 / treeZero q) - 1) := by unfold cubic; ring
  rw [e, mul_one_div_cancel hT.ne', sub_self, add_zero]
  have h1 : 0 < 1 / treeZero q := by positivity
  have h2 : 0 < 1 - (hHecke q) ^ 2 * (1 / treeZero q) := by linarith
  positivity

/-- **Every coefficient `c ≥ 0` is allowed, and each gives one coupling in the window.** -/
theorem existsUnique_window {q c : ℝ} (hq : 1 < q) (hc : 0 ≤ c) :
    ∃! α : ℝ, (0 < α ∧ treeZero q * α ≤ 1) ∧ FixedPoint q c α := by
  have hT := treeZero_pos hq
  have hH := habiroNorm_pos (show 0 < q by linarith)
  set P : ℝ → ℝ := cubic (treeZero q) (habiroNorm q) ((hHecke q) ^ 2) c with hP
  have hcont : Continuous P := by rw [hP]; unfold cubic; fun_prop
  have h0 : P 0 = -1 := by rw [hP]; unfold cubic; ring
  obtain ⟨α, hα, hr⟩ := intermediate_value_Icc (show (0 : ℝ) ≤ 1 / treeZero q by positivity)
    hcont.continuousOn (show (0 : ℝ) ∈ Set.Icc (P 0) (P (1 / treeZero q)) from
      ⟨by rw [h0]; norm_num, (cubic_end_pos hq hc).le⟩)
  have hα0 : 0 < α := by
    rcases hα.1.lt_or_eq with h | h
    · exact h
    · rw [← h, h0] at hr; norm_num at hr
  have hw : treeZero q * α ≤ 1 := by
    have := (le_div_iff₀ hT).mp hα.2; linarith
  refine ⟨α, ⟨⟨hα0, hw⟩, (fixedPoint_iff_cubic hα0.ne').mpr hr⟩, ?_⟩
  rintro β ⟨⟨hβ0, hβw⟩, hβ⟩
  exact root_unique hT hH.le (by have := (treeZero_bounds hq).1; linarith)
    (habiroNorm_lt hq) hc hβ0.le hα0.le hβw hw ((fixedPoint_iff_cubic hβ0.ne').mp hβ) hr

/-- The coupling determines the coefficient. -/
theorem coeff_injective {q c c' α : ℝ} (hα : 0 < α) (h : FixedPoint q c α)
    (h' : FixedPoint q c' α) : c = c' := by
  unfold FixedPoint IsTwoLoopBringFixedPoint at h h'
  have e : (c - c') * α ^ 2 = 0 := by linear_combination h' - h
  rcases mul_eq_zero.mp e with e | e
  · exact sub_eq_zero.mp e
  · exact absurd e (by positivity)

/-- **The two-loop conjecture names one coupling in the window, for every `q > 1`.** -/
theorem formC_existsUnique_window {q : ℝ} (hq : 1 < q) :
    ∃! α : ℝ, (0 < α ∧ treeZero q * α ≤ 1) ∧ FormCPinned q α := by
  obtain ⟨α, ⟨hw, hα⟩, hu⟩ := existsUnique_window hq (formCCoeff_nonneg hq)
  refine ⟨α, ⟨hw, (formCPinned_iff_fixedPoint hq hw.1).mpr hα⟩, ?_⟩
  rintro β ⟨hβw, hβ⟩
  exact hu β ⟨hβw, (formCPinned_iff_fixedPoint hq hβw.1).mp hβ⟩

/-- **Independence.** At every `q > 1` the equation with a free coefficient has one solution that
satisfies the two-loop conjecture and one that does not. So neither the conjecture nor its negation
follows from the tree term, the zero mode, the one-loop factor and `c ≥ 0`. -/
theorem independent {q : ℝ} (hq : 1 < q) :
    (∃ c α : ℝ, 0 ≤ c ∧ 0 < α ∧ treeZero q * α ≤ 1 ∧ FixedPoint q c α ∧ FormCPinned q α) ∧
    (∃ c α : ℝ, 0 ≤ c ∧ 0 < α ∧ treeZero q * α ≤ 1 ∧ FixedPoint q c α ∧ ¬ FormCPinned q α) := by
  have hC := formCCoeff_nonneg hq
  refine ⟨?_, ?_⟩
  · obtain ⟨α, ⟨hw, hα⟩, -⟩ := existsUnique_window hq hC
    exact ⟨_, α, hC, hw.1, hw.2, hα, (formCPinned_iff_fixedPoint hq hw.1).mpr hα⟩
  · obtain ⟨α, ⟨hw, hα⟩, -⟩ := existsUnique_window hq (show 0 ≤ formCCoeff q + 1 by linarith)
    refine ⟨_, α, by linarith, hw.1, hw.2, hα, fun h => ?_⟩
    have := coeff_injective hw.1 hα ((formCPinned_iff_fixedPoint hq hw.1).mp h)
    linarith

/-- The two-loop term is smaller than the one-loop correction `h² H` once `π < 48 h`. -/
theorem formCCoeff_lt {q : ℝ} (hq : 1 < q) (hh : Real.pi < 48 * hHecke q) :
    formCCoeff q < (hHecke q) ^ 2 * habiroNorm q := by
  have hq0 : 0 < q := by linarith
  have hπ := Real.pi_pos
  have hH := habiroNorm_pos hq0
  have hpos := hHecke_pos hq
  have hu : 1 - (q ^ 2)⁻¹ ≤ hHecke q := by
    have e : 1 - (q ^ 2)⁻¹ = q⁻¹ * hHecke q := by rw [hHecke_eq]; field_simp
    rw [e]; exact mul_le_of_le_one_left hpos.le (inv_lt_one_of_one_lt₀ hq).le
  have hd : deltaB3 q ≤ Real.pi ^ 2 / 6 * hHecke q :=
    (deltaB3_le hq.le).trans (mul_le_mul_of_nonneg_left hu (by positivity))
  have hδ : deltaB3 q / (Real.pi * firstBetti 4) < (hHecke q) ^ 2 := by
    rw [div_lt_iff₀ (mul_pos hπ firstBetti_four_pos)]
    unfold firstBetti
    have := mul_lt_mul_of_pos_left hh (mul_pos hπ hpos)
    nlinarith
  unfold formCCoeff
  rw [mul_comm ((hHecke q) ^ 2)]
  exact mul_lt_mul_of_pos_left hδ hH

/-- **A second solution.** For `q > 1` with `π < 48 (q − q⁻¹)` the pinned two-loop equation also has
a positive solution outside the window. The condition `α > 0` alone does not name the coupling. -/
theorem formC_second_root {q : ℝ} (hq : 1 < q) (hh : Real.pi < 48 * hHecke q) :
    ∃ α : ℝ, 1 < treeZero q * α ∧ FormCPinned q α := by
  have hT := treeZero_pos hq
  have hH := habiroNorm_pos (show 0 < q by linarith)
  set A := (hHecke q) ^ 2 * habiroNorm q - formCCoeff q with hA
  have hA0 : 0 < A := sub_pos.mpr (formCCoeff_lt hq hh)
  set P : ℝ → ℝ := cubic (treeZero q) (habiroNorm q) ((hHecke q) ^ 2) (formCCoeff q) with hP
  have hPx : ∀ x, P x = -A * x ^ 3 + habiroNorm q * x ^ 2 + treeZero q * x - 1 := by
    intro x; rw [hP, hA]; unfold cubic; ring
  have hcont : Continuous P := by rw [hP]; unfold cubic; fun_prop
  set M := 1 + (habiroNorm q + treeZero q) / A + 1 / treeZero q with hM
  have hd : 0 < (habiroNorm q + treeZero q) / A := by positivity
  have hi : 0 < 1 / treeZero q := by positivity
  have hM1 : 1 ≤ M := by linarith
  have hAM : habiroNorm q + treeZero q ≤ A * M := by
    have : A * ((habiroNorm q + treeZero q) / A) = habiroNorm q + treeZero q := by field_simp
    nlinarith
  have hPM : P M ≤ 0 := by
    rw [hPx]
    have h1 : (habiroNorm q + treeZero q) * M ^ 2 ≤ A * M * M ^ 2 :=
      mul_le_mul_of_nonneg_right hAM (sq_nonneg M)
    have h2 : treeZero q * M ≤ treeZero q * M ^ 2 :=
      mul_le_mul_of_nonneg_left (by nlinarith) hT.le
    nlinarith
  have hend := cubic_end_pos hq (formCCoeff_nonneg hq)
  obtain ⟨α, hα, hr⟩ := intermediate_value_Icc' (show 1 / treeZero q ≤ M by linarith)
    hcont.continuousOn (show (0 : ℝ) ∈ Set.Icc (P M) (P (1 / treeZero q)) from ⟨hPM, hend.le⟩)
  have hlt : 1 / treeZero q < α := by
    rcases hα.1.lt_or_eq with h | h
    · exact h
    · rw [← h] at hr; exact absurd hr hend.ne'
  have hα0 : 0 < α := hi.trans hlt
  refine ⟨α, by have := (div_lt_iff₀ hT).mp hlt; linarith, ?_⟩
  exact (formCPinned_iff_fixedPoint hq hα0).mpr ((fixedPoint_iff_cubic hα0.ne').mpr hr)

end QOU.Archimedean.FormCTwoLoopIndependence
