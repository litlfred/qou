import QOU.Transcendental.MathlibExt.KhesinClosed.TwoFamilies.FootNear

/-!
# The mean linking number of two families of loops: `measurable_foot`

One step towards `link_families`; see `TwoFamilies.lean`.

Archimedean step: T1 measurable_foot
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M] {ν : Measure M} {Q : Type*}
  {m : M}

section foot

variable {b : Q → M → ℝ → M} {t : ℝ} {x p : M} {δ : ℝ}

omit [ChartedSpace H M] in
lemma measurable_foot [BorelSpace M] (h : ∀ q, Measurable fun y => b q y t) (q : Q) :
    Measurable (foot b t x δ p q) :=
  Measurable.ite (measurableSet_lt ((continuous_id.dist continuous_const).measurable.comp (h q))
    measurable_const) (h q) measurable_const

end foot

end

end MathlibExt.KhesinClosed
