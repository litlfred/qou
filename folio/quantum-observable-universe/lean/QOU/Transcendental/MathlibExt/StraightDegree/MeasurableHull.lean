import MathlibExt.StraightDegree.Geometry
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

variable {d : ℕ} {Y : Type*} [TopologicalSpace Y] {g : Geom d Y} [MeasurableSpace Y] [BorelSpace Y]

theorem Geom.measurableSet_hull {v : Fin (d + 1) → Y} (hD : (Matrix.of (g.L ∘ v)).det ≠ 0) :
    MeasurableSet (g.hull v) := by
  have : g.hull v = ⋂ i, {y | 0 ≤ (Matrix.of (g.L ∘ v)).det * coord (g.L ∘ v) (g.L y) i} := by
    ext y; rw [mem_iInter]; exact mem_cone_iff hD
  rw [this]
  exact MeasurableSet.iInter fun i => (isClosed_le continuous_const
    (continuous_const.mul ((show Continuous fun w : Fin (d + 1) → ℝ => coord (g.L ∘ v) w i by
      unfold coord Matrix.vecMul dotProduct; fun_prop).comp g.ind.continuous))).measurableSet

end MathlibExt.StraightDegree
