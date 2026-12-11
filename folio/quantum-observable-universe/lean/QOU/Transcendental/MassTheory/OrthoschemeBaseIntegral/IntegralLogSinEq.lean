import QOU.Transcendental.MassTheory.OrthoschemeBaseIntegral.LobEqIntegral

/-!
# `OrthoschemeBaseIntegral`, step 6 of 12: `integral_log_sin_eq`

Split from `QOU.Transcendental.MassTheory.OrthoschemeBaseIntegral` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeBaseIntegral.lean`.

Archimedean step: T3 integral_log_sin_eq
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real MeasureTheory intervalIntegral Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- The `log sin` form, with the `log 2` from the normalization made explicit.
This is the shape the orthoscheme computation consumes three times. -/
theorem integral_log_sin_eq {a b : ℝ} (h0 : 0 ≤ a) (hab : a ≤ b) (hbπ : b ≤ π) :
    ∫ t in a..b, Real.log (Real.sin t) = Lob a - Lob b - (b - a) * Real.log 2 := by
  have hls : IntervalIntegrable (fun t => Real.log (Real.sin t)) volume a b :=
    intervalIntegrable_log_sin
  have hneg := integral_neg_log_two_sin h0 hab hbπ
  rw [intervalIntegral.integral_neg] at hneg
  have hsplit : ∫ t in a..b, Real.log (2 * Real.sin t)
      = ∫ t in a..b, (Real.log 2 + Real.log (Real.sin t)) := by
    refine intervalIntegral.integral_congr_ae ?_
    filter_upwards [ae_sin_ne_zero] with t ht _
    exact Real.log_mul two_ne_zero ht
  have hsplit2 : ∫ t in a..b, (Real.log 2 + Real.log (Real.sin t))
      = (b - a) * Real.log 2 + ∫ t in a..b, Real.log (Real.sin t) := by
    rw [intervalIntegral.integral_add intervalIntegral.intervalIntegrable_const hls,
      intervalIntegral.integral_const, smul_eq_mul]
  linarith [hneg, hsplit, hsplit2]

/-! ### 2. The trig factorization

The identity that makes `Λ` appear: the orthoscheme integrand's numerator is a
product of two sines, so its log is a sum of two `log sin` terms. -/

end QOU.Archimedean.HyperbolicVolume
