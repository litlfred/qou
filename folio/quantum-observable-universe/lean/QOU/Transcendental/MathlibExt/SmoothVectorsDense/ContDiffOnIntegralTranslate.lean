import QOU.Transcendental.MathlibExt.SmoothVectorsDense.IntegrableOnOrbit

/-!
# The smooth vectors of a representation are dense, step 3 of 6: `contDiffOn_integral_translate`

The overview is in `QOU.Transcendental.MathlibExt.SmoothVectorsDense`.

Archimedean step: T3 `SmoothVectors.contDiffOn_integral_translate`
-/

namespace MathlibExt.SmoothVectors

open Set Function MeasureTheory
open scoped ContDiff Topology Convolution

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [NormedSpace ℝ H] {π : Aˣ →* (H →L[ℝ] H)} [MeasurableSpace A] [BorelSpace A]

variable {l : Measure Aˣ} {f : A → ℝ} {K : Set A}

/-- The mean of the orbit with a translated weight is a smooth function of the translation. -/
theorem contDiffOn_integral_translate [FiniteDimensional ℝ A] [CompleteSpace H]
    [IsFiniteMeasureOnCompacts l]
    (hπ : ∀ v, Continuous fun g => π g v) (v : H) (hf : ContDiff ℝ ∞ f) (hK : IsCompact K)
    (hKu : K ⊆ {x | IsUnit x}) (hfK : ∀ x, x ∉ K → f x = 0) :
    ContDiffOn ℝ ∞ (fun y : A => ∫ w : Aˣ, f (Ring.inverse y * w) • π w v ∂l) {x | IsUnit x} := by
  have : ProperSpace A := FiniteDimensional.proper_real A
  intro y₀ hy₀
  refine ContDiffAt.contDiffWithinAt ?_
  obtain ⟨r, hr, hr'⟩ := Metric.nhds_basis_closedBall.mem_iff.1 ((isOpen_isUnit A).mem_nhds hy₀)
  let C : Set A := (fun z : A × A => z.1 * z.2) '' (Metric.closedBall y₀ r ×ˢ K)
  have hC : IsCompact C := ((isCompact_closedBall y₀ r).prod hK).image continuous_mul
  have hCu : C ⊆ {x | IsUnit x} := by
    rintro _ ⟨z, hz, rfl⟩
    exact (hr' hz.1).mul (hKu hz.2)
  have hzero {y w : A} (hy : y ∈ Metric.ball y₀ r) (hw : w ∉ C) : f (Ring.inverse y * w) = 0 := by
    refine hfK _ fun h => hw ⟨(y, _), ⟨Metric.ball_subset_closedBall hy, h⟩, ?_⟩
    exact Ring.mul_inverse_cancel_left y w (hr' (Metric.ball_subset_closedBall hy))
  let u : A → H := C.indicator (orbit π v)
  have hu : LocallyIntegrable u (l.map ((↑) : Aˣ → A)) :=
    ((integrable_indicator_iff hC.measurableSet).2 (integrableOn_orbit hπ v hC hCu)).locallyIntegrable
  let g : A → A → ℝ := fun y t => f (Ring.inverse y * -t)
  have hg : ContDiffOn ℝ ∞ (↿g) (Metric.ball y₀ r ×ˢ univ) := by
    have h₁ : ContDiffOn ℝ ∞ (fun z : A × A => Ring.inverse z.1) (Metric.ball y₀ r ×ˢ univ) := by
      rintro ⟨y, t⟩ ⟨hy, -⟩
      obtain ⟨k, hk⟩ := hr' (Metric.ball_subset_closedBall hy)
      have h₂ : ContDiffAt ℝ ∞ Ring.inverse y := by
        rw [← show (k : A) = y from hk]
        exact contDiffAt_ringInverse ℝ k
      exact (h₂.comp (y, t) contDiffAt_fst).contDiffWithinAt
    exact hf.comp_contDiffOn (h₁.mul contDiff_snd.neg.contDiffOn)
  have h := contDiffOn_convolution_right_with_param (n := ⊤)
    (ContinuousLinearMap.lsmul ℝ ℝ : ℝ →L[ℝ] H →L[ℝ] H).flip Metric.isOpen_ball
    (hC.neg) (fun y t hy ht => hzero hy (by rwa [mem_neg] at ht)) hu hg
  have h₂ : ContDiffOn ℝ ∞ (fun y : A => (u ⋆[(ContinuousLinearMap.lsmul ℝ ℝ :
      ℝ →L[ℝ] H →L[ℝ] H).flip, l.map ((↑) : Aˣ → A)] g y) 0) (Metric.ball y₀ r) :=
    h.comp (f := fun y : A => (y, (0 : A))) (contDiff_id.prodMk contDiff_const).contDiffOn
      fun y hy => ⟨hy, mem_univ _⟩
  refine (h₂.contDiffAt (Metric.ball_mem_nhds y₀ hr)).congr_of_eventuallyEq ?_
  filter_upwards [Metric.ball_mem_nhds y₀ hr] with y hy
  rw [convolution_def, ((Units.isOpenEmbedding_val (R := A)).measurableEmbedding).integral_map]
  refine integral_congr_ae (Filter.Eventually.of_forall fun w => ?_)
  change f (Ring.inverse y * w) • π w v = f (Ring.inverse y * -(0 - w)) • C.indicator (orbit π v) w
  rw [zero_sub, neg_neg]
  by_cases hw : (w : A) ∈ C
  · rw [indicator_of_mem hw, orbit_coe]
  · rw [hzero hy hw, zero_smul, zero_smul]

end MathlibExt.SmoothVectors
