import QOU.Transcendental.MathlibExt.HomogeneousRepresentation.MeanFunMulOfSmulEq

/-!
# The representation of a group on `Lᵖ` of a homogeneous space, step 13 of 19: `contDiffOn_meanFun`

The overview is in `QOU.Transcendental.MathlibExt.HomogeneousRepresentation`.

Archimedean step: T3 `HomogeneousRepresentation.contDiffOn_meanFun`
-/

set_option autoImplicit false

namespace MathlibExt.HomogeneousRepresentation

open MeasureTheory Set Function
open scoped ENNReal ContDiff Topology Convolution

variable {A Y E : Type*} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A]
variable [CompleteSpace A] [MeasurableSpace A] [BorelSpace A]
variable [TopologicalSpace Y] [MeasurableSpace Y] [BorelSpace Y] [SecondCountableTopology Y]
variable [MulAction Aˣ Y] [ContinuousSMul Aˣ Y] {ν : Measure Y} [SMulInvariantMeasure Aˣ Y ν]
variable [NormedAddCommGroup E] [NormedSpace ℝ E] {l : Measure Aˣ}

/-- **The mean of the translates is a smooth function.** -/
theorem contDiffOn_meanFun [CompleteSpace E] [IsFiniteMeasure ν] [l.IsMulLeftInvariant]
    [IsFiniteMeasureOnCompacts l] {y₀ : Y} (hy : ∀ U ∈ 𝓝 (1 : Aˣ), ν ((· • y₀) '' U) ≠ 0)
    {f : A → ℝ} (hf : ContDiff ℝ ∞ f) {K : Set A} (hK : IsCompact K) (hKu : K ⊆ {x | IsUnit x})
    (hfK : ∀ x, x ∉ K → f x = 0) {F : Y → E} (hF : StronglyMeasurable F) (hFi : Integrable F ν) :
    ContDiffOn ℝ ∞ (meanFun l f F y₀) {x | IsUnit x} := by
  have : ProperSpace A := FiniteDimensional.proper_real A
  have hemb := Units.isOpenEmbedding_val (R := A)
  have : LocallyCompactSpace Aˣ := hemb.locallyCompactSpace
  have : SecondCountableTopology Aˣ := hemb.isEmbedding.secondCountableTopology
  have hm := (Units.isOpenEmbedding_val (R := A)).measurableEmbedding
  intro a₀ ha₀
  refine ContDiffAt.contDiffWithinAt ?_
  obtain ⟨r, hr, hr'⟩ := Metric.nhds_basis_closedBall.mem_iff.1
    ((Units.isOpen (R := A)).mem_nhds ha₀)
  let C : Set A := (fun z : A × A => Ring.inverse z.1 * z.2) '' (Metric.closedBall a₀ r ×ˢ K)
  have hC : IsCompact C := by
    refine ((isCompact_closedBall a₀ r).prod hK).image_of_continuousOn ?_
    refine ContinuousOn.mul (fun z hz => ?_) continuousOn_snd
    obtain ⟨k, hk⟩ := hr' hz.1
    refine ContinuousAt.continuousWithinAt
      (ContinuousAt.comp (g := Ring.inverse) (f := Prod.fst) ?_ continuousAt_fst)
    rw [← show (k : A) = z.1 from hk]
    exact NormedRing.inverse_continuousAt k
  have hCu : C ⊆ range ((↑) : Aˣ → A) := by
    rintro _ ⟨z, hz, rfl⟩
    exact (hr' hz.1).ringInverse.mul (hKu hz.2)
  have hzero {a h : A} (ha : a ∈ Metric.ball a₀ r) (hh : h ∉ C) : f (a * h) = 0 := by
    refine hfK _ fun h' => hh ⟨(a, _), ⟨Metric.ball_subset_closedBall ha, h'⟩, ?_⟩
    exact Ring.inverse_mul_cancel_left a h (hr' (Metric.ball_subset_closedBall ha))
  let u : A → E := C.indicator (extend ((↑) : Aˣ → A) (fun h => F (h⁻¹ • y₀)) 0)
  have hext (h : Aˣ) : extend ((↑) : Aˣ → A) (fun h => F (h⁻¹ • y₀)) 0 (h : A) = F (h⁻¹ • y₀) :=
    Units.val_injective.extend_apply (fun h : Aˣ => F (h⁻¹ • y₀)) 0 h
  have hu : LocallyIntegrable u (l.map ((↑) : Aˣ → A)) := by
    refine ((integrable_indicator_iff hC.measurableSet).2 ?_).locallyIntegrable
    rw [hm.integrableOn_map_iff]
    refine (integrableOn_orbit (l := l) hy (hemb.isInducing.isCompact_preimage' hC hCu) hF hFi).congr
      (Filter.Eventually.of_forall fun h => ?_)
    exact (hext h).symm
  let g : A → A → ℝ := fun a t => f (a * -t)
  have hg : ContDiffOn ℝ ∞ (↿g) (Metric.ball a₀ r ×ˢ univ) :=
    (hf.comp (contDiff_fst.mul contDiff_snd.neg)).contDiffOn
  have h := contDiffOn_convolution_right_with_param (n := ⊤)
    (ContinuousLinearMap.lsmul ℝ ℝ : ℝ →L[ℝ] E →L[ℝ] E).flip Metric.isOpen_ball
    (hC.neg) (fun a t ha ht => hzero ha (by rwa [mem_neg] at ht)) hu hg
  have h₂ : ContDiffOn ℝ ∞ (fun a : A => (u ⋆[(ContinuousLinearMap.lsmul ℝ ℝ :
      ℝ →L[ℝ] E →L[ℝ] E).flip, l.map ((↑) : Aˣ → A)] g a) 0) (Metric.ball a₀ r) :=
    h.comp (f := fun a : A => (a, (0 : A))) (contDiff_id.prodMk contDiff_const).contDiffOn
      fun a ha => ⟨ha, mem_univ _⟩
  refine (h₂.contDiffAt (Metric.ball_mem_nhds a₀ hr)).congr_of_eventuallyEq ?_
  filter_upwards [Metric.ball_mem_nhds a₀ hr] with a ha
  rw [convolution_def, hm.integral_map]
  refine integral_congr_ae (Filter.Eventually.of_forall fun h => ?_)
  change f (a * h) • F (h⁻¹ • y₀) = f (a * -(0 - h)) • u h
  rw [zero_sub, neg_neg]
  by_cases hh : (h : A) ∈ C
  · exact congrArg _ ((indicator_of_mem hh _).trans (hext h)).symm
  · rw [hzero ha hh, zero_smul, zero_smul]

end MathlibExt.HomogeneousRepresentation
