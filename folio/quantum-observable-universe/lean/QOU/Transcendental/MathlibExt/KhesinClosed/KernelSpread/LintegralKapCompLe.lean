import QOU.Transcendental.MathlibExt.KhesinClosed.KernelSpread.ExistsKapLe

/-!
# The kernel `1/r²` against a spread measure: `lintegral_kap_comp_le`

One step towards `absGauss_cseg_le`; see `KernelSpread.lean`.

Archimedean step: T2 lintegral_kap_comp_le
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [T2Space M] [ChartedSpace H M] [IsManifold I ∞ M]
  [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν₀ ν : Measure M}

omit [T2Space M] [ChartedSpace H M] [IsManifold I ∞ M] in
/-- The kernel along a map that spreads the start measure `ν₀` onto `ν`. -/
lemma lintegral_kap_comp_le₂ {k : OpenPartialHomeomorph M R3} {R : ℝ} {D c : ℝ≥0∞}
    (hD : ∀ y, ∫⁻ x, kap k R x y ∂ν ≤ D) {f : M → M} (hf : Measurable f)
    (hc : ∀ A, MeasurableSet A → ν₀ {x | f x ∈ A} ≤ c * ν A) (y : M) :
    ∫⁻ x, kap k R (f x) y ∂ν₀ ≤ c * D := by
  have h1 : Measurable fun x => kap k R x y :=
    (measurable_kap k R).comp (measurable_id.prodMk measurable_const)
  have h2 : ν₀.map f ≤ c • ν := Measure.le_iff.2 fun A hA => by
    rw [Measure.map_apply hf hA, Measure.smul_apply, smul_eq_mul]; exact hc A hA
  calc ∫⁻ x, kap k R (f x) y ∂ν₀ = ∫⁻ x, kap k R x y ∂(ν₀.map f) := (lintegral_map h1 hf).symm
    _ ≤ ∫⁻ x, kap k R x y ∂(c • ν) := lintegral_mono' h2 le_rfl
    _ = c * ∫⁻ x, kap k R x y ∂ν := by rw [lintegral_smul_measure, smul_eq_mul]
    _ ≤ _ := mul_le_mul_left' (hD y) _

omit [T2Space M] [ChartedSpace H M] [IsManifold I ∞ M] in
/-- The kernel along a map that spreads the measure. -/
lemma lintegral_kap_comp_le {k : OpenPartialHomeomorph M R3} {R : ℝ} {D c : ℝ≥0∞}
    (hD : ∀ y, ∫⁻ x, kap k R x y ∂ν ≤ D) {f : M → M} (hf : Measurable f)
    (hc : ∀ A, MeasurableSet A → ν {x | f x ∈ A} ≤ c * ν A) (y : M) :
    ∫⁻ x, kap k R (f x) y ∂ν ≤ c * D :=
  lintegral_kap_comp_le₂ hD hf hc y

end

end MathlibExt.KhesinClosed
