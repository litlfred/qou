import QOU.Transcendental.MathlibExt.KhesinClosed.OffPoint.MeasurableDbl

/-!
# The mean of the kernel over two families of curves: `mean_dbl_of`

One step towards `mean_dbl_spread`; see `OffPoint.lean`.

Archimedean step: T2 mean_dbl_of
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

omit [ChartedSpace H M] [IsManifold I ∞ M] in
/-- The mean of the double integral, from the mean at fixed times. -/
lemma mean_dbl_of₂ [SFinite ν₀] [SFinite ν₁] {a e : M → ℝ → M}
    (ha : Measurable fun z : M × ℝ => a z.1 (cut z.2))
    (he : Measurable fun z : M × ℝ => e z.1 (cut z.2)) {k : OpenPartialHomeomorph M R3} {R : ℝ}
    {C : ℝ≥0∞} (h : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1,
      ∫⁻ x, ∫⁻ y, kap k R (a x s) (e y t) ∂ν₁ ∂ν₀ ≤ C) :
    ∫⁻ z, dbl k R (a z.1) (e z.2) ∂(ν₀.prod ν₁) ≤ C := by
  have hm := measurable_kap4 ha he k R
  simp_rw [dbl_prod ha he]
  rw [lintegral_lintegral_swap hm.aemeasurable]
  have h2 : ∀ w : ℝ × ℝ, ∫⁻ z, kap k R (a z.1 (cut w.1)) (e z.2 (cut w.2)) ∂(ν₀.prod ν₁) ≤ C :=
    fun w => by
      have h3 : Measurable fun z : M × M => kap k R (a z.1 (cut w.1)) (e z.2 (cut w.2)) :=
        hm.comp (measurable_id.prodMk measurable_const)
      rw [lintegral_prod _ h3.aemeasurable]
      exact h _ (cut_mem _) _ (cut_mem _)
  refine (lintegral_mono h2).trans ?_
  rw [lintegral_const, ← univ_prod_univ, Measure.prod_prod]
  simp

omit [ChartedSpace H M] [IsManifold I ∞ M] in
/-- The mean of the double integral, from the mean at fixed times. -/
lemma mean_dbl_of [SFinite ν] {a e : M → ℝ → M}
    (ha : Measurable fun z : M × ℝ => a z.1 (cut z.2))
    (he : Measurable fun z : M × ℝ => e z.1 (cut z.2)) {k : OpenPartialHomeomorph M R3} {R : ℝ}
    {C : ℝ≥0∞} (h : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1,
      ∫⁻ x, ∫⁻ y, kap k R (a x s) (e y t) ∂ν ∂ν ≤ C) :
    ∫⁻ z, dbl k R (a z.1) (e z.2) ∂(ν.prod ν) ≤ C :=
  mean_dbl_of₂ ha he h

end

end MathlibExt.KhesinClosed
