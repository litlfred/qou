import QOU.Transcendental.MassTheory.FormCMasslessBoseLine.EnergyEq

/-!
# `FormCMasslessBoseLine`, step 4 of 5: `delta_eq_deltaB3`

Split from `QOU.Transcendental.MassTheory.FormCMasslessBoseLine` so that each module carries one
archimedean step. The overview is in `FormCMasslessBoseLine.lean`.

Archimedean step: T2 delta_eq_deltaB3
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace FormCMasslessBoseLine

open Real
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)

/-- **The slot is `Δ_{B₃}`.** Derived from the class fields. -/
theorem delta_eq_deltaB3 {q delta w : ℝ} {energy : ℝ × ℝ → ℝ}
    [h : DiracZeroModeLine q delta w energy] : delta = deltaB3 q := by
  have he : energy = fun p => w * FormCMellinOrder.planeNorm p :=
    funext (energy_eq (q := q) (delta := delta))
  rw [h.slot_eq, he]
  beta_reduce
  rw [deltaB3_eq_diracLine h.q_pos h.w_pos]
  field_simp

end FormCMasslessBoseLine
end QOU.Archimedean
