import QOU.Transcendental.MathlibExt.FrameIntegral

/-!
# Domination of product measures, step 1 of 3: `lintegral_prod_fin_eq`

The overview is in `QOU.Transcendental.MathlibExt.ProductDomination`.

Archimedean step: T3 `ProductDomination.lintegral_prod_fin_eq`
-/

namespace MathlibExt.ProductDomination

open Set MeasureTheory Measure
open scoped ENNReal

variable {W : Type*} [Fintype W] {X : Type*} [MeasurableSpace X] {l : Measure X} [SigmaFinite l]

theorem lintegral_prod_fin_eq (k : ℕ) {f : Fin k → X → ℝ≥0∞} (hf : ∀ i, Measurable (f i)) :
    ∫⁻ x, ∏ i, f i (x i) ∂(Measure.pi fun _ => l) = ∏ i, ∫⁻ x, f i x ∂l := by
  induction k with
  | zero =>
    simp only [Finset.univ_eq_empty, Finset.prod_empty]
    rw [lintegral_one, pi_of_empty, measure_univ]
  | succ k ih =>
    rw [FrameIntegral.lintegral_snoc l k (measurable_prod_apply hf),
      Fin.prod_univ_castSucc, ← ih fun i => hf i.castSucc, ← lintegral_mul_const _
        (measurable_prod_apply (f := fun i : Fin k => f i.castSucc) fun i => hf i.castSucc)]
    refine lintegral_congr fun w => ?_
    rw [← lintegral_const_mul _ (hf _)]
    refine lintegral_congr fun x => ?_
    simp only [Fin.prod_univ_castSucc, Fin.snoc_castSucc, Fin.snoc_last]

end MathlibExt.ProductDomination
