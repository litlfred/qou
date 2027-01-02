import QOU.Transcendental.Observations.QCltEsseenCharFun
import QOU.Transcendental.Observations.QCltEsseenCharFun.NormCharFunSubLe

/-!
# The real cumulant series sums to the log-mgf on the whole disc `|t| < 1/(2eDA)`

Bean `qou-4r7y`. The analytic content is already in `QCltEsseenCharFun`:
`complexMGF_eq_exp_ser` proves `𝔼[e^{zX}] = exp(Σ_n (κ_n/n!) zⁿ)` on the complex disc
`|z| < 1/(2eDA)` for a law with an everywhere-finite mgf and the Féray–Méliot–Nikeghbali
uniform cumulant bound. This file only reads that identity on the real axis as a statement
about the logarithm:

* `hasSum_cc_cgf`: for real `|t| < 1/(2eDA)`, `Σ_n (κ_n/n!) tⁿ = log 𝔼[e^{tX}]`
  (`HasSum` in `ℝ`, not merely near `0` as in `eventually_hasSum_cgf`).

The proof takes real parts: `‖exp w‖ = exp(Re w)` and `𝔼[e^{tX}] > 0`, so the real part of
the complex series sum is `log 𝔼[e^{tX}] = cgf t`.

No `sorry`, no axiom, no empirical input.

Archimedean step: T2 hasSum_cc_cgf
-/

namespace QOU.Transcendental.Observations.QCltCumulantSeries

open MeasureTheory ProbabilityTheory Filter Topology
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltEsseenCharFun

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {N D A : ℝ}

/-- **The real cumulant series converges to `cgf` on the whole disc `|t| < 1/(2eDA)`.** -/
theorem hasSum_cc_cgf (hexp : ∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ)
    (hD : 0 < D) (hA : 0 < A) (hcum : UniformCumulantBound μ N D A) {t : ℝ}
    (ht : |t| < rad D A) :
    HasSum (fun n => cc μ n * t ^ n) (cgf id μ t) := by
  have hz : (t : ℂ) ∈ Metric.ball (0 : ℂ) (rad D A) := by
    rwa [Metric.mem_ball, dist_zero_right, Complex.norm_real, Real.norm_eq_abs]
  have hrad := le_radius_ser (μ := μ) hD hA hcum
  have hsub : (t : ℂ) ∈ Metric.eball (0 : ℂ) (ser μ).radius := by
    rw [← Metric.eball_ofReal] at hz
    exact Metric.eball_subset_eball hrad hz
  have hs := (ser μ).hasSum hsub
  have hre := Complex.reCLM.hasSum hs
  -- the real part of the series sum is `cgf t`
  have hE := complexMGF_eq_exp_ser hexp hD hA hcum hz
  rw [complexMGF_ofReal] at hE
  have hm : 0 < mgf id μ t := mgf_pos (hexp t)
  have hw : Real.exp ((ser μ).sum (t : ℂ)).re = mgf id μ t := by
    rw [← Complex.norm_exp, ← hE, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hm]
  have hcgf : ((ser μ).sum (t : ℂ)).re = cgf id μ t := by
    rw [cgf, ← hw, Real.log_exp]
  rw [Complex.reCLM_apply, hcgf] at hre
  convert hre using 1
  funext n
  rw [ser, FormalMultilinearSeries.ofScalars_apply_eq, Complex.reCLM_apply, smul_eq_mul,
    ← Complex.ofReal_pow, ← Complex.ofReal_mul, Complex.ofReal_re]

end QOU.Transcendental.Observations.QCltCumulantSeries
