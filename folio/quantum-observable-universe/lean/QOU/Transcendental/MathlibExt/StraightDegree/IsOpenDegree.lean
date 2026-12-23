import MathlibExt.StraightDegree.Geometry
import Mathlib.Topology.Algebra.Module.FiniteDimension

/-!
# The degree is locally constant off the faces

Archimedean step: T3 isOpen_dg

For a nondegenerate tuple `v`, the points off the hulls of the faces where the degree has a given
value form an open set.

**Why.** Off the faces, the Cramer coordinates of `L y` in `L v` are not zero when `y` is in the
hull, and one of them has the wrong sign when `y` is not. The coordinates are continuous.
-/

set_option autoImplicit false

namespace MathlibExt.StraightDegree

open Set MathlibExt.OrderedConeCocycle

/-- **The degree is locally constant off the faces.** -/
theorem Geom.isOpen_dg {m : ℕ} {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {Y : Type*} [TopologicalSpace Y] {g : Geom (m + 1) V Y}
    {v : Fin (m + 2) → Y} (hD : g.ω (g.L ∘ v) ≠ 0) (c : ℤ) :
    IsOpen {x | (∀ j : Fin (m + 2), x ∉ g.hull (v ∘ j.succAbove)) ∧ g.dg v x = c} := by
  haveI := g.finiteDimensional
  have hcont : ∀ i, Continuous fun y => g.ω (g.L ∘ v) * coord g.ω (g.L ∘ v) (g.L y) i :=
    fun i => continuous_const.mul ((LinearMap.continuous_of_finiteDimensional
      (g.ω.toMultilinearMap.toLinearMap (g.L ∘ v) i)).comp g.ind.continuous)
  rw [isOpen_iff_mem_nhds]
  rintro x ⟨hx, rfl⟩
  by_cases hin : g.L x ∈ cone (K := ℝ) (g.L ∘ v)
  · have hpos : ∀ i, 0 < g.ω (g.L ∘ v) * coord g.ω (g.L ∘ v) (g.L x) i := fun i =>
      lt_of_le_of_ne ((mem_cone_iff g.top hD).1 hin i) fun h =>
        hx i (mem_cone_face g.top hD hin ((mul_eq_zero.1 h.symm).resolve_left hD))
    filter_upwards [Filter.eventually_all.2 fun i =>
      (hcont i).continuousAt.eventually (lt_mem_nhds (hpos i))] with y hy
    refine ⟨fun j hj => (hy j).ne' ?_, ?_⟩
    · rw [coord_face g.ω (X := g.L ∘ v) hj, mul_zero]
    · rw [Geom.dg, Geom.dg, deg_of_mem hin,
        deg_of_mem ((mem_cone_iff g.top hD).2 fun i => (hy i).le)]
  · obtain ⟨i, hi⟩ := not_forall.1 ((mem_cone_iff g.top hD).not.1 hin)
    filter_upwards [(hcont i).continuousAt.eventually (gt_mem_nhds (not_le.1 hi))] with y hy
    have hn : y ∉ g.hull v := (mem_cone_iff g.top hD).not.2 fun h => hy.not_ge (h i)
    exact ⟨fun j hj => hn (Geom.hull_face v j hj), by rw [Geom.dg_eq_zero hn, Geom.dg_eq_zero hin]⟩

end MathlibExt.StraightDegree
