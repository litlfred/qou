import QOU.Transcendental.MathlibExt.KhesinClosed.ErrorMean.ExistsLinkFun

/-!
# The mean of the error: `ae_prod_bound`

One step towards `error_mean`; see `ErrorMean.lean`.

Archimedean step: T2 ae_prod_bound
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M] [BorelSpace M]
  {ν : Measure M} {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M} {μ : ThreeForm I M}
  [CompactSpace M] [IsManifold I ∞ M] [SimplyConnectedSpace M]
variable [IsFiniteMeasure ν]

/-- A bound for two families, for almost all pairs. -/
lemma ae_prod_bound (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) {X Y : M → ℝ → M}
    (hX : ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun z => X z t)
    (hY : ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun z => Y z t)
    (lX : ∀ z, IsLoop I (X z)) (lY : ∀ z, IsLoop I (Y z)) {F : M × M → ℝ≥0∞} (hF : Measurable F)
    (h : ∀ᵐ y ∂ν, ∀ᵐ x ∂ν, ∀ n : ℤ, Link μ (X x) (Y y) n → ENNReal.ofReal |(n : ℝ)| ≤ F (x, y)) :
    ∀ᵐ p ∂(ν.prod ν), ∀ n : ℤ, Link μ (X p.1) (Y p.2) n → ENNReal.ofReal |(n : ℝ)| ≤ F p := by
  let S : Set (M × M) := {p | ∀ n : ℤ, Link μ (X p.1) (Y p.2) n → ENNReal.ofReal |(n : ℝ)| ≤ F p}
  have hS : MeasurableSet S := by
    have h1 : S = ⋂ n : ℤ, {p : M × M | Link μ (X p.1) (Y p.2) n}ᶜ ∪
        {p | ENNReal.ofReal |(n : ℝ)| ≤ F p} := by
      ext p
      simp only [S, mem_setOf_eq, mem_iInter, mem_union, mem_compl_iff]
      exact forall_congr' fun n => imp_iff_not_or
    rw [h1]
    refine MeasurableSet.iInter fun n => (measurableSet_link hI hμ (X := fun p : M × M => X p.1)
      (Y := fun p : M × M => Y p.2) (fun t ht => (hX t ht).comp measurable_fst)
        (fun t ht => (hY t ht).comp measurable_snd) (fun _ => lX _) (fun _ => lY _) n).compl.union
          (measurableSet_le measurable_const hF)
  exact (Measure.ae_prod_mem_iff_ae_ae_mem hS).2
    ((Measure.ae_ae_comm (p := fun x y => (x, y) ∈ S) hS).2 h)

end

end MathlibExt.KhesinClosed
