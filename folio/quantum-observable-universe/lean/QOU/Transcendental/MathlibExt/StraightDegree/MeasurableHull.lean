import MathlibExt.StraightDegree.Geometry
import Mathlib.Topology.Algebra.Module.FiniteDimension
import Mathlib.MeasureTheory.Constructions.BorelSpace.Order

/-!
# Geodesic simplices are measurable

Archimedean step: T3 measurableSet_hull

The hull of a nondegenerate tuple is closed: it is given by the signs of the Cramer coordinates.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set MathlibExt.OrderedConeCocycle

variable {d : ℕ} {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {Y : Type*} [TopologicalSpace Y] {g : Geom d V Y} [MeasurableSpace Y] [BorelSpace Y]

theorem Geom.measurableSet_hull {v : Fin (d + 1) → Y} (hD : g.ω (g.L ∘ v) ≠ 0) :
    MeasurableSet (g.hull v) := by
  haveI := g.finiteDimensional
  have : g.hull v = ⋂ i, {y | 0 ≤ g.ω (g.L ∘ v) * coord g.ω (g.L ∘ v) (g.L y) i} := by
    ext y; rw [mem_iInter]; exact mem_cone_iff g.top hD
  rw [this]
  exact MeasurableSet.iInter fun i => (isClosed_le continuous_const
    (continuous_const.mul ((LinearMap.continuous_of_finiteDimensional
      (g.ω.toMultilinearMap.toLinearMap (g.L ∘ v) i)).comp g.ind.continuous))).measurableSet

end MathlibExt.StraightDegree
