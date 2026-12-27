import QOU.Transcendental.MathlibExt.KhesinClosed.PolygonMeans.HalfLeGood

/-!
# Means over random polygons: `dbl_symm`

One step towards `mean_rung`; see `PolygonMeans.lean`.

Archimedean step: T1 Markov's inequality
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ProbabilityTheory
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

section

variable {M : Type*} [MetricSpace M] [MeasurableSpace M] [BorelSpace M]

lemma dbl_symm (k : OpenPartialHomeomorph M R3) (R : ℝ) {a e : ℝ → M}
    (ha : ContinuousOn a (Icc 0 1)) (he : ContinuousOn e (Icc 0 1)) :
    dbl k R a e = dbl k R e a := by
  have hc : ∀ {a : ℝ → M}, ContinuousOn a (Icc 0 1) → Measurable fun t => a (cut t) := fun ha =>
    (ha.comp_continuous (by unfold cut; fun_prop) cut_mem).measurable
  have hm : Measurable fun p : ℝ × ℝ => kap k R (a (cut p.1)) (e (cut p.2)) := by
    refine Measurable.comp (g := fun p : M × M => kap k R p.1 p.2) ?_
      (((hc ha).comp measurable_fst).prodMk ((hc he).comp measurable_snd))
    exact measurable_kap k R
  rw [dbl_cut, dbl_cut, lintegral_lintegral_swap hm.aemeasurable]
  exact lintegral_congr fun s => lintegral_congr fun t => kap_symm _ _ _

end

end

end MathlibExt.KhesinClosed
