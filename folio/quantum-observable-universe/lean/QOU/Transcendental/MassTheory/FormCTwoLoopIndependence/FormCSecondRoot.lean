import Mathlib.Topology.Order.IntermediateValue
import QOU.Core.TwoLoopCubicWindow
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.FormCCoeffLt

/-!
# `FormCTwoLoopIndependence`: `formC_second_root`

One step of the chain whose overview is in `FormCTwoLoopIndependence.lean`.

Archimedean step: T3 formC_second_root
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open QOU.QInteger (qIntBal)
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm hHecke)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger
open QOU.Archimedean.AlphaEmFormCConditionalContent
open QOU.Core.TwoLoopCubicWindow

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
