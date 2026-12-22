import QOU.Transcendental.BraidsAndKnots.BarSymmetricBarAntiSymmetricIdentities.PythagoreanIdentity

/-!
# `BarSymmetricBarAntiSymmetricIdentities`, step 2 of 4: `Q_over_P_eq_tanh`

Split from `QOU.Transcendental.BraidsAndKnots.BarSymmetricBarAntiSymmetricIdentities` so that each module carries one archimedean step.
The file's overview is in `BarSymmetricBarAntiSymmetricIdentities.lean`. Statement and proof unchanged.

Archimedean step: T3 Q_over_P_eq_tanh
-/

namespace QOU.BraidKnot
open Real

/-- The tanh ratio identity:
    $Q_m / P_m = \tanh((2m+1) \eta)$.

    Proof: trivial from sinh/cosh = tanh and the common $1/(2 \cosh η)$
    factors cancel. -/
theorem Q_over_P_eq_tanh (m : ℕ) (η : ℝ)
    (h_cosh_outer : Real.cosh η ≠ 0)
    (h_cosh_inner : Real.cosh ((2 * m + 1) * η) ≠ 0) :
    Q_m m η / P_m m η = Real.tanh ((2 * m + 1) * η) := by
  unfold P_m Q_m
  rw [Real.tanh_eq_sinh_div_cosh]
  field_simp

end QOU.BraidKnot
