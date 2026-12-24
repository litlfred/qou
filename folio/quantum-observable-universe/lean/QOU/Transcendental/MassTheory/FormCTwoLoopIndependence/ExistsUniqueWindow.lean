import Mathlib.Topology.Order.IntermediateValue
import QOU.Core.TwoLoopCubicWindow
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.CubicEndPos

/-!
# `FormCTwoLoopIndependence`: `existsUnique_window`

One step of the chain whose overview is in `FormCTwoLoopIndependence.lean`.

Archimedean step: T3 existsUnique_window
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open QOU.QInteger (qIntBal)
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm hHecke)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger
open QOU.Archimedean.AlphaEmFormCConditionalContent
open QOU.Core.TwoLoopCubicWindow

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

end QOU.Archimedean.FormCTwoLoopIndependence
