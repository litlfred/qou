import QOU.Transcendental.MathlibExt.GaussianThetaSum.ImIMulDivPiPos
import Mathlib.NumberTheory.ModularForms.JacobiTheta.TwoVariable

/-!
# `GaussianThetaSum`, step 3 of 9: `hasSum_gaussian_theta_aux`

Split from `QOU.Transcendental.MathlibExt.GaussianThetaSum` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 hasSum_gaussian_theta_aux
-/

namespace MathlibExt
open Complex Real

/-- The shifted Gaussian family is summable over `ℤ`, with sum the theta value —
this is `hasSum_jacobiTheta₂_term` transported along
`jacobiTheta₂_term_gaussian`. -/
theorem hasSum_gaussian_theta_aux (a c : ℝ) (ha : 0 < a) :
    HasSum (fun n : ℤ => Complex.exp ((a : ℂ) * c ^ 2) *
        Complex.exp (-(a : ℂ) * ((n : ℂ) - c) ^ 2))
      (jacobiTheta₂ (-(Complex.I * a * c / π)) (Complex.I * a / π)) := by
  have h := hasSum_jacobiTheta₂_term (-(Complex.I * (a:ℂ) * c / π)) (im_I_mul_div_pi_pos a ha)
  simpa only [jacobiTheta₂_term_gaussian a c] using h
end MathlibExt
