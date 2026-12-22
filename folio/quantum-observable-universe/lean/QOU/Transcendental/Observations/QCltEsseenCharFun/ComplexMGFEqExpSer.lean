import QOU.Transcendental.Observations.QCltEsseenCharFun.AnalyticOnNhdSer
import QOU.Transcendental.Observations.QCltEsseenCharFun
import Mathlib.Probability.Moments.MGFAnalytic
import Mathlib.Probability.Moments.ComplexMGF
import Mathlib.Analysis.Analytic.OfScalars
import QOU.Transcendental.Observations.QCltBerryEsseenCited

/-!
# `QCltEsseenCharFun`, step 11 of 14: `complexMGF_eq_exp_ser`

Split from `QOU.Transcendental.Observations.QCltEsseenCharFun` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 complexMGF_eq_exp_ser
-/


namespace QOU.Observations.QCltEsseenCharFun

open MeasureTheory ProbabilityTheory Filter Topology
open QOU.Observations.QCltBerryEsseenCited
variable {μ : Measure ℝ}

section Identity

open Complex
variable {N D A : ℝ}


/-- **The cumulant series represents `log 𝔼[e^{zX}]` on the disc `|z| < 1/(2eDA)`.** -/
theorem complexMGF_eq_exp_ser [IsProbabilityMeasure μ]
    (hexp : ∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ)
    (hD : 0 < D) (hA : 0 < A) (hcum : UniformCumulantBound μ N D A) {z : ℂ}
    (hz : z ∈ Metric.ball (0 : ℂ) (rad D A)) :
    complexMGF id μ z = cexp ((ser μ).sum z) := by
  have hf : AnalyticOnNhd ℂ (complexMGF id μ) (Metric.ball 0 (rad D A)) :=
    analyticOnNhd_complexMGF.mono fun z _ => mem_interior hexp z.re
  have hg : AnalyticOnNhd ℂ (fun z => cexp ((ser μ).sum z)) (Metric.ball 0 (rad D A)) :=
    fun z hz => (analyticOnNhd_ser hD hA hcum z hz).cexp
  refine hf.eqOn_of_preconnected_of_frequently_eq hg (convex_ball _ _).isPreconnected
    (Metric.mem_ball_self (rad_pos hD hA)) ?_ hz
  have hreal : ∀ᶠ t : ℝ in 𝓝 0, complexMGF id μ t = cexp ((ser μ).sum t) := by
    filter_upwards [eventually_hasSum_cgf hexp] with t ht
    rw [complexMGF_ofReal, ← exp_cgf (X := id) (hexp t), ser_sum_eq, Complex.ofReal_exp,
      ← (Complex.hasSum_ofReal.2 ht).tsum_eq]
    push_cast
    rfl
  have h_real : ∃ᶠ t : ℝ in 𝓝[≠] 0, complexMGF id μ t = cexp ((ser μ).sum t) :=
    (hreal.filter_mono nhdsWithin_le_nhds).frequently
  rw [frequently_iff_seq_forall] at h_real ⊢
  obtain ⟨xs, hx_tendsto, hx_eq⟩ := h_real
  refine ⟨fun n => xs n, ?_, fun n => hx_eq n⟩
  rw [tendsto_nhdsWithin_iff] at hx_tendsto ⊢
  constructor
  · have := (Complex.continuous_ofReal.tendsto 0).comp hx_tendsto.1
    simpa using this
  · simpa using hx_tendsto.2


end Identity
end QOU.Observations.QCltEsseenCharFun
