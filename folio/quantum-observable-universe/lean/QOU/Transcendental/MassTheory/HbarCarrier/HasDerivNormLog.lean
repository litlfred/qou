/-
# Derivative of the model log-mass

Archimedean step: T3 `hasDerivAt_normLog`.
Part of the 4₁ Kashaev carrier thread (2026-12-06); see
`docs/audits/2026-12-06-kashaev-4_1-explained-and-proved.md` and
`docs/audits/2026-12-06-hbar-derivative-reading-conditional.md`. No measured value enters;
nothing is wired.
-/
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import QOU.Transcendental.MassTheory.HbarCarrier.Defs

namespace QOU.Transcendental.MassTheory.HbarCarrier


theorem hasDerivAt_normLog (V c : ℝ) {h : ℝ} (hh : h ≠ 0) :
    HasDerivAt (normLog V c) (-(V / h ^ 2)) h := by
  unfold normLog
  have := ((hasDerivAt_inv hh).const_mul V).add_const c
  have e : -(V / h ^ 2) = V * (-(h ^ 2)⁻¹) := by field_simp
  rw [e]
  simpa [div_eq_mul_inv] using this

end QOU.Transcendental.MassTheory.HbarCarrier
