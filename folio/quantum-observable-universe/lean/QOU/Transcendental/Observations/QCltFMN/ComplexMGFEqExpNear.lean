import QOU.Transcendental.Observations.QCltFMN.EventuallyHasSumCgfNear

/-!
# `QCltFMN`, step 5 of 12: `complexMGF_eq_exp_near`

Part of the proof of Féray–Méliot–Nikeghbali, Corollary 30; overview in
`QOU.Transcendental.Observations.QCltFMN`.

Archimedean step: T3 `complexMGF_eq_exp_near`
-/

namespace QOU.Observations.QCltFMN

open MeasureTheory ProbabilityTheory Filter Topology Set
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltEsseenCharFun

variable {μ : Measure ℝ} {N D A : ℝ}

/-- On the imaginary axis inside the disc where the cumulant series converges, the moment
generating function is the exponential of that series: the identity theorem on the part of the
disc over which the moment generating function exists. -/
theorem complexMGF_eq_exp_near [IsProbabilityMeasure μ] (h : HasMGFNearZero μ)
    (hD : 0 < D) (hA : 0 < A) (hcum : UniformCumulantBound μ N D A) {z : ℂ}
    (hz : z ∈ Metric.ball (0 : ℂ) (rad D A)) (hre : z.re = 0) :
    complexMGF id μ z = Complex.exp ((ser μ).sum z) := by
  set S : Set ℂ := Metric.ball 0 (rad D A) ∩ {z | z.re ∈ interior (integrableExpSet id μ)}
  have h0 := zero_mem_interior h
  have hS : Convex ℝ S := (convex_ball _ _).inter
    ((convex_integrableExpSet (X := id) (μ := μ)).interior.linear_preimage Complex.reLm)
  have hf : AnalyticOnNhd ℂ (complexMGF id μ) S := analyticOnNhd_complexMGF.mono fun z hz => hz.2
  have hg : AnalyticOnNhd ℂ (fun z => Complex.exp ((ser μ).sum z)) S :=
    fun z hz => (analyticOnNhd_ser hD hA hcum z hz.1).cexp
  refine hf.eqOn_of_preconnected_of_frequently_eq hg hS.isPreconnected
    (z₀ := 0) ⟨Metric.mem_ball_self (rad_pos hD hA), by simpa using h0⟩ ?_
    ⟨hz, by simpa [hre] using h0⟩
  have hreal : ∀ᶠ t : ℝ in 𝓝 0, complexMGF id μ t = Complex.exp ((ser μ).sum t) := by
    filter_upwards [eventually_hasSum_cgf_near h, isOpen_interior.mem_nhds h0] with t ht hi
    rw [complexMGF_ofReal, ← exp_cgf (X := id) (interior_subset hi : t ∈ integrableExpSet id μ),
      ser_sum_eq, Complex.ofReal_exp, ← (Complex.hasSum_ofReal.2 ht).tsum_eq]
    push_cast
    rfl
  have h_real : ∃ᶠ t : ℝ in 𝓝[≠] 0, complexMGF id μ t = Complex.exp ((ser μ).sum t) :=
    (hreal.filter_mono nhdsWithin_le_nhds).frequently
  rw [frequently_iff_seq_forall] at h_real ⊢
  obtain ⟨xs, hx_tendsto, hx_eq⟩ := h_real
  refine ⟨fun n => xs n, ?_, fun n => hx_eq n⟩
  rw [tendsto_nhdsWithin_iff] at hx_tendsto ⊢
  constructor
  · have := (Complex.continuous_ofReal.tendsto 0).comp hx_tendsto.1
    first | exact this | simpa [Function.comp_def] using this | (convert this using 2 <;> simp [Function.comp_def])
  · simpa using hx_tendsto.2

end QOU.Observations.QCltFMN
