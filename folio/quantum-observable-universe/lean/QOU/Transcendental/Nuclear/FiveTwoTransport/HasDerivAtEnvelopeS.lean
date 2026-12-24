import QOU.Transcendental.Nuclear.FiveTwoTransport.LogNegRoute

/-!
# `FiveTwoTransport`, step 9 of 11: `hasDerivAt_envelopeS`

Split from `QOU.Transcendental.Nuclear.FiveTwoTransport` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoTransport.lean`.

Archimedean step: T3 hasDerivAt_envelopeS
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-! ### 3. `S′(φ) = 2φ` -/

/-- **The transport's derivative.**

Three envelope collapses, summed by `sum_dVdx_of_pinned`, evaluated by
`envelope_value`. The two pinned log-sums `hA` and `hB` are hypotheses here and
theorems elsewhere (`logSumA_eq_log`, `logSumB_eq_neg_log`); the `Re(∂V/∂y·Y′)`
conditions are the weakened envelope hypothesis, which is the one that is true
at all three roots. -/
theorem hasDerivAt_envelopeS {Y₁ Y₂ Y₃ : ℝ → ℂ} {Y₁' Y₂' Y₃' : ℂ} {φ : ℝ}
    (hlo : -π < φ) (hhi : φ ≤ π)
    (hY₁ : HasDerivAt Y₁ Y₁' φ) (hY₂ : HasDerivAt Y₂ Y₂' φ) (hY₃ : HasDerivAt Y₃ Y₃' φ)
    (hs₁ : VSide (arcX φ) (Y₁ φ)) (hs₂ : VSide (arcX φ) (Y₂ φ))
    (hs₃ : VSide (arcX φ) (Y₃ φ))
    (hl₁ : HasDerivAt (fun u => Complex.log (-Y₁ u)) (Y₁' / Y₁ φ) φ)
    (hl₂ : HasDerivAt (fun u => Complex.log (-Y₂ u)) (Y₂' / Y₂ φ) φ)
    (hl₃ : HasDerivAt (fun u => Complex.log (-Y₃ u)) (Y₃' / Y₃ φ) φ)
    (he₁ : (dVdy (arcX φ) (Y₁ φ) * Y₁').re = 0)
    (he₂ : (dVdy (arcX φ) (Y₂ φ) * Y₂').re = 0)
    (he₃ : (dVdy (arcX φ) (Y₃ φ) * Y₃').re = 0)
    (hA : Complex.log (1 - arcX φ * Y₁ φ) + Complex.log (1 - arcX φ * Y₂ φ)
      + Complex.log (1 - arcX φ * Y₃ φ) = Complex.log (arcX φ))
    (hB : Complex.log (1 - Y₁ φ / arcX φ) + Complex.log (1 - Y₂ φ / arcX φ)
      + Complex.log (1 - Y₃ φ / arcX φ) = -Complex.log (arcX φ)) :
    HasDerivAt (envelopeS Y₁ Y₂ Y₃) (2 * φ) φ := by
  have hx0 := arcX_ne_zero φ
  have hX := hasDerivAt_arcX φ
  -- the three envelope collapses
  have h₁ := hasDerivAt_re_deformedV_envelope (X := arcX) (Y := Y₁) hX hY₁
    hx0 hs₁.hy0 hs₁.hc₁ hs₁.hc₂ hs₁.hc₃ hs₁.hn₂ hs₁.hn₃ hl₁ he₁
  have h₂ := hasDerivAt_re_deformedV_envelope (X := arcX) (Y := Y₂) hX hY₂
    hx0 hs₂.hy0 hs₂.hc₁ hs₂.hc₂ hs₂.hc₃ hs₂.hn₂ hs₂.hn₃ hl₂ he₂
  have h₃ := hasDerivAt_re_deformedV_envelope (X := arcX) (Y := Y₃) hX hY₃
    hx0 hs₃.hy0 hs₃.hc₁ hs₃.hc₂ hs₃.hc₃ hs₃.hn₂ hs₃.hn₃ hl₃ he₃
  have hsum := (h₁.add h₂).add h₃
  -- the three `∂V/∂x` sum to `−2 log x / x`, and against `i·x` that is `2φ`
  have hcollect : dVdx (arcX φ) (Y₁ φ) + dVdx (arcX φ) (Y₂ φ) + dVdx (arcX φ) (Y₃ φ)
      = -2 * Complex.log (arcX φ) / arcX φ := by
    unfold dVdx
    exact sum_dVdx_of_pinned hx0 hA hB
  have hval : ((dVdx (arcX φ) (Y₁ φ) + dVdx (arcX φ) (Y₂ φ) + dVdx (arcX φ) (Y₃ φ))
      * (Complex.I * arcX φ)) = ((2 * φ : ℝ) : ℂ) := by
    rw [hcollect]
    exact envelope_value φ hx0 (log_arcX hlo hhi)
  have hre : (dVdx (arcX φ) (Y₁ φ) * (Complex.I * arcX φ)).re
      + (dVdx (arcX φ) (Y₂ φ) * (Complex.I * arcX φ)).re
      + (dVdx (arcX φ) (Y₃ φ) * (Complex.I * arcX φ)).re = 2 * φ := by
    have := congrArg Complex.re hval
    simpa [add_mul, Complex.add_re] using this
  unfold envelopeS
  rwa [hre] at hsum

end QOU.QBeta.FiveTwoDeformedSaddle
