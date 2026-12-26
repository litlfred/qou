import Mathlib.MeasureTheory.Function.Jacobian
import QOU.Transcendental.FluidDynamics.TripleLinking.AreaCount.ExistsInjPartition

/-!
# The area formula with an integer multiplicity: `exists_multiplicity`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.AreaCount`.

Archimedean step: T2 `exists_multiplicity`

-- Ref: H. Federer, *Geometric measure theory*, 3.2.3.
-/

set_option autoImplicit false

open MeasureTheory Set Function
open scoped NNReal ENNReal

namespace QOU.TripleLinking

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]
  (μ : Measure E) [μ.IsAddHaarMeasure]

/-- **The area formula with multiplicity.** -/
theorem exists_multiplicity {Φ : E → E} {Φ' : E → E →L[ℝ] E} {s : Set E} (hs : MeasurableSet s) (hd : ∀ x ∈ s, HasFDerivWithinAt Φ (Φ' x) s x)
    (hdet : ∀ x ∈ s, (Φ' x).det ≠ 0) (hint : IntegrableOn (fun x => |(Φ' x).det|) s μ) :
    ∃ N : E → ℕ, Integrable (fun y => (N y : ℝ)) μ ∧
      ∀ K : E → ℝ, Measurable K → ∫ x in s, |(Φ' x).det| * K (Φ x) ∂μ = ∫ y, (N y : ℝ) * K y ∂μ := by
  obtain ⟨t, ht, hm, hc, hi⟩ := exists_inj_partition hd hdet
  have mst : ∀ n, MeasurableSet (s ∩ t n) := fun n => hs.inter (hm n)
  have dst : ∀ n, ∀ x ∈ s ∩ t n, HasFDerivWithinAt Φ (Φ' x) (s ∩ t n) x := fun n x hx => (hd x hx.1).mono inter_subset_left
  have mim : ∀ n, MeasurableSet (Φ '' (s ∩ t n)) := fun n => measurable_image_of_fderivWithin (mst n) (dst n) (hi n)
  have us : s = ⋃ n, s ∩ t n := by rw [← inter_iUnion]; exact (inter_eq_left.2 hc).symm
  have pd : Pairwise (Disjoint on fun n => s ∩ t n) := fun i j hij => (ht hij).mono inter_subset_right inter_subset_right
  let M : E → ℝ≥0∞ := fun y => ∑' n, (Φ '' (s ∩ t n)).indicator 1 y
  have mM : Measurable M := Measurable.ennreal_tsum fun n => measurable_one.indicator (mim n)
  have key : ∀ g : E → ℝ≥0∞, Measurable g → ∫⁻ x in s, ENNReal.ofReal |(Φ' x).det| * g (Φ x) ∂μ = ∫⁻ y, M y * g y ∂μ := fun g hg => by
    calc _ = ∑' n, ∫⁻ x in s ∩ t n, ENNReal.ofReal |(Φ' x).det| * g (Φ x) ∂μ := by
          conv_lhs => rw [us]
          exact lintegral_iUnion mst pd _
      _ = ∑' n, ∫⁻ y in Φ '' (s ∩ t n), g y ∂μ := by
          congr 1; ext n; exact (lintegral_image_eq_lintegral_abs_det_fderiv_mul μ (mst n) (dst n) (hi n) g).symm
      _ = ∑' n, ∫⁻ y, (Φ '' (s ∩ t n)).indicator 1 y * g y ∂μ := by
          congr 1; ext n; rw [← lintegral_indicator (mim n)]
          refine lintegral_congr fun y => ?_
          by_cases hy : y ∈ Φ '' (s ∩ t n) <;> simp [hy]
      _ = ∫⁻ y, ∑' n, (Φ '' (s ∩ t n)).indicator 1 y * g y ∂μ :=
          (lintegral_tsum fun n => ((measurable_one.indicator (mim n)).mul hg).aemeasurable).symm
      _ = _ := lintegral_congr fun y => ENNReal.tsum_mul_right
  have fin : ∫⁻ y, M y ∂μ ≠ ∞ := by
    have := key 1 measurable_one
    simp only [Pi.one_apply, mul_one] at this
    rw [← this]
    have h2 := hint.2
    simp only [HasFiniteIntegral, Real.enorm_eq_ofReal_abs, abs_abs] at h2
    exact h2.ne
  have nat : ∀ y, M y ≠ ∞ → ∃ n : ℕ, M y = n := fun y hy => by
    have hf : {n | y ∈ Φ '' (s ∩ t n)}.Finite := by
      by_contra hinf
      refine hy ?_
      have : (fun n => (Φ '' (s ∩ t n)).indicator (1 : E → ℝ≥0∞) y) = indicator {n | y ∈ Φ '' (s ∩ t n)} 1 := by
        ext n; by_cases h : y ∈ Φ '' (s ∩ t n)
        · rw [indicator_of_mem h, indicator_of_mem (by exact h)]; rfl
        · rw [indicator_of_notMem h, indicator_of_notMem (by exact h)]
      show ∑' n, _ = _
      rw [this, ← tsum_subtype]
      haveI := Set.infinite_coe_iff.2 hinf
      exact ENNReal.tsum_const_eq_top_of_ne_zero one_ne_zero
    refine ⟨hf.toFinset.card, ?_⟩
    show ∑' n, _ = _
    rw [tsum_eq_sum (s := hf.toFinset) fun n hn => by
      rw [indicator_of_notMem]; simpa using hn, Finset.sum_congr rfl fun n hn => by
      rw [indicator_of_mem (by simpa using hn)]]
    simp
  have aefin : ∀ᵐ y ∂μ, M y ≠ ∞ := (ae_lt_top mM fin).mono fun y h => h.ne
  let N : E → ℕ := fun y => ⌊(M y).toReal⌋₊
  have hN : ∀ᵐ y ∂μ, (N y : ℝ) = (M y).toReal := aefin.mono fun y h => by
    obtain ⟨n, hn⟩ := nat y h
    simp [N, hn]
  refine ⟨N, (integrable_toReal_of_lintegral_ne_top mM.aemeasurable fin).congr (hN.mono fun y h => h.symm), fun K hK => ?_⟩
  have aΦ : AEMeasurable Φ (μ.restrict s) := (show ContinuousOn Φ s from fun x hx => (hd x hx).continuousWithinAt).aemeasurable hs
  have ad := aemeasurable_ofReal_abs_det_fderivWithin μ hs hd
  have aΦ' : AEMeasurable Φ ((μ.restrict s).withDensity fun x => ENNReal.ofReal |(Φ' x).det|) := aΦ.mono_ac (withDensity_absolutelyContinuous _ _)
  have hmap : ((μ.restrict s).withDensity fun x => ENNReal.ofReal |(Φ' x).det|).map Φ = μ.withDensity M := by
    ext B hB
    rw [← lintegral_indicator_one hB, lintegral_map' (measurable_one.indicator hB).aemeasurable aΦ',
      lintegral_withDensity_eq_lintegral_mul₀ (g := fun a => B.indicator 1 (Φ a)) ad ((measurable_one.indicator hB).comp_aemeasurable aΦ), withDensity_apply _ hB,
      ← lintegral_indicator hB]
    refine (key _ (measurable_one.indicator hB)).trans (lintegral_congr fun y => ?_)
    by_cases hy : y ∈ B <;> simp [hy]
  have e := integral_map (f := K) aΦ' hK.aestronglyMeasurable
  rw [hmap, integral_withDensity_eq_integral_toReal_smul₀ mM.aemeasurable (aefin.mono fun y h => h.lt_top),
    integral_withDensity_eq_integral_toReal_smul₀ ad (Filter.Eventually.of_forall fun _ => ENNReal.ofReal_lt_top)] at e
  simp only [ENNReal.toReal_ofReal (abs_nonneg _), smul_eq_mul] at e
  rw [← e]
  exact integral_congr_ae (hN.mono fun y h => by simp only [h])

end QOU.TripleLinking
