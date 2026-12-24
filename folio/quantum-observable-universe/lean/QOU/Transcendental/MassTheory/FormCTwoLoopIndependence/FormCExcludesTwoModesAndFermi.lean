import QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent
import QOU.Transcendental.Realisation.BoseFromQSymmetric
import QOU.Transcendental.StandardModel.AlphaEmFormCDefectPositivity
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.ModeSlotFermiLt

/-!
# `FormCTwoLoopIndependence`: `formC_excludes_two_modes_and_fermi`

One step of the chain whose overview is in `FormCTwoLoopIndependence.lean`.

Archimedean step: T3 formC_excludes_two_modes_and_fermi
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open QOU.Archimedean.AlphaEmFormCConditionalContent
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger
open QOU.Transcendental.BoseFromQSymmetric
open QOU.Transcendental.StandardModel.AlphaEmFormBFormCExclusive (deltaB3_pos)

/-- **The two-loop conjecture fixes the mode content.** If the slot of a line with weights `c`
satisfies the same fixed-point equation as the conjecture, its value is `Δ_{B₃}`. In particular the
quantum plane and a single Fermi mode are excluded. -/
theorem formC_excludes_two_modes_and_fermi {q α : ℝ} (hC : FormCPinned q α) :
    (∀ {R : Type*} [CommRing R] [Nontrivial R] (r : R) {c : ℕ → ℤ},
      NewtonLog c (fun k => (QuantumPlane.gradedRank r k : ℤ)) →
        ¬ AlphaEmTwoLoopBlochSchwingerClass q (modeSlot c q) α) ∧
    ¬ AlphaEmTwoLoopBlochSchwingerClass q (modeSlot (fun n => (-1) ^ (n + 1)) q) α := by
  have hq : 1 < q := hC.one_lt_q
  refine ⟨fun r c hc h => ?_, fun h => ?_⟩
  · have e := delta_unique h hC
    rw [modeSlot_qplane r hc] at e
    have := deltaB3_pos hq
    linarith
  · exact (modeSlot_fermi_lt hq).ne (delta_unique h hC)

end QOU.Archimedean.FormCTwoLoopIndependence
