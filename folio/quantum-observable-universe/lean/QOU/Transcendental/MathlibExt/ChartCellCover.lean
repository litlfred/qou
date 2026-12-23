import QOU.Transcendental.MathlibExt.ChartCellNhds

/-!
# Covering a compact set by small cells

The cells of a chart `h : U ≃ₜ E` are the preimages of the compact convex subsets of `E`
(`MathlibExt.ChartCellNhds.chartCells`). A compact subset `A` of `U` is covered, inside any open set `W ⊇ A`, by finitely many
cells, each with its centre in `A` (`exists_cells`): around each point of `A` take the preimage of a
closed ball small enough to lie in `W`.
-/

set_option autoImplicit false

namespace MathlibExt.ChartCellCover

open Set MathlibExt.ChartCellNhds

variable {X : Type*} [TopologicalSpace X] {U : Set X} {E : Type*} [NormedAddCommGroup E]
  [NormedSpace ℝ E]

/-- **A compact set in a chart is covered by small cells centred in it.** -/
theorem exists_cells [FiniteDimensional ℝ E] (hU : IsOpen U) (h : U ≃ₜ E) {A : Set X}
    (hA : IsCompact A) (hAU : A ⊆ U) {W : Set X} (hW : IsOpen W) (hAW : A ⊆ W) :
    ∃ (s : Finset X) (f : X → Set X), A ⊆ ⋃ x ∈ s, f x ∧
      ∀ x ∈ s, x ∈ A ∧ f x ∈ chartCells h ∧ f x ⊆ W ∧ x ∈ f x := by
  have hloc : ∀ x ∈ A, ∃ C ∈ chartCells h, C ⊆ W ∧ x ∈ interior C := fun x hx =>
    exists_cell_nhds hU h (hAU hx) hW (hAW hx)
  choose! f hf using hloc
  obtain ⟨s, hsA, hs⟩ := hA.elim_nhds_subcover f fun x hx =>
    mem_interior_iff_mem_nhds.1 (hf x hx).2.2
  exact ⟨s, f, hs, fun x hx => ⟨hsA x hx, (hf x (hsA x hx)).1, (hf x (hsA x hx)).2.1,
    interior_subset (hf x (hsA x hx)).2.2⟩⟩

end MathlibExt.ChartCellCover
