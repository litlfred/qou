import Mathlib.Topology.Order.IntermediateValue
import QOU.Core.TwoLoopCubicWindow
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.FormCInWindowExistsUnique

/-!
# `FormCTwoLoopIndependence`: `independent`

One step of the chain whose overview is in `FormCTwoLoopIndependence.lean`.

Archimedean step: T3 independent
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open QOU.QInteger (qIntBal)
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm hHecke)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger
open QOU.Archimedean.AlphaEmFormCConditionalContent
open QOU.Core.TwoLoopCubicWindow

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

end QOU.Archimedean.FormCTwoLoopIndependence
