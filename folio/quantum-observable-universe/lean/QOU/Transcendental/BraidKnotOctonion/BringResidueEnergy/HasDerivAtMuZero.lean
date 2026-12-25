import QOU.Transcendental.BraidKnotOctonion.BringResidueEnergy.MuExpForm
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import QOU.Transcendental.BraidKnotOctonion.BringResidueEnergy.MirrorEqBar

/-!
# `BringResidueEnergy`, step 6 of 10: `hasDerivAt_mu_zero`

Split from `QOU.Transcendental.BraidKnotOctonion.BringResidueEnergy` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_mu_zero
-/

namespace QOU.MassTheory.BringResidueEnergy
open Real

/-- **`μ'(0) = ln q · (w_S − w_A)`.** -/
theorem hasDerivAt_mu_zero (q wS wA : ℝ) (hq : 0 < q) :
    HasDerivAt (mu q wS wA) (log q * (wS - wA)) 0 := by
  have hf : (mu q wS wA) = fun t => exp (log q * t) * wS + exp (-(log q * t)) * cos (π * t) * wA := by
    funext t; exact mu_exp_form q wS wA t hq
  rw [hf]
  have h1 : HasDerivAt (fun t : ℝ => exp (log q * t)) (exp (log q * 0) * log q) 0 :=
    ((hasDerivAt_id 0).const_mul (log q)).exp.congr_deriv (by simp)
  have h2 : HasDerivAt (fun t : ℝ => exp (-(log q * t))) (exp (-(log q * 0)) * (-log q)) 0 :=
    (((hasDerivAt_id 0).const_mul (log q)).neg).exp.congr_deriv (by simp)
  have h3 : HasDerivAt (fun t : ℝ => cos (π * t)) (-sin (π * 0) * π) 0 :=
    (((hasDerivAt_id 0).const_mul π).cos).congr_deriv (by simp)
  have := ((h1.mul_const wS).add ((h2.mul h3).mul_const wA))
  convert this using 1
  simp; ring
end QOU.MassTheory.BringResidueEnergy
