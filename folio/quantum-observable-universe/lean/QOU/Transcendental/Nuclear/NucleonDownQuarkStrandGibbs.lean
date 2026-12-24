import QOU.Nuclear.NucleonDownQuarkStrand
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# The curl and through-strand Gibbs splits (archimedean)

Split off `QOU.Nuclear.NucleonDownQuarkStrand` at the transcendental boundary (bean `qou-gfsr`);
name and namespace unchanged. The γγ, strand-orientation and curl-factor results stay in that
module over a generic field; only the `Real.log` statements live here.

Archimedean step: T3 `curl_split`. The remaining 2 statement(s) of this file are one per module in the `NucleonDownQuarkStrandGibbs/` chain; import `QOU.Transcendental.Nuclear.NucleonDownQuarkStrandGibbs.CurlSplitEqTwiceThrough` for all of them.

-/

namespace QOU.Nuclear.NucleonDownQuarkStrand

/-- Curl reading of the Gibbs split: `E·log(z_D/z̄_D) = 4E·log q`. -/
theorem curl_split (q E : ℝ) (hq : 0 < q) :
    E * Real.log (zD q / zbarD q) = 4 * E * Real.log q := by
  have hq0 : IsUnit q := isUnit_iff_ne_zero.mpr hq.ne'
  have hq2 : IsUnit (q ^ 2 + 1) := isUnit_iff_ne_zero.mpr (by positivity)
  have hz : zbarD q ≠ 0 := by
    rw [zbarD_eq q hq0 hq2, Ring.inverse_eq_inv']; positivity
  rw [curl_ratio q hq0 hq2, mul_div_assoc, div_self hz, mul_one, Real.log_pow]
  push_cast; ring


end QOU.Nuclear.NucleonDownQuarkStrand
