import QOU.Transcendental.MathlibExt.KhesinClosed.CellMean.ClosedCurveChart

/-!
# The mean linking number with a small loop: `mean_unit_time`

One step towards `cell_mean`; see `CellMean.lean`.

Archimedean step: T2 mean_unit_time
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [CompactSpace M]
  [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M} [IsFiniteMeasure ν]
  {ξ : Field I M} {g : ℝ → M → M}

/-- The mean of the average over a unit of time. -/
lemma mean_unit_time (h : IsFieldOn I μ ξ) (hν : IsVolumeMeasure μ ν) (hg : IsFlow ξ g)
    {f : M → ℝ} (hf : Integrable f ν) : Integrable (fun y => ∫ s in (0 : ℝ)..1, f (g s y)) ν ∧
      ∫ y, (∫ s in (0 : ℝ)..1, f (g s y)) ∂ν = ∫ x, f x ∂ν := by
  have pr := flow_pres h hν hg
  let G : MFlow ν := ⟨g, (continuous_flow_manifold h hν hg).measurable, flow_add_manifold h hg,
    hg.zero, pr⟩
  have h1 := integrable_avg G hf one_pos
  have e : avg G 1 f = fun y => ∫ s in (0 : ℝ)..1, f (g s y) := funext fun y => by
    rw [avg, inv_one, one_mul]
  rw [e] at h1
  refine ⟨h1, ?_⟩
  have h2 : Integrable (Function.uncurry fun (y : M) (s : ℝ) => f (g s y))
      (ν.prod (volume.restrict (Ioc 0 1))) := by
    refine ⟨aesm_flow G hf.1 1, ?_⟩
    have h3 := lintegral_flow G hf.1 (Ioc 0 1)
    refine ((lintegral_prod _ (aesm_flow G hf.1 1).enorm).trans h3).trans_lt ?_
    rw [Real.volume_Ioc]
    exact ENNReal.mul_lt_top ENNReal.ofReal_lt_top hf.2
  simp only [intervalIntegral.integral_of_le zero_le_one]
  rw [integral_integral_swap h2]
  have h4 : ∀ s, ∫ y, f (g s y) ∂ν = ∫ x, f x ∂ν := fun s => by
    have := integral_map (pr s).measurable.aemeasurable (f := f) (by rw [(pr s).map_eq]; exact hf.1)
    rw [(pr s).map_eq] at this; exact this.symm
  simp only [h4]
  simp

end

end MathlibExt.KhesinClosed
