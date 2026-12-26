import Mathlib.MeasureTheory.Measure.Lebesgue.Complex
import Mathlib.MeasureTheory.Measure.Haar.OfBasis
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar

/-!
# Sets that meet every orbit: `measure_le_of_disjoint_images`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MathlibExt.FundamentalSet`.

Archimedean step: T3 `measure_le_of_disjoint_images`
-/

set_option autoImplicit false

open MeasureTheory Set

namespace MathlibExt.FundamentalSet

/-- **A set with disjoint translates is no larger than a set that meets its orbits.** -/
theorem measure_le_of_disjoint_images {X ι : Type*} [MeasurableSpace X] [Countable ι]
    {μ : MeasureTheory.Measure X} {f : ι → X → X}
    (hf : ∀ i, MeasurableEmbedding (f i)) (hμ : ∀ i A, μ (f i '' A) = μ A) {S F : Set X}
    (hS : MeasurableSet S) (hF : MeasurableSet F) (hc : ∀ x ∈ S, ∃ i, f i x ∈ F)
    (hd : Pairwise fun i j => Disjoint (f i '' S) (f j '' S)) : μ S ≤ μ F := by
  let A : ι → Set X := fun i => S ∩ f i ⁻¹' F
  have hA : ∀ i, MeasurableSet (f i '' A i) := fun i =>
    (hf i).measurableSet_image.2 (hS.inter ((hf i).measurable hF))
  calc μ S ≤ μ (⋃ i, A i) := measure_mono fun x hx => by
        obtain ⟨i, hi⟩ := hc x hx
        exact mem_iUnion.2 ⟨i, hx, hi⟩
    _ ≤ ∑' i, μ (A i) := measure_iUnion_le _
    _ = ∑' i, μ (f i '' A i) := by simp only [hμ]
    _ = μ (⋃ i, f i '' A i) := (measure_iUnion (fun i j hij => (hd hij).mono
        (image_mono inter_subset_left) (image_mono inter_subset_left)) hA).symm
    _ ≤ μ F := measure_mono (iUnion_subset fun i => by rintro _ ⟨x, hx, rfl⟩; exact hx.2)

end MathlibExt.FundamentalSet
