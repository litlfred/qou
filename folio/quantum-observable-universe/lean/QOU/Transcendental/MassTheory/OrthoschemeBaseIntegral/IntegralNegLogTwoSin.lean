import QOU.Transcendental.MassTheory.OrthoschemeBaseIntegral.IntervalIntegrableLogTwoSin

/-!
# `OrthoschemeBaseIntegral`, step 4 of 12: `integral_neg_log_two_sin`

Split from `QOU.Transcendental.MassTheory.OrthoschemeBaseIntegral` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeBaseIntegral.lean`.

Archimedean step: T3 integral_neg_log_two_sin
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real MeasureTheory intervalIntegral Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- **`Λ` is the primitive of `−log(2 sin)`:**

    ∫_a^b −log(2 sin t) dt = Λ(b) − Λ(a)   for  0 ≤ a ≤ b ≤ π.

This is the integral form of T1's `hasDerivAt_Lob`, and the form in which `Λ` is
classically *defined*.  The endpoints are included: `Λ'` blows up at `0` and `π`,
so the fundamental theorem is used with the derivative required only on the open
interval, and the integrability across the singularity is
`intervalIntegrable_log_two_sin`. -/
theorem integral_neg_log_two_sin {a b : ℝ} (h0 : 0 ≤ a) (hab : a ≤ b) (hbπ : b ≤ π) :
    ∫ t in a..b, -Real.log (2 * Real.sin t) = Lob b - Lob a := by
  refine integral_eq_sub_of_hasDeriv_right_of_le hab continuous_Lob.continuousOn
    (fun x hx => ?_) ((intervalIntegrable_log_two_sin a b).neg)
  exact (hasDerivAt_Lob (lt_of_le_of_lt h0 hx.1) (lt_of_lt_of_le hx.2 hbπ)).hasDerivWithinAt

end QOU.Archimedean.HyperbolicVolume
