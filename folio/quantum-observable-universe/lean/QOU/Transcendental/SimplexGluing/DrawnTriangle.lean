import Mathlib.Analysis.Convex.StdSimplex
import Mathlib.Topology.Maps.Proper.Basic
import QOU.Transcendental.SimplexGluing.PillowTopology
import QOU.Transcendental.SimplexGluing.Space

/-!
# SimplexGluing: triangles drawn on the pillowcase

* `exists_drawn_triangle`: let `D` be a continuous map of the plane of barycentric coordinates to the plane, that
  takes the three vertices of the triangle to points with integral coordinates, and no other point of the triangle.
  Then the triangle without its vertices is mapped properly to the pillowcase without its corners.

Archimedean step: T3 `exists_drawn_triangle`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.SimplexGluing

open Point

/-- The pillowcase without its corners. -/
abbrev OpenPillow : Type := {z : Pillowcase ℝ // ¬z.IsCorner}

/-- **A triangle drawn on the pillowcase.** -/
theorem exists_drawn_triangle {D : (Fin 3 → ℝ) → ℝ × ℝ} (cD : Continuous D)
    (hv : ∀ a : Fin 3 → ℝ, (∃ i, a i = 1 ∧ ∀ j, j ≠ i → a j = 0) → (Pillowcase.mk (D a)).IsCorner)
    (hD : ∀ a : Point (Fin 3) ℝ 2, ¬(Pillowcase.mk (D a.coord)).IsCorner) :
    ∃ ν : Point (Fin 3) ℝ 2 → OpenPillow, IsProperMap ν ∧ ∀ a, (ν a).1 = Pillowcase.mk (D a.coord) := by
  obtain ⟨cm, -, t2, -⟩ := pillow_topology
  have ind : IsInducing (coord : Point (Fin 3) ℝ 2 → Fin 3 → ℝ) := ⟨rfl⟩
  let ν : Point (Fin 3) ℝ 2 → OpenPillow := fun a => ⟨_, hD a⟩
  have cν : Continuous ν := (cm.comp (cD.comp ind.continuous)).subtype_mk _
  refine ⟨ν, isProperMap_iff_ultrafilter.2 ⟨cν, fun 𝒰 y hy => ?_⟩, fun a => rfl⟩
  -- The coordinates converge in the closed triangle.
  have hc : (𝒰.map coord : Filter (Fin 3 → ℝ)) ≤ Filter.principal (stdSimplex ℝ (Fin 3)) := by
    rw [Filter.le_principal_iff]
    exact Filter.mem_map.2 (Filter.univ_mem' fun a => ⟨a.nonneg, a.sum_eq⟩)
  obtain ⟨b, ⟨b0, b1⟩, hb⟩ := (isCompact_stdSimplex ℝ (Fin 3)).ultrafilter_le_nhds (𝒰.map coord) hc
  have hb' : Filter.Tendsto (coord : Point (Fin 3) ℝ 2 → Fin 3 → ℝ) 𝒰 (𝓝 b) := hb
  have e : Pillowcase.mk (D b) = y.1 := tendsto_nhds_unique (((cm.comp cD).tendsto b).comp hb')
    ((continuous_subtype_val.tendsto y).comp hy)
  -- The limit is not a vertex.
  have card : 2 ≤ (Finset.univ.filter fun i => b i ≠ 0).card := by
    by_contra hlt
    refine y.2 (e ▸ hv b ?_)
    obtain ⟨i, hi⟩ : ∃ i, b i ≠ 0 := by
      by_contra hn
      refine zero_ne_one (α := ℝ) ?_
      rw [← b1]
      exact (Finset.sum_eq_zero fun i _ => by
        by_contra h
        exact hn ⟨i, h⟩).symm
    have h0 : ∀ j, j ≠ i → b j = 0 := fun j hj => by
      by_contra h
      refine hlt ?_
      rw [← Finset.card_pair hj]
      refine Finset.card_le_card fun k hk => ?_
      rw [Finset.mem_insert, Finset.mem_singleton] at hk
      rcases hk with rfl | rfl
      · exact Finset.mem_filter.2 ⟨Finset.mem_univ _, h⟩
      · exact Finset.mem_filter.2 ⟨Finset.mem_univ _, hi⟩
    exact ⟨i, by rw [← b1, Finset.sum_eq_single i (fun j _ hj => h0 j hj) fun h => absurd (Finset.mem_univ i) h], h0⟩
  refine ⟨⟨b, b0, b1, card⟩, Subtype.ext e, ?_⟩
  rw [ind.nhds_eq_comap]
  exact Filter.map_le_iff_le_comap.1 hb

end QOU.Core.SimplexGluing
