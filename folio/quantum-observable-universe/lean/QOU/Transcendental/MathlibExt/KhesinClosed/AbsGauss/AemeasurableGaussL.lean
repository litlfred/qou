import QOU.Transcendental.MathlibExt.KhesinClosed.AbsGauss.AbsGaussEq

/-!
# The absolute Gauss integral of two curves in a ball of a chart: `aemeasurable_gaussL`

One step towards `absGauss_le_kap`; see `AbsGauss.lean`.

Archimedean step: T2 aemeasurable_gaussL
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {M : Type*} [TopologicalSpace M]
variable {k : OpenPartialHomeomorph M R3} {F : M → R3 → ℝ≥0∞}

section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  [ChartedSpace H M]

omit [ChartedSpace H M] in
lemma aemeasurable_gaussL (R : ℝ) {a e : ℝ → M} (ha : ContinuousOn a (Icc 0 1))
    (he : ContinuousOn e (Icc 0 1)) (hek : ∀ t ∈ Icc (0 : ℝ) 1, e t ∈ k.source) :
    AEMeasurable (fun s => gaussL k e (a s) (deriv (fun t => k (a t)) s))
      (volume.restrict (inBall k R a)) := by
  have h1 : AEMeasurable (fun s => k (a s)) (volume.restrict (inBall k R a)) :=
    (k.continuousOn.comp (ha.mono fun s hs => hs.1) fun s hs => hs.2.1).aemeasurable
      (measurableSet_inBall k R ha)
  have h2 : AEMeasurable (fun t => k (e t)) (volume.restrict (Icc (0 : ℝ) 1)) :=
    (k.continuousOn.comp he hek).aemeasurable measurableSet_Icc
  have h3 : AEMeasurable (fun p : ℝ × ℝ => ‖gauss (k (a p.1)) (k (e p.2))
      (deriv (fun t => k (a t)) p.1) (deriv (fun t => k (e t)) p.2)‖ₑ)
      ((volume.restrict (inBall k R a)).prod (volume.restrict (Icc (0 : ℝ) 1))) :=
    (measurable_gauss.comp_aemeasurable ((h1.comp_fst.prodMk h2.comp_snd).prodMk
      (((measurable_deriv _).comp measurable_fst).aemeasurable.prodMk
        ((measurable_deriv _).comp measurable_snd).aemeasurable))).enorm
  exact h3.lintegral_prod_right'

end

end

end MathlibExt.KhesinClosed
