import QOU.Transcendental.MassTheory.FormCMasslessBoseLine.DiracLineSum
import QOU.Core.ZeroModeFirstOrder

/-!
# `FormCMasslessBoseLine`, step 3 of 5: the premise and `energy_eq`

Split from `QOU.Transcendental.MassTheory.FormCMasslessBoseLine` so that each module carries one
archimedean step. The overview is in `FormCMasslessBoseLine.lean`.

Archimedean step: T3 energy_eq
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace FormCMasslessBoseLine

open Real MeasureTheory
open QOU.Archimedean.FormCMellinOrder (planeNorm)

/-- **Premise.** Form C's two-loop slot `delta` is the thermal Bose sum of one line whose plane
modes are zero modes of the Dirac operator with horizontal weight `w`, decaying in Reeb time:
the KMS-shifted Bose sum with energy `energy`, integrated with `w² d²k` at Reeb gap `2 log q`,
divided by the plane's `2π`. -/
class DiracZeroModeLine (q delta w : ℝ) (energy : ℝ × ℝ → ℝ) : Prop where
  q_pos : 0 < q
  w_pos : 0 < w
  /-- Zero mode of `D²`: decay rate `E ≥ 0` with `E² = w²|k|²`. -/
  zero_mode : ∀ p, 0 ≤ energy p ∧ energy p ^ 2 = w ^ 2 * planeNorm p ^ 2
  /-- The slot is the line's Bose sum, divided by the plane's `2π`. -/
  slot_eq : delta = (2 * π)⁻¹ * ∑' n : ℕ, (1 / ((n + 1 : ℕ) : ℝ)) * (w ^ 2 * ∫ p : ℝ × ℝ,
      (exp (-(((n + 1 : ℕ) : ℝ) * energy p)) -
        exp (-(((n + 1 : ℕ) : ℝ) * (energy p + 2 * Real.log q)))))

/-- **Dispersion from the zero-mode condition.** Under the premise, `E = w|k|`: first order. -/
theorem energy_eq {q delta w : ℝ} {energy : ℝ × ℝ → ℝ} [h : DiracZeroModeLine q delta w energy]
    (p : ℝ × ℝ) : energy p = w * planeNorm p :=
  QOU.Core.ZeroModeFirstOrder.energy_eq_of_zero_mode h.w_pos.le (Real.sqrt_nonneg _)
    (h.zero_mode p).1 (h.zero_mode p).2

end FormCMasslessBoseLine
end QOU.Archimedean
