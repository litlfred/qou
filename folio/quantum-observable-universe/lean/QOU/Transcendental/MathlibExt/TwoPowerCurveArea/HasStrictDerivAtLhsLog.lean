import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.Defs

/-! Step of `QOU.Transcendental.MathlibExt.TwoPowerCurveArea`: `hasStrictDerivAt_lhsLog`. -/

namespace TwoPowerCurve

open Filter Set Real MeasureTheory
open scoped Topology
open _root_.QPochhammer

theorem hasStrictDerivAt_lhsLog (n b : ℝ) : HasStrictDerivAt (lhsLog n)
    (n / (1 + exp (-(n * b))) - 1 / (1 + exp (-b))) b := by
  have h1 : HasStrictDerivAt (fun b : ℝ => 1 + exp (n * b)) (exp (n * b) * n) b := by
    simpa using (((hasStrictDerivAt_id b).const_mul n).exp).const_add 1
  have h2 : HasStrictDerivAt (fun b : ℝ => 1 + exp b) (exp b) b :=
    (Real.hasStrictDerivAt_exp b).const_add 1
  have p1 := exp_pos (n * b)
  have p2 := exp_pos b
  refine ((h1.log (by linarith)).sub (h2.log (by linarith))).congr_deriv ?_
  rw [exp_neg, exp_neg]
  field_simp
  ring

end TwoPowerCurve
