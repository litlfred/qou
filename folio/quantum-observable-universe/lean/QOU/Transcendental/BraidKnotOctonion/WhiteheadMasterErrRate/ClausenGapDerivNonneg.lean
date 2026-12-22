import QOU.Transcendental.BraidKnotOctonion.WhiteheadMasterErrRate.HasDerivAtClausenGap
import QOU.Transcendental.BraidKnotOctonion.WhiteheadMasterErrRate
import QOU.Transcendental.BraidKnotOctonion.WhiteheadTailDecay

/-!
# `WhiteheadMasterErrRate`, step 3 of 6: `clausenGap_deriv_nonneg`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadMasterErrRate` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 clausenGap_deriv_nonneg
-/


namespace QOU.Knot.WhiteheadInner

open Real QOU.Knot.FigureEightVolume


theorem clausenGap_deriv_nonneg {θ : ℝ} (h0 : 0 < θ) (h2 : θ ≤ π) :
    0 ≤ (1 + Real.log π) - (Real.log θ + 1) + Real.log (2 * Real.sin (θ / 2)) := by
  have hpi := Real.pi_pos
  have hj := jordan (t := θ / 2) (by linarith) (by linarith)
  have hs : 0 < Real.sin (θ / 2) := lt_of_lt_of_le (by positivity) hj
  have hle : θ / π ≤ Real.sin (θ / 2) := by
    calc θ / π = 2 / π * (θ / 2) := by ring
      _ ≤ _ := hj
  -- log π − log θ + log(2 sin) = log(2π sin/θ) ≥ log 2 ≥ 0
  have hratio : 1 ≤ π * (2 * Real.sin (θ / 2)) / θ := by
    rw [le_div_iff₀ h0]
    have := mul_le_mul_of_nonneg_left hle hpi.le
    rw [mul_div_cancel₀ _ hpi.ne'] at this
    nlinarith
  have hl := Real.log_nonneg hratio
  rw [Real.log_div (by positivity) h0.ne', Real.log_mul hpi.ne' (by positivity)] at hl
  linarith


end QOU.Knot.WhiteheadInner
