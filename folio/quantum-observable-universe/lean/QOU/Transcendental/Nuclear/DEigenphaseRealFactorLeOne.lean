import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

set_option autoImplicit false

/-!
# Real Eigenphase Factor Bound (`cos φ ≤ 1`)

Split from `QOU.Transcendental.Nuclear.DEigenphaseRealOrImaginary` (`qou-dk7p` / `qou-tnz0`).

Archimedean step: T2 real_phase_factor_le_one
-/

namespace QOU.QBeta.DEigenphase

/-- A real eigenphase gives an `N = 1` factor at most `1`. -/
theorem real_phase_factor_le_one (φ : ℝ) : Real.cos φ ≤ 1 :=
  Real.cos_le_one φ

end QOU.QBeta.DEigenphase
