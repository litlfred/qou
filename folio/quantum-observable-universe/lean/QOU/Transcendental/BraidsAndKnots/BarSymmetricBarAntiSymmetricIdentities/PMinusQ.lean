import QOU.Transcendental.BraidsAndKnots.BarSymmetricBarAntiSymmetricIdentities.PPlusQ

/-!
# `BarSymmetricBarAntiSymmetricIdentities`, step 4 of 4: `P_minus_Q`

Split from `QOU.Transcendental.BraidsAndKnots.BarSymmetricBarAntiSymmetricIdentities` so that each module carries one archimedean step.
The file's overview is in `BarSymmetricBarAntiSymmetricIdentities.lean`. Statement and proof unchanged.

Archimedean step: T3 P_minus_Q
-/

namespace QOU.BraidKnot
open Real

/-- The difference identity: $P_m - Q_m = e^{-(2m+1)\eta} / (2 \cosh η)$.

    Proof: $\cosh - \sinh = e^{-x}$. -/
theorem P_minus_Q (m : ℕ) (η : ℝ) :
    P_m m η - Q_m m η = Real.exp (-((2 * m + 1) * η)) / (2 * Real.cosh η) := by
  unfold P_m Q_m
  rw [div_sub_div_same, ← Real.cosh_sub_sinh]

end QOU.BraidKnot
