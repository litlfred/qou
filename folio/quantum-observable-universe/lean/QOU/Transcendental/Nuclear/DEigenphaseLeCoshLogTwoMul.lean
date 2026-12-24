import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith

set_option autoImplicit false

/-!
# Upper Bracket for Hyperbolic Cosine Inversion (`t ≤ cosh(log(2t))` for `t ≥ 1`)

Split from `QOU.Transcendental.Nuclear.DEigenphaseRealOrImaginary` (`qou-dk7p` / `qou-tnz0`).

Archimedean step: T2 le_cosh_log_two_mul
-/

namespace QOU.QBeta.DEigenphase

/-- `cosh (log (2 t)) ≥ t` for `t ≥ 1`. -/
theorem le_cosh_log_two_mul {t : ℝ} (ht : 1 ≤ t) : t ≤ Real.cosh (Real.log (2 * t)) := by
  have h2t : 0 < 2 * t := by linarith
  rw [Real.cosh_eq, Real.exp_neg, Real.exp_log h2t]
  have : 0 < (2 * t)⁻¹ := inv_pos.mpr h2t
  linarith

end QOU.QBeta.DEigenphase
