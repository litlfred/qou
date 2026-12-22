import QOU.Transcendental.BraidsAndKnots.BarSymmetricBarAntiSymmetricIdentities

/-!
# `BarSymmetricBarAntiSymmetricIdentities`, step 1 of 4: `pythagorean_identity`

Split from `QOU.Transcendental.BraidsAndKnots.BarSymmetricBarAntiSymmetricIdentities` so that each module carries one archimedean step.
The file's overview is in `BarSymmetricBarAntiSymmetricIdentities.lean`. Statement and proof unchanged.

Archimedean step: T3 pythagorean_identity
-/

namespace QOU.BraidKnot
open Real

/-- The Pythagorean identity:
    $P_m^2 - Q_m^2 = 1/[2]_q^2$ (independent of m).

    This is the KEY structural generalization from PR #1181 — all
    torus knots T(2, 2m) satisfy the same Pythagorean constraint at
    substrate.

    Proof: direct from cosh²(x) − sinh²(x) = 1. -/
theorem pythagorean_identity (m : ℕ) (η : ℝ) (h_cosh_ne_zero : Real.cosh η ≠ 0) :
    P_m m η ^ 2 - Q_m m η ^ 2 = 1 / (bracket_2_q η) ^ 2 := by
  unfold P_m Q_m bracket_2_q
  have h_inner : Real.cosh ((2 * m + 1) * η) ^ 2 - Real.sinh ((2 * m + 1) * η) ^ 2 = 1 :=
    Real.cosh_sq_sub_sinh_sq _
  field_simp
  linear_combination h_inner

end QOU.BraidKnot
