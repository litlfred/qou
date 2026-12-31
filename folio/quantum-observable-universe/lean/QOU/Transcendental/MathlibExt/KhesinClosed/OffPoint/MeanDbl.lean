import QOU.Transcendental.MathlibExt.KhesinClosed.OffPoint.MeanDblOf

/-!
# The mean of the kernel over two families of curves: `mean_dbl`

One step towards `mean_dbl_spread`; see `OffPoint.lean`.

Archimedean step: T2 mean_dbl
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [MeasurableSpace M] {ν₀ ν₁ ν : Measure M} {P Q : Type*} {m : M}
variable [BorelSpace M]
variable [ChartedSpace H M] [IsManifold I ∞ M] {μ : ThreeForm I M}

/-- **The mean of the double integral of the kernel over two families of curves**, with start
measures `ν₀` and `ν₁` spread onto the volume measure `ν`. -/
theorem mean_dbl₂ [IsFiniteMeasure ν₀] [IsFiniteMeasure ν₁]
    (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) {a : P → M → ℝ → M} (ha : Fam2 I ν₀ ν m a)
    {e : Q → M → ℝ → M} (he : Off2 ν₁ ν m e)
    (hem : ∀ q, ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun y => e q y t)
    (ham : ∀ p, Measurable fun z : M × ℝ => a p z.1 (cut z.2))
    (hec : ∀ q, Measurable fun z : M × ℝ => e q z.1 (cut z.2))
    {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (R : ℝ) :
    ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ p q, ∫⁻ z, dbl k R (a p z.1) (e q z.2) ∂(ν₀.prod ν₁) ≤ C := by
  obtain ⟨C, hC, h1⟩ := mean_kap₂ hI hμ hν ha he hem hk R
  exact ⟨C, hC, fun p q => mean_dbl_of₂ (ham p) (hec q) (h1 p q)⟩

/-- **The mean of the double integral of the kernel over two families of curves.** -/
theorem mean_dbl [IsFiniteMeasure ν] (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) {a : P → M → ℝ → M} (ha : Fam I ν m a)
    {e : Q → M → ℝ → M} (he : Off ν m e) (hem : ∀ q, ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun y => e q y
        t)
    (ham : ∀ p, Measurable fun z : M × ℝ => a p z.1 (cut z.2))
    (hec : ∀ q, Measurable fun z : M × ℝ => e q z.1 (cut z.2))
    {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (R : ℝ) :
    ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ p q, ∫⁻ z, dbl k R (a p z.1) (e q z.2) ∂(ν.prod ν) ≤ C := by
  obtain ⟨C, hC, h1⟩ := mean_kap hI hμ hν ha he hem hk R
  exact ⟨C, hC, fun p q => mean_dbl_of (ham p) (hec q) (h1 p q)⟩

end

end MathlibExt.KhesinClosed
