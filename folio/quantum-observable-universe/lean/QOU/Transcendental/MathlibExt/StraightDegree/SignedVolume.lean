import QOU.Transcendental.MathlibExt.StraightDegree.ClosedHull
import QOU.Transcendental.MathlibExt.StraightDegree.VolumeDefs

/-!
# The signed volume of a simplex

Archimedean step: T3 svol_univ

The signed volume of a geodesic simplex is its volume times the sign of its orientation.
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
  {ν : Measure Y}

theorem Geom.svol_univ (v : Fin (d + 1) → Y) : g.svol ν univ v =
    (((SignType.sign (g.ω (g.L ∘ v)) : SignType) : ℤ) : ℝ) * (ν (g.hull v)).toReal := by
  rw [Geom.svol, Measure.restrict_univ]
  by_cases hD : g.ω (g.L ∘ v) = 0
  · simp only [Geom.dg, deg_of_apply_eq_zero hD, hD, sign_zero]; simp
  · rw [Geom.dg_eq_indicator, integral_indicator (Geom.isClosed_hull hD).measurableSet, setIntegral_const,
      smul_eq_mul, mul_comm]; rfl

end MathlibExt.StraightDegree
