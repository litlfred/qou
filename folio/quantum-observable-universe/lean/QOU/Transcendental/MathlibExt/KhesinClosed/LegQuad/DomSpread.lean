import QOU.Transcendental.MathlibExt.KhesinClosed.LegQuad.LegQuadLe

/-!
# Linking numbers with the quadrilaterals of the end loops: `dom_spread`

One step towards `leg_quad`; see `LegQuad.lean`.

Archimedean step: T2 dom_spread
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [MeasurableSpace M]
  [BorelSpace M] {ν : Measure M} {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M}
  {μ : ThreeForm I M}
variable [CompactSpace M] (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
  (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) (hk : SmoothChart I k) (hρ : Legs I ν k ρ)

include hI hμ hν hk in
/-- The double integral of the kernel, for curves that are spread out over the manifold. -/
lemma dom_spread [IsFiniteMeasure ν] (R : ℝ) {P Q : Type*} {s : P → M → ℝ → M} {e : Q → M → ℝ → M}
    (h1 : ∀ p x, ContinuousOn (s p x) (Icc 0 1))
    (h2 : ∀ p, ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun x => s p x t) {c : ℝ≥0∞} (hc : c ≠ ⊤)
    (h3 : ∀ p, ∀ t ∈ Icc (0 : ℝ) 1, ∀ A, MeasurableSet A → ν {x | s p x t ∈ A} ≤ c * ν A)
    (h4 : ∀ q, Measurable fun z : M × ℝ => e q z.1 (cut z.2)) :
    Dom ν fun p q w => dbl k R (s p w.1) (e q w.2) := by
  obtain ⟨D, hD, hdbl⟩ := mean_dbl_spread hI hμ hν hk R hc
  refine ⟨D, hD, fun p q => ?_⟩
  have m1 := measurable_cut (h2 p) (h1 p)
  exact ⟨measurable_dbl m1 (h4 q), hdbl _ _ (h2 p) m1 (h4 q) (h3 p)⟩

end

end MathlibExt.KhesinClosed
