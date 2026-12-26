import QOU.Transcendental.MathlibExt.StraightDegree.ClosedHull
import QOU.Transcendental.MathlibExt.StraightDegree.VolumeDefs

/-!
# The degree is integrable

Archimedean step: T3 integrable_dg

The degree of a tuple is a multiple of the indicator function of its hull, which is closed and of
finite volume.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set Filter Topology MeasureTheory Finsupp CategoryTheory MathlibExt.OrderedConeCocycle
  MathlibExt.LinearSimplices MathlibExt.SubdivisionDetection
  MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains MathlibExt.SingularAffine
  MathlibExt.MayerVietorisChains MathlibExt.SingularNaturality MathlibExt.RelativeChains
  MathlibExt.LocalHomology MathlibExt.ManifoldLocalHomology MathlibExt.CycleClass

variable {d : ℕ} {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {Y : Type*} [TopologicalSpace Y] {g : Geom d V Y} [MeasurableSpace Y] [BorelSpace Y]

/-- **The degree of a tuple is integrable** for a measure with finite simplices. -/
theorem Geom.integrable_dg {ν : MeasureTheory.Measure Y} (hf : g.FinHull ν)
    (v : Fin (d + 1) → Y) : Integrable (fun y => (g.dg v y : ℝ)) ν := by
  by_cases hD : g.ω (g.L ∘ v) = 0
  · simp [Geom.dg, deg_of_apply_eq_zero hD]
  · rw [Geom.dg_eq_indicator]
    exact (integrable_indicator_iff (Geom.isClosed_hull hD).measurableSet).2 (integrableOn_const (hf v))

end MathlibExt.StraightDegree
