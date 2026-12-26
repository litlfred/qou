import QOU.Transcendental.MathlibExt.KhesinClosed.FlatOrbit
import QOU.Transcendental.MathlibExt.KhesinClosed.FlatFlux
import QOU.Transcendental.MathlibExt.KhesinClosed.ChartMeasure
import QOU.Transcendental.MathlibExt.KhesinClosed.FixedLoop
import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension

/-!
# The flux of the field through a small loop

Let `b` be a small loop in a chart, and `α` a potential of the field `ξ`. The integral of the density
`fluxDens` over the manifold is, up to the sign of the chart, the integral of `α` along `b`
(`integral_fluxDens`).

Archimedean step: T2 the change of variables formula
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal Matrix
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking
  QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

lemma cdens_eq_zero {z : Circle} (h : 0 < (z : ℂ).re) : cdens z = 0 := by
  rw [cdens, max_eq_left (by linarith)]; ring

/-- A closed curve has bounded coordinates and speed. -/
lemma exists_bounds {η : ℝ → R3} (hη : ClosedCurve 1 η) : ∃ ρ B : ℝ, 0 ≤ B ∧
    (∀ t ∈ Icc (0 : ℝ) 1, nrm (η t) ≤ ρ) ∧
      ∀ᵐ t ∂volume.restrict (Ioc 0 1), nrm (deriv η t) ≤ B := by
  obtain ⟨ρ, hρ⟩ := isCompact_Icc.exists_bound_of_continuousOn
    (continuous_nrm.comp_continuousOn hη.cont)
  obtain ⟨B, hB0, hB⟩ := hη.ae_deriv
  refine ⟨ρ, 3 * B, by positivity, fun t ht => (le_abs_self _).trans (hρ t ht), ?_⟩
  filter_upwards [hB] with t ht
  exact (nrm_le _).trans (mul_le_mul_of_nonneg_left ht (by norm_num))

/-- The curl of a field times a function. -/
lemma curl_smul {χ : R3 → ℝ} {a : R3 → R3} {y : R3} (hχ : DifferentiableAt ℝ χ y)
    (ha : DifferentiableAt ℝ a y) : curl (fun z => χ z • a z) y = χ y • curl a y +
      ![fderiv ℝ χ y (e 1) * a y 2 - fderiv ℝ χ y (e 2) * a y 1,
        fderiv ℝ χ y (e 2) * a y 0 - fderiv ℝ χ y (e 0) * a y 2,
        fderiv ℝ χ y (e 0) * a y 1 - fderiv ℝ χ y (e 1) * a y 0] := by
  have h1 : ∀ v, fderiv ℝ (fun z => χ z • a z) y v = χ y • fderiv ℝ a y v + fderiv ℝ χ y v • a y :=
    fun v => by
      rw [show fderiv ℝ (fun z => χ z • a z) y = _ from fderiv_smul hχ ha]; rfl
  have h2 : DifferentiableAt ℝ (fun z => χ z • a z) y := hχ.smul ha
  rw [curl_eq_classical h2, curl_eq_classical ha]
  ext i
  fin_cases i <;> simp [h1] <;> ring

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [T2Space M] [ChartedSpace H M] [IsManifold I ∞ M]

omit [T2Space M] [IsManifold I ∞ M] in
/-- The velocity of a curve in the chart. -/
lemma deriv_chart {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {b : ℝ → M} {t : ℝ}
    (hb : MDifferentiableAt 𝓘(ℝ, ℝ) I b t) (hbk : b t ∈ k.source) :
    deriv (fun t => k (b t)) t = mfderiv I 𝓘(ℝ, R3) k (b t) (vel b t) :=
  ((hk.mdiff hbk).hasMFDerivAt.comp t hb.hasMFDerivAt).hasFDerivAt.hasDerivAt.deriv

variable [MeasurableSpace M] [BorelSpace M]

omit [T2Space M] in
/-- **The flux through a small loop.** -/
theorem integral_fluxDens {μ : ThreeForm I M} {ν : Measure M} (hμ : IsVolumeForm μ)
    (hν : IsVolumeMeasure μ ν) {ξ : Field I M} (hξ : SmoothField ∞ ξ) {α : OneForm I M}
    (hα : IsPotential μ ξ α) {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {x₀ : M}
    (hx : InChart I k x₀) {σ : SignType} (hσ : ∀ z, SignType.sign (chartDensity μ k z) = σ)
    {b : ℝ → M} (hb : PiecewiseC1 I b 1) (hbk : ∀ t ∈ Icc (0 : ℝ) 1, b t ∈ k.source)
    (hη : ClosedCurve 1 fun t => k (b t)) :
    Integrable (fluxDens ξ k fun t => k (b t)) ν ∧ ∫ x, fluxDens ξ k (fun t => k (b t)) x ∂ν =
      ((σ : ℤ) : ℝ) * ∫ t in Ioc (0 : ℝ) 1, α (b t) (vel b t) := by
  set η := fun t => k (b t)
  obtain ⟨a, ha, hca, hcurl, hcoef⟩ := exists_chart_potential hμ hξ hα hk hx
  obtain ⟨ρ, B, hB0, hρ, hB⟩ := exists_bounds hη
  let R := max (ρ + B) 0 + 1
  have hR : ρ + B < R := by have := le_max_left (ρ + B) 0; simp only [R]; linarith
  have hR0 : 0 < R := by have := le_max_right (ρ + B) 0; simp only [R]; linarith
  let χ : ContDiffBump (0 : R3) := ⟨R, R + 1, hR0, by linarith⟩
  let A : R3 → R3 := fun z => χ z • a z
  have hχ : ∀ n : ℕ∞, ContDiff ℝ n χ := fun n => χ.contDiff
  have hA : ContDiff ℝ 1 A := (hχ 1).smul ha
  have hcA : ∀ y, curl A y = _ := fun y => curl_smul (((hχ 1).differentiable le_rfl) y)
    ((ha.differentiable le_rfl) y)
  have hJ : ContDiff ℝ 1 (curl A) := by
    rw [funext hcA]
    have hD : ∀ v, ContDiff ℝ 1 fun y => fderiv ℝ χ y v := fun v =>
      ((hχ 2).fderiv_right (m := 1) (by norm_num)).clm_apply contDiff_const
    have h1 := fun i => contDiff_pi.1 ha i
    refine ((hχ 1).smul hca).add (contDiff_pi.2 fun i => ?_)
    fin_cases i
    · exact ((hD _).mul (h1 2)).sub ((hD _).mul (h1 1))
    · exact ((hD _).mul (h1 0)).sub ((hD _).mul (h1 2))
    · exact ((hD _).mul (h1 1)).sub ((hD _).mul (h1 0))
  have hs : HasCompactSupport (curl A) := by
    have h1 : HasCompactSupport A := χ.hasCompactSupport.smul_right
    refine HasCompactSupport.intro h1.isCompact fun y hy => ?_
    have h2 : fderiv ℝ A y = 0 := by
      rw [(notMem_tsupport_iff_eventuallyEq.1 hy).fderiv_eq]; simp
    rw [curl_eq_classical (hA.differentiable le_rfl y), h2]
    ext i; fin_cases i <;> simp
  have hin : ∀ z, nrm z < R → A z = a z ∧ curl A z = curl a z := fun z hz => by
    have h1 : z ∈ Metric.ball (0 : R3) R := mem_ball_zero_iff.2 ((norm_le_nrm z).trans_lt hz)
    have h2 : ∀ y ∈ Metric.ball (0 : R3) R, χ y = 1 := fun y hy =>
      χ.one_of_mem_closedBall (Metric.ball_subset_closedBall hy)
    have h3 : fderiv ℝ χ z = 0 := by
      have h4 : (χ : R3 → ℝ) =ᶠ[𝓝 z] fun _ => 1 := by
        filter_upwards [Metric.isOpen_ball.mem_nhds h1] with y hy using h2 y hy
      rw [h4.fderiv_eq]; simp
    refine ⟨by simp only [A, h2 z h1, one_smul], ?_⟩
    rw [hcA, h2 z h1, h3, one_smul]
    ext i; fin_cases i <;> simp
  obtain ⟨g1, g2⟩ := integral_flat_curl hη hA hJ hs
  -- the density in the chart
  let X : R3 → R3 := fun z => mfderiv I 𝓘(ℝ, R3) k (k.symm z) (ξ (k.symm z))
  let G : R3 → ℝ := fun z => cdens (phase 1 η z) * gfield η z (X z)
  have hG : ∀ z, |chartDensity μ k z| * G z =
      ((σ : ℤ) : ℝ) * (cdens (phase 1 η z) * gfield η z (curl A z)) := fun z => by
    have h1 : |chartDensity μ k z| = ((σ : ℤ) : ℝ) * chartDensity μ k z := by
      rw [← hσ z]
      rcases lt_trichotomy (chartDensity μ k z) 0 with h | h | h
      · simp [h, abs_of_neg]
      · simp [h]
      · simp [h, abs_of_pos]
    by_cases hz : nrm z < R
    · rw [(hin z hz).2, hcurl, gfield_smul, h1]; simp only [G, X]; ring
    · have h2 := circleMap_far (k := k) hη hρ hB0 hB hR (x := k.symm z) fun _ => by
        rw [hk.right_inv]; exact not_lt.1 hz
      rw [circleMap_of_mem (hk.symm_mem z), hk.right_inv] at h2
      simp only [G, cdens_eq_zero h2, zero_mul, mul_zero]
  have hFG : ∀ x ∈ k.source, fluxDens ξ k η x = G (k x) := fun x hx => by
    have h1 : ∀ y (_ : y = x), (mfderiv I 𝓘(ℝ, R3) k y (ξ y) : R3) =
        mfderiv I 𝓘(ℝ, R3) k x (ξ x) := by rintro y rfl; rfl
    rw [fluxDens, indicator_of_mem hx, circleMap_of_mem hx]
    simp only [G, X]
    rw [h1 _ (k.left_inv hx)]
  have hkm : AEMeasurable k (ν.restrict k.source) :=
    k.continuousOn.aemeasurable k.open_source.measurableSet
  have hq : Measurable fun z => ENNReal.ofReal |chartDensity μ k z| :=
    (continuous_chartDensity hk hμ).abs.measurable.ennreal_ofReal
  have hmap := map_chart_eq hν hk hx
  have hqG : (fun z => (ENNReal.ofReal |chartDensity μ k z|).toReal • G z) =
      fun z => ((σ : ℤ) : ℝ) * (cdens (phase 1 η z) * gfield η z (curl A z)) := funext fun z => by
    rw [ENNReal.toReal_ofReal (abs_nonneg _), smul_eq_mul, hG]
  have hlt : ∀ᵐ z : R3, ENNReal.ofReal |chartDensity μ k z| < ⊤ :=
    Eventually.of_forall fun z => ENNReal.ofReal_lt_top
  have i1 : Integrable G ((ν.restrict k.source).map k) := by
    rw [hmap, integrable_withDensity_iff_integrable_smul' hq hlt, hqG]
    exact g1.const_mul _
  have i2 : Integrable (fun x => G (k x)) (ν.restrict k.source) :=
    (integrable_map_measure i1.aestronglyMeasurable hkm).1 i1
  have hms := k.open_source.measurableSet
  have e1 : ∀ x, fluxDens ξ k η x = k.source.indicator (fun x => G (k x)) x := fun x => by
    by_cases h : x ∈ k.source
    · rw [indicator_of_mem h, hFG x h]
    · rw [indicator_of_notMem h, fluxDens, indicator_of_notMem h]
  refine ⟨?_, ?_⟩
  · rw [funext e1]; exact IntegrableOn.integrable_indicator i2 hms
  · rw [funext e1, integral_indicator hms, ← integral_map hkm i1.aestronglyMeasurable, hmap,
      integral_withDensity_eq_integral_toReal_smul hq hlt, hqG, integral_const_mul, g2]
    congr 1
    refine setIntegral_congr_ae measurableSet_Ioc ?_
    filter_upwards [ae_mdifferentiableAt_of_piecewise hb] with t h1 ht
    have htI := Ioc_subset_Icc_self ht
    have h2 : nrm (η t) < R := (hρ t htI).trans_lt (by linarith)
    have h3 : ∀ y (_ : y = b t) (v : KhesinCorrected.E3), (α y : KhesinCorrected.E3 →L[ℝ] ℝ) v =
        (α (b t) : KhesinCorrected.E3 →L[ℝ] ℝ) v := by rintro y rfl v; rfl
    rw [(hin _ h2).1, hcoef, deriv_chart hk (h1 htI) (hbk t htI)]
    refine (h3 _ (k.left_inv (hbk t htI)) _).trans ?_
    exact congrArg _ (hk.symm_comp (hbk t htI) (vel b t))

end

end MathlibExt.KhesinClosed
