/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.FundamentalClass

/-!
# A section of the local homology that generates at one point is an orientation

Let `X` be a connected Hausdorff manifold and `k` a commutative ring. If a section of the local homology generates the local
homology at one point, then it generates it at every point. So it is an orientation (`exists_orientation_of_section`).

**Why.** In a small cell all restrictions to points are isomorphisms, so the points where the section generates form an open
and closed set.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.FundamentalClass

open Set CategoryTheory Module MathlibExt.LocalHomology MathlibExt.ManifoldLocalHomology MathlibExt.CompactVanishing
  MathlibExt.ChartCellNhds MathlibExt.LocalSections

variable {k : Type} [CommRing k] {X : Type} [TopologicalSpace X] [T2Space X] [PreconnectedSpace X] {n : ℕ}
  {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

/-- An isomorphism takes generators to generators, in both directions. -/
theorem span_map_iff {V W : ModuleCat.{0} k} (f : V ⟶ W) [IsIso f] (v : V) :
    Submodule.span k {f v} = ⊤ ↔ Submodule.span k {v} = ⊤ := by
  have hb := ConcreteCategory.bijective_of_isIso f
  constructor <;> intro h <;> refine eq_top_iff.2 fun y _ => Submodule.mem_span_singleton.2 ?_
  · obtain ⟨r, hr⟩ := Submodule.mem_span_singleton.1 (h.ge (Submodule.mem_top (x := f y)))
    exact ⟨r, hb.1 (by rw [map_smul]; exact hr)⟩
  · obtain ⟨x, rfl⟩ := hb.2 y
    obtain ⟨r, hr⟩ := Submodule.mem_span_singleton.1 (h.ge (Submodule.mem_top (x := x)))
    exact ⟨r, by rw [← map_smul, hr]⟩

theorem exists_orientation_of_section (hloc : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ Nonempty (U ≃ₜ E))
    {μ : ∀ x : X, relHS k X {x}ᶜ (n + 1)} (hμ : μ ∈ sections k X n) {x₀ : X} (h₀ : Submodule.span k {μ x₀} = ⊤) :
    ∃ o : Orientation k X n, o.μ = μ := by
  have hz : IsClopen {x | Submodule.span k {μ x} = ⊤} := isClopen_of_local fun x => by
    obtain ⟨U, hU, hxU, ⟨h⟩⟩ := hloc x
    obtain ⟨B, hB, hxB, he⟩ := hμ x
    obtain ⟨C, hC, hCB, hxC⟩ := exists_cell_nhds hU h hxU hB hxB
    obtain ⟨β, hβ⟩ := he.mono hCB
    have key : ∀ y ∈ C, (Submodule.span k {μ y} = ⊤ ↔ Submodule.span k {β} = ⊤) := fun y hy => by
      haveI := ChartCellGood.isIso_restrict_cell k hU h hC hy (n + 1)
      rw [← hβ y hy]
      exact span_map_iff _ _
    exact ⟨C, hxC, fun y hy => (key y hy).trans (key x (interior_subset hxC)).symm⟩
  exact ⟨⟨μ, fun x => (hz.eq_univ ⟨x₀, h₀⟩).ge (mem_univ x), hμ⟩, rfl⟩

end MathlibExt.FundamentalClass

end
