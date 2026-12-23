import QOU.Transcendental.Observations.MomentDeterminacy.MemStrip

/-!
# Moment determinacy with an exponential weight

If `e^{δ|x|} g` is integrable for some `δ > 0` and every moment `∫ x^k g` vanishes, then `g = 0`
almost everywhere. This is the one analytic fact behind the density of the Laguerre functions.

Proof: the positive and the negative part of `g` are densities of two finite measures. Their complex
moment generating functions are analytic on the strip `|re z| < δ`, with the same derivatives at `0`,
so they agree on the strip. On the imaginary axis they are the characteristic functions, which
determine a finite measure.

Archimedean step: T3 ae_eq_zero_of_moments
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.MomentDeterminacy

open MeasureTheory ProbabilityTheory Set Filter Topology Complex

variable {m : Measure ℝ} {g : ℝ → ℝ} {δ : ℝ}

/-- **Moment determinacy.** -/
theorem ae_eq_zero_of_moments (hδ : 0 < δ) (hm : AEStronglyMeasurable g m)
    (hg : Integrable (fun x => Real.exp (δ * |x|) * g x) m)
    (h : ∀ k : ℕ, ∫ x, x ^ k * g x ∂m = 0) : g =ᵐ[m] 0 := by
  have hg' : Integrable (fun x => Real.exp (δ * |x|) * (-g) x) m := by
    exact hg.neg.congr (Eventually.of_forall fun x => by simp)
  have hm' := hm.neg
  haveI := finite_pos hδ hm hg
  haveI := finite_pos hδ hm' hg'
  set S : Set ℂ := {z | z.re ∈ Ioo (-δ) δ} with hS
  have h0 : (0 : ℂ) ∈ S := by simp [hS, hδ]
  have hz : (0 : ℂ).re ∈ Ioo (-δ) δ := h0
  have a1 : AnalyticOnNhd ℂ (complexMGF id (pos m g)) S :=
    fun z hz => analyticAt_complexMGF (mem_strip hm hg hz)
  have a2 : AnalyticOnNhd ℂ (complexMGF id (pos m (-g))) S :=
    fun z hz => analyticAt_complexMGF (mem_strip hm' hg' hz)
  have hint0 : Integrable g m := by
    simpa using integrable_exp hm hg (t := 0) (by simpa using hδ.le)
  have hder : ∀ n, iteratedDeriv n (complexMGF id (pos m g)) 0
      = iteratedDeriv n (complexMGF id (pos m (-g))) 0 := by
    intro n
    rw [iteratedDeriv_complexMGF (mem_strip hm hg hz),
      iteratedDeriv_complexMGF (mem_strip hm' hg' hz), ← sub_eq_zero]
    simp only [id, zero_mul, Complex.exp_zero, mul_one]
    have hi := integrable_pow hδ hm hg n
    rw [integral_pos_sub hm (by fun_prop)]
    · have := h n
      have e : ∀ x, (g x : ℂ) * (x : ℂ) ^ n = ((x ^ n * g x : ℝ) : ℂ) := fun x => by
        push_cast; ring
      simp only [e]
      exact (integral_ofReal (𝕜 := ℂ) (f := fun x => x ^ n * g x)).trans (by rw [this]; rfl)
    · refine hi.ofReal.congr (Eventually.of_forall fun x => ?_)
      simp only [Complex.ofReal_mul, Complex.ofReal_pow, Complex.coe_algebraMap]; ring
  have hev : complexMGF id (pos m g) =ᶠ[𝓝 0] complexMGF id (pos m (-g)) := by
    have p1 := (a1 0 h0).hasFPowerSeriesAt
    have p2 := (a2 0 h0).hasFPowerSeriesAt
    simp only [hder] at p1
    have := p1.sub p2
    rw [sub_self] at this
    exact this.eventually_eq_zero.mono fun z hz => sub_eq_zero.1 hz
  have hpre : IsPreconnected S :=
    ((convex_Ioo (-δ) δ).linear_preimage Complex.reLm).isPreconnected
  have hEq := a1.eqOn_of_preconnected_of_eventuallyEq a2 hpre h0 hev
  have hμ : pos m g = pos m (-g) := by
    refine Measure.ext_of_charFun (funext fun t => ?_)
    rw [← complexMGF_id_mul_I, ← complexMGF_id_mul_I]
    exact hEq (by simp [hS, hδ])
  have hfin : ∫⁻ x, ((g x).toNNReal : ENNReal) ∂m ≠ ⊤ := by
    have := measure_ne_top (pos m g) univ
    rwa [pos, withDensity_apply _ MeasurableSet.univ, Measure.restrict_univ] at this
  have hae := (withDensity_eq_iff hm.aemeasurable.real_toNNReal.coe_nnreal_ennreal
    hm'.aemeasurable.real_toNNReal.coe_nnreal_ennreal hfin).1 hμ
  filter_upwards [hae] with x hx
  have hx' : (g x).toNNReal = (-g x).toNNReal := by exact_mod_cast hx
  have h1 := congrArg NNReal.toReal hx'
  rw [Real.coe_toNNReal', Real.coe_toNNReal'] at h1
  have := max_zero_sub_max_neg_zero_eq_self (g x)
  rw [Pi.zero_apply, ← this, h1, sub_self]

end QOU.Transcendental.Observations.MomentDeterminacy
