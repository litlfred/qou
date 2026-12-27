import Mathlib.Topology.Order.IntermediateValue
import QOU.Core.TwoLoopCubicWindow
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.CoeffInjective

/-!
# `FormCTwoLoopIndependence`: `formCInWindow_existsUnique`

One step of the chain whose overview is in `FormCTwoLoopIndependence.lean`.

Archimedean step: T3 formCInWindow_existsUnique
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open QOU.QInteger (qIntBal)
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm hHecke)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger
open QOU.Archimedean.AlphaEmFormCConditionalContent
open QOU.Core.TwoLoopCubicWindow

/-- **The two-loop conjecture, with the condition that names one coupling.** The pinned two-loop
fixed point, for a coupling in the window `T α ≤ 1`, where `T` is the tree term plus the zero mode. -/
structure FormCInWindow (q α : ℝ) : Prop where
  pinned : FormCPinned q α
  window : treeZero q * α ≤ 1

/-- **The two-loop conjecture names one coupling, for every `q > 1`.** -/
theorem formCInWindow_existsUnique {q : ℝ} (hq : 1 < q) : ∃! α : ℝ, FormCInWindow q α := by
  obtain ⟨α, ⟨hw, hα⟩, hu⟩ := existsUnique_window hq (formCCoeff_nonneg hq)
  refine ⟨α, ⟨(formCPinned_iff_fixedPoint hq hw.1).mpr hα, hw.2⟩, ?_⟩
  rintro β ⟨hβ, hβw⟩
  have h0 : 0 < β := hβ.alpha_pos
  exact hu β ⟨⟨h0, hβw⟩, (formCPinned_iff_fixedPoint hq h0).mp hβ⟩

end QOU.Archimedean.FormCTwoLoopIndependence
