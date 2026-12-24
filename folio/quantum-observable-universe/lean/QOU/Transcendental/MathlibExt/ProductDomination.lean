import QOU.Transcendental.MathlibExt.ProductDomination.LintegralProdEq

/-!
# Domination of product measures

Let `T_i : Ω_i → X` be measurable maps on finitely many measure spaces.  If the integral of each
measurable function of `T_i` is at most the integral on `X` of the function with a density, then the
same holds for the functions of all the `T_i` on the product space, with the product of the
densities.

* `ProductDomination.lintegral_prod_eq`: Tonelli's theorem for a product of functions.
* `ProductDomination.pi_mono`: the product measure is monotone.
* `ProductDomination.lintegral_le`: the domination.

Archimedean step: T1 `ProductDomination.lintegral_le`
-/

namespace MathlibExt.ProductDomination

open Set MeasureTheory Measure
open scoped ENNReal

variable {W : Type*} [Fintype W] {X : Type*} [MeasurableSpace X] {l : Measure X} [SigmaFinite l]

/-- **Domination of the integral on a product space.** -/
theorem lintegral_le {Ω : W → Type*} [∀ i, MeasurableSpace (Ω i)] {ν : ∀ i, Measure (Ω i)}
    [∀ i, SigmaFinite (ν i)] {T : ∀ i, Ω i → X} (hT : ∀ i, Measurable (T i))
    {f : W → X → ℝ≥0∞} (hf : ∀ i, Measurable (f i)) (hf' : ∀ i x, f i x ≠ ⊤)
    (h : ∀ i, ∀ F : X → ℝ≥0∞, Measurable F → ∫⁻ ω, F (T i ω) ∂(ν i) ≤ ∫⁻ x, f i x * F x ∂l)
    {F : (W → X) → ℝ≥0∞} (hF : Measurable F) :
    ∫⁻ ω, F (fun i => T i (ω i)) ∂(Measure.pi ν) ≤
      ∫⁻ x, (∏ i, f i (x i)) * F x ∂(Measure.pi fun _ => l) := by
  have h₁ (i : W) : (ν i).map (T i) ≤ l.withDensity (f i) := Measure.le_iff.2 fun s hs => by
    have h₂ := h i (s.indicator 1) (measurable_one.indicator hs)
    rw [← lintegral_map (measurable_one.indicator hs) (hT i), lintegral_indicator_one hs] at h₂
    rw [withDensity_apply _ hs, ← lintegral_indicator hs]
    refine h₂.trans_eq (lintegral_congr fun x => ?_)
    by_cases hx : x ∈ s
    · rw [indicator_of_mem hx, indicator_of_mem hx, Pi.one_apply, mul_one]
    · rw [indicator_of_notMem hx, indicator_of_notMem hx, mul_zero]
  have (i : W) : SigmaFinite (l.withDensity (f i)) :=
    SigmaFinite.withDensity_of_ne_top' (hf' i)
  have (i : W) : SigmaFinite ((ν i).map (T i)) := sigmaFinite_of_le _ (h₁ i)
  have h₂ : Measurable fun (ω : ∀ i, Ω i) i => T i (ω i) :=
    measurable_pi_iff.2 fun i => (hT i).comp (measurable_pi_apply i)
  have h₃ : Measure.pi (fun i => (ν i).map (T i)) ≤ Measure.pi fun i => l.withDensity (f i) := by
    have h₄ : OuterMeasure.pi (fun i => ((ν i).map (T i)).toOuterMeasure) ≤
        OuterMeasure.pi fun i => (l.withDensity (f i)).toOuterMeasure :=
      OuterMeasure.le_pi.2 fun s _ => (OuterMeasure.pi_pi_le _ s).trans
        (Finset.prod_le_prod' fun i _ => h₁ i (s i))
    refine Measure.le_iff.2 fun s hs => ?_
    rw [Measure.pi, Measure.pi, toMeasure_apply _ _ hs, toMeasure_apply _ _ hs]
    exact h₄ s
  have h₄ : Measure.pi (fun i => l.withDensity (f i)) =
      (Measure.pi fun _ => l).withDensity fun x => ∏ i, f i (x i) := by
    refine pi_eq fun s hs => ?_
    have h (i : W) : l.withDensity (f i) (s i) = ∫⁻ x, (s i).indicator (f i) x ∂l := by
      rw [withDensity_apply _ (hs i), lintegral_indicator (hs i)]
    rw [withDensity_apply _ (.univ_pi hs), ← lintegral_indicator (.univ_pi hs)]
    simp only [h]
    rw [← lintegral_prod_eq fun i => (hf i).indicator (hs i)]
    refine lintegral_congr fun x => ?_
    by_cases hx : x ∈ Set.pi univ s
    · rw [indicator_of_mem hx]
      exact Finset.prod_congr rfl fun i _ => (indicator_of_mem (hx i (mem_univ i)) _).symm
    · rw [indicator_of_notMem hx]
      obtain ⟨i, hi⟩ := not_forall.1 fun h => hx fun i _ => h i
      exact (Finset.prod_eq_zero (Finset.mem_univ i) (indicator_of_notMem hi _)).symm
  rw [← lintegral_map hF h₂, pi_map_pi fun i => (hT i).aemeasurable]
  refine (lintegral_mono' h₃ le_rfl).trans ?_
  rw [h₄, lintegral_withDensity_eq_lintegral_mul _
    (measurable_prod_apply hf) hF]
  rfl

end MathlibExt.ProductDomination
