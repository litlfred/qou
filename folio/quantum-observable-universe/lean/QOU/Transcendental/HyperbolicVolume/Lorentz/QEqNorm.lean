import QOU.Transcendental.HyperbolicVolume.MaxVolume
import QOU.Core.HyperbolicVolume.LorentzForm

set_option autoImplicit false

/-!
# The Lorentz model and geodesic simplices: `Q_eq_norm`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Lorentz`.

Archimedean step: T3 `Q_eq_norm`
-/

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof

namespace QOU.HyperbolicVolume

/-! ### The Lorentz form on Hermitian `2 × 2` matrices

`(a, w, c)` is the matrix `[[a, w], [w̄, c]]`; its determinant `Q = a c − |w|²` is the Lorentz
form (`QOU.Core.HyperbolicVolume.LorentzForm`), `liftH p` is timelike (`Q = t²`) and `liftB b`
is null. -/

/-- The Lorentz form with the archimedean absolute value, `|w|² = ‖w‖²`. -/
theorem Q_eq_norm (X : ℝ × ℂ × ℝ) : Q X = X.1 * X.2.2 - ‖X.2.1‖ ^ 2 := by
  rw [Q, Complex.normSq_eq_norm_sq]

end QOU.HyperbolicVolume
