import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Topology.Order.IntermediateValue
import QOU.Core.DEigenphaseRealOrImaginary
import QOU.Nuclear.DEigenphaseConventionDAlgebraic
import QOU.Transcendental.Nuclear.DEigenphaseRealFactorLeOne
import QOU.Transcendental.Nuclear.DEigenphaseImaginaryCosh
import QOU.Transcendental.Nuclear.DEigenphaseRealOfDiscNonpos
import QOU.Transcendental.Nuclear.DEigenphaseLeCoshLogTwoMul
import QOU.Transcendental.Nuclear.DEigenphaseCosBarOddCircle
import QOU.Transcendental.Nuclear.DEigenphaseLadderFactorLeOne

/-!
# DEigenphaseRealOrImaginary: the archimedean step

The algebraic part of this module lives in `QOU.Core.DEigenphaseRealOrImaginary` and the
division-free `[CommRing R]` companion `QOU.Nuclear.DEigenphaseConventionDAlgebraic` (same
namespace). The sibling single-step trigonometric and hyperbolic projections live in
`DEigenphaseRealFactorLeOne`, `DEigenphaseImaginaryCosh`, `DEigenphaseRealOfDiscNonpos`,
`DEigenphaseLeCoshLogTwoMul`, `DEigenphaseCosBarOddCircle`, and `DEigenphaseLadderFactorLeOne`.
This file retains the single intermediate-value inversion `imaginary_phase_of_factor_ge_one`.

Archimedean step: T3 imaginary_phase_of_factor_ge_one
-/
set_option autoImplicit false

namespace QOU.QBeta.DEigenphase

/-- A factor `t ≥ 1` is `cosh a` for a real `a ≥ 0`: the eigenphase is `i a`. -/
theorem imaginary_phase_of_factor_ge_one {t : ℝ} (ht : 1 ≤ t) :
    ∃ a : ℝ, 0 ≤ a ∧ Real.cosh a = t := by
  have hlog : 0 ≤ Real.log (2 * t) := Real.log_nonneg (by linarith)
  have hmem : t ∈ Set.Icc (Real.cosh 0) (Real.cosh (Real.log (2 * t))) :=
    ⟨by rw [Real.cosh_zero]; exact ht, le_cosh_log_two_mul ht⟩
  obtain ⟨a, ⟨ha0, _⟩, ha⟩ :=
    intermediate_value_Icc hlog Real.continuous_cosh.continuousOn hmem
  exact ⟨a, ha0, ha⟩

end QOU.QBeta.DEigenphase
