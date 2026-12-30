import QOU.Transcendental.MathlibExt.KhesinClosed.OffPoint.KapFar

/-!
# The mean of the kernel over two families of curves: `lintegral_comp_off_le`

One step towards `mean_dbl_spread`; see `OffPoint.lean`.

Archimedean step: T2 lintegral_comp_off_le
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [MeasurableSpace M] {ν₀ ν : Measure M} {P Q : Type*} {m : M}
variable [BorelSpace M]

omit [MetricSpace M] [BorelSpace M] in
/-- The mean of a function along a map that is spread out over `U`. -/
lemma lintegral_comp_off_le₂ {f : M → M} (hf : Measurable f) {U : Set M} (hU : MeasurableSet U)
    {c : ℝ≥0∞} (hc : ∀ A, MeasurableSet A → A ⊆ U → ν₀ {y | f y ∈ A} ≤ c * ν A) {g : M → ℝ≥0∞}
    (hg : Measurable g) {B : ℝ≥0∞} (hB : ∀ w ∉ U, g w ≤ B) :
    ∫⁻ y, g (f y) ∂ν₀ ≤ c * ∫⁻ y, g y ∂ν + B * ν₀ univ := by
  have h1 : (ν₀.map f).restrict U ≤ c • ν := Measure.le_iff.2 fun A hA => by
    rw [Measure.restrict_apply hA, Measure.map_apply hf (hA.inter hU), Measure.smul_apply,
      smul_eq_mul]
    exact (hc _ (hA.inter hU) inter_subset_right).trans
      (mul_le_mul_right (measure_mono inter_subset_left) _)
  calc ∫⁻ y, g (f y) ∂ν₀ ≤ ∫⁻ y, (U.indicator g (f y) + B) ∂ν₀ := by
        refine lintegral_mono fun y => ?_
        by_cases h : f y ∈ U
        · rw [indicator_of_mem h]; exact le_self_add
        · exact (hB _ h).trans le_add_self
    _ = ∫⁻ y, U.indicator g (f y) ∂ν₀ + B * ν₀ univ := by
        rw [lintegral_add_right _ measurable_const, lintegral_const]
    _ = ∫⁻ y in U, g y ∂(ν₀.map f) + B * ν₀ univ := by
        rw [← lintegral_indicator hU, lintegral_map (hg.indicator hU) hf]
    _ ≤ ∫⁻ y, g y ∂(c • ν) + B * ν₀ univ := by gcongr
    _ = _ := by rw [lintegral_smul_measure, smul_eq_mul]

omit [MetricSpace M] [BorelSpace M] in
/-- The mean of a function along a map that is spread out over `U`. -/
lemma lintegral_comp_off_le {f : M → M} (hf : Measurable f) {U : Set M} (hU : MeasurableSet U)
    {c : ℝ≥0∞} (hc : ∀ A, MeasurableSet A → A ⊆ U → ν {y | f y ∈ A} ≤ c * ν A) {g : M → ℝ≥0∞}
    (hg : Measurable g) {B : ℝ≥0∞} (hB : ∀ w ∉ U, g w ≤ B) :
    ∫⁻ y, g (f y) ∂ν ≤ c * ∫⁻ y, g y ∂ν + B * ν univ :=
  lintegral_comp_off_le₂ hf hU hc hg hB

end

end MathlibExt.KhesinClosed
