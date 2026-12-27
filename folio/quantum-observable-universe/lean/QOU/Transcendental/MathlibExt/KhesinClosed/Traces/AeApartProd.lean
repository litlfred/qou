import QOU.Transcendental.MathlibExt.KhesinClosed.Traces.ApartMidPath

/-!
# Almost all pairs of closed orbits do not meet: `ae_apart_prod`

One step towards `ae_apart_crv`; see `Traces.lean`.

Archimedean step: T2 ae_apart_prod
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M]
  {ν : Measure M} {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M} {μ : ThreeForm I M}
variable [BorelSpace M] [CompactSpace M] [IsFiniteMeasure ν]

omit [ChartedSpace H M] [TopologicalSpace H] in
lemma ae_apart_prod {X Y : M → ℝ → M} (hX : ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun x => X x t)
    (hY : ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun x => Y x t)
    (cX : ∀ x, ContinuousOn (X x) (Icc 0 1)) (cY : ∀ x, ContinuousOn (Y x) (Icc 0 1)) :
    ((∀ᵐ x ∂ν, ∀ᵐ y ∂ν, Apart (X x) (Y y)) → ∀ᵐ p ∂(ν.prod ν), Apart (X p.1) (Y p.2)) ∧
      ((∀ᵐ y ∂ν, ∀ᵐ x ∂ν, Apart (X x) (Y y)) → ∀ᵐ p ∂(ν.prod ν), Apart (X p.1) (Y p.2)) := by
  have hm : MeasurableSet {p : M × M | Apart (X p.1) (Y p.2)} :=
    measurableSet_apart (fun t ht => (hX t ht).comp measurable_fst)
      (fun t ht => (hY t ht).comp measurable_snd) (fun _ => cX _) fun _ => cY _
  have h1 := (Measure.ae_prod_mem_iff_ae_ae_mem hm (μ := ν) (ν := ν)).2
  exact ⟨h1, fun h => h1 ((Measure.ae_ae_comm (p := fun x y => (x, y) ∈
    {p : M × M | Apart (X p.1) (Y p.2)}) hm).2 h)⟩

end

end MathlibExt.KhesinClosed
