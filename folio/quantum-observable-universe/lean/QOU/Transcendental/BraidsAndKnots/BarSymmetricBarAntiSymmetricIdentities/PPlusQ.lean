import QOU.Transcendental.BraidsAndKnots.BarSymmetricBarAntiSymmetricIdentities.QOverPEqTanh

/-!
# `BarSymmetricBarAntiSymmetricIdentities`, step 3 of 4: `P_plus_Q`

Split from `QOU.Transcendental.BraidsAndKnots.BarSymmetricBarAntiSymmetricIdentities` so that each module carries one archimedean step.
The file's overview is in `BarSymmetricBarAntiSymmetricIdentities.lean`. Statement and proof unchanged.

Archimedean step: T3 P_plus_Q
-/

namespace QOU.BraidKnot
open Real

/-- The sum identity: $P_m + Q_m = e^{(2m+1)\eta} / (2 \cosh η)$.

    Proof: $\cosh + \sinh = e^x$. -/
theorem P_plus_Q (m : ℕ) (η : ℝ) :
    P_m m η + Q_m m η = Real.exp ((2 * m + 1) * η) / (2 * Real.cosh η) := by
  unfold P_m Q_m
  rw [← add_div, ← Real.cosh_add_sinh]

end QOU.BraidKnot
