import QOU.Transcendental.MathlibExt.ProductDomination.LintegralProdFinEq

/-!
# Domination of product measures, step 2 of 3: `lintegral_prod_eq`

The overview is in `QOU.Transcendental.MathlibExt.ProductDomination`.

Archimedean step: T3 `ProductDomination.lintegral_prod_eq`
-/

namespace MathlibExt.ProductDomination

open Set MeasureTheory Measure
open scoped ENNReal

variable {W : Type*} [Fintype W] {X : Type*} [MeasurableSpace X] {l : Measure X} [SigmaFinite l]

/-- Tonelli's theorem for a product of functions. -/
theorem lintegral_prod_eq {f : W → X → ℝ≥0∞} (hf : ∀ i, Measurable (f i)) :
    ∫⁻ x, ∏ i, f i (x i) ∂(Measure.pi fun _ => l) = ∏ i, ∫⁻ x, f i x ∂l := by
  let e := (Fintype.equivFin W).symm
  have h := measurePreserving_piCongrLeft (fun _ : W => l) e
  rw [← h.lintegral_comp (measurable_prod_apply hf),
    ← e.prod_comp, ← lintegral_prod_fin_eq _ fun i => hf (e i)]
  refine lintegral_congr fun x => ?_
  rw [← e.prod_comp]
  refine Finset.prod_congr rfl fun i _ => congrArg _ ?_
  exact Equiv.piCongrLeft_apply_apply (fun _ : W => X) e x i

end MathlibExt.ProductDomination
