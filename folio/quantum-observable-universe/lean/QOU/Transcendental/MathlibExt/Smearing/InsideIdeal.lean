/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.Smearing.HullPerm
import QOU.Transcendental.MathlibExt.StraightDegree.VolumeDefs

/-!
# The faces of a possibly ideal simplex have measure zero

Archimedean step: T3 Geom.measure_cone_le_inside

Let `Y` be a geometry in the affine hyperplane `φ = 1` of a real vector space `V` of dimension `d + 1`, and let `e₀, …, e_d` be linearly independent vectors,
which need not come from points of `Y`: they may be ideal points. If hyperplanes have measure zero, the simplex on `e`
has the volume of its interior `Geom.inside e`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set Filter Topology MeasureTheory MathlibExt.OrderedConeCocycle

variable {d : ℕ} {V Y : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [TopologicalSpace Y]
  (g : Geom d V Y) [MeasurableSpace Y] {ν : Measure Y}

/-- The faces of a simplex on independent vectors have measure zero. -/
theorem Geom.measure_cone_le_inside (hν : g.NullPlanes ν) {e : Fin (d + 1) → V}
    (he : g.ω e ≠ 0) : ν {y | g.L y ∈ cone (K := ℝ) e} ≤ ν (g.inside e) := by
  have h0 : ∀ i, ν {y | coord g.ω e (g.L y) i = 0} = 0 := fun i => by
    refine hν (g.ω.toMultilinearMap.toLinearMap e i) fun h => he ?_
    have h1 := LinearMap.congr_fun h (e i)
    simpa using h1
  refine (measure_mono (t := g.inside e ∪ ⋃ i, {y | coord g.ω e (g.L y) i = 0}) fun y hy => ?_).trans
    ((measure_union_le _ _).trans (by rw [measure_iUnion_null h0, add_zero]))
  by_cases h : ∃ i, coord g.ω e (g.L y) i = 0
  · exact Or.inr (mem_iUnion.2 h)
  · push_neg at h
    exact Or.inl fun i => ((mem_cone_iff g.top he).1 hy i).lt_of_ne' (mul_ne_zero he (h i))

end MathlibExt.StraightDegree
