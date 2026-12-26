/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.CompactGood

/-!
# Classes relative to the complement of a connected compact set

Let `X` be a Hausdorff space locally homeomorphic to a real inner product space of dimension `n + 1`,
`k` a commutative ring and `K ⊆ X` a connected compact set. A class of `H_{n+1}(X, X ∖ K; k)` is
determined by its restriction to any one point of `K` (`restrict_injective`). So `H_{n+1}(X, X ∖ K; k)`
embeds in the local homology at a point, which is `k`.

**Why.** The class extends to a neighbourhood `W` of `K`. The set of points of `W` at which it
vanishes is open, and so is the set of points at which it does not, as around each point there is a
cell on which it vanishes everywhere or nowhere. As `K` is connected, it lies in one of the two sets.

Archimedean step: T3 restrict_injective
-/

set_option autoImplicit false

namespace MathlibExt.CompactConnected

open Set CategoryTheory Module MathlibExt.LocalHomology MathlibExt.ManifoldLocalHomology
  MathlibExt.CompactVanishing MathlibExt.ChartCellNhds MathlibExt.LocalClassExtension

/-- **A class relative to the complement of a connected compact set is determined at one point.** -/
theorem restrict_injective {k : Type} [CommRing k] {X : Type} [TopologicalSpace X] [T2Space X]
    {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E] {n : ℕ}
    (hE : finrank ℝ E = n + 1)
    (hloc : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ Nonempty (U ≃ₜ E)) {K : Set X}
    (hK : IsCompact K) (hc : IsPreconnected K) {x : X} (hx : x ∈ K) {α : relHS k X Kᶜ (n + 1)}
    (h : restrictHS k (singleton_subset_iff.2 hx) (n + 1) α = 0) : α = 0 := by
  obtain ⟨W, hW, hKW, he⟩ := exists_open_lift α
  obtain ⟨β, hβ⟩ := he W hKW subset_rfl
  let P : X → Prop := fun y => ∀ hy : y ∈ W, restrictHS k (singleton_subset_iff.2 hy) (n + 1) β = 0
  have key : ∀ y ∈ W, ∃ C ⊆ W, y ∈ interior C ∧ ∀ y' ∈ C, (P y' ↔ P y) := fun y hy => by
    obtain ⟨U, hU, hyU, ⟨e⟩⟩ := hloc y
    obtain ⟨C, hC, hCW, hyC⟩ := exists_cell_nhds hU e hyU hW hy
    have h1 : ∀ y' ∈ C, (P y' ↔ restrictHS k hCW (n + 1) β = 0) := fun y' hy' => by
      haveI := ChartCellGood.isIso_restrict_cell k hU e hC hy' (n + 1)
      have h2 := map_eq_zero_iff _ (ConcreteCategory.bijective_of_isIso
        (restrictHS k (singleton_subset_iff.2 hy') (n + 1))).1 (x := restrictHS k hCW (n + 1) β)
      rw [restrict_restrict] at h2
      exact ⟨fun h => h2.1 (h (hCW hy')), fun h _ => h2.2 h⟩
    exact ⟨C, hCW, hyC, fun y' hy' => (h1 y' hy').trans (h1 y (interior_subset hyC)).symm⟩
  have hopen : ∀ Q : Prop → Prop, IsOpen {y | y ∈ W ∧ Q (P y)} := fun Q =>
    isOpen_iff_forall_mem_open.2 fun y hy => by
      obtain ⟨C, hCW, hyC, hC⟩ := key y hy.1
      exact ⟨interior C, fun y' hy' => ⟨hCW (interior_subset hy'),
        (propext (hC y' (interior_subset hy'))).symm ▸ hy.2⟩, isOpen_interior, hyC⟩
  have hPx : P x := fun hxW => by rw [← hβ, restrict_restrict] at h; exact h
  have hsub : K ⊆ {y | y ∈ W ∧ P y} :=
    hc.subset_left_of_subset_union (hopen id) (hopen Not)
      (disjoint_left.2 fun y h1 h2 => h2.2 h1.2)
      (fun y hy => (em (P y)).imp (fun h => ⟨hKW hy, h⟩) fun h => ⟨hKW hy, h⟩) ⟨x, hx, hKW hx, hPx⟩
  refine (CompactGood.good_of_isCompact hE hloc hK).2 α fun y hy => ?_
  rw [← hβ, restrict_restrict]
  exact (hsub hy).2 (hKW hy)

end MathlibExt.CompactConnected
