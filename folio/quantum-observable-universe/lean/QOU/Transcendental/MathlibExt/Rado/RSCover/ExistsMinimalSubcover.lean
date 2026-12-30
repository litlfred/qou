/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.RSCover.ExistsGenericRadii

/-!
# A good cover of a compact Riemann surface by chart discs: `exists_minimal_subcover`

One step of `QOU.Transcendental.MathlibExt.Rado.RSCover`.

Archimedean step: T3 `exists_minimal_subcover`
-/

namespace MathlibExt.Rado

open Set Metric Topology Manifold

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- **A minimal covering subfamily.** If finitely many closed chart discs cover, some subfamily
covers and each of its open discs has a point outside every other closed disc of the
subfamily. -/
theorem exists_minimal_subcover [T2Space X] {n : ℕ} (d : Fin n → ChartDisc X)
    (hcov : ⋃ k, (d k).E = univ) :
    ∃ s : Finset (Fin n), (⋃ k ∈ s, (d k).E = univ) ∧
      ∀ k ∈ s, ∃ p ∈ (d k).D, ∀ l ∈ s, l ≠ k → p ∉ (d l).E := by
  set P : Set (Finset (Fin n)) := {s | ⋃ k ∈ s, (d k).E = univ}
  have hP : P.Nonempty := ⟨Finset.univ, by simpa [P] using hcov⟩
  obtain ⟨s, hs, hmin⟩ := exists_min_image P Finset.card P.toFinite hP
  have hs' : ⋃ k ∈ s, (d k).E = univ := hs
  refine ⟨s, hs', fun k hk => ?_⟩
  by_contra! hno
  -- then `s.erase k` still covers
  have hcl : IsClosed (⋃ l ∈ s.erase k, (d l).E) :=
    isClosed_biUnion_finset fun l _ => (d l).isClosed_E
  have hD : (d k).D ⊆ ⋃ l ∈ s.erase k, (d l).E := by
    intro p hp
    obtain ⟨l, hl, hlk, hpl⟩ := hno p hp
    exact mem_biUnion (Finset.mem_erase.2 ⟨hlk, hl⟩) hpl
  have hE : (d k).E ⊆ ⋃ l ∈ s.erase k, (d l).E := by
    rw [ChartDisc.E_eq_D_union_γ]
    exact union_subset hD ((d k).γ_subset_closure_D.trans (closure_minimal hD hcl))
  have hcov' : ⋃ l ∈ s.erase k, (d l).E = univ := by
    refine eq_univ_of_forall fun y => ?_
    have hy : y ∈ ⋃ l ∈ s, (d l).E := hs' ▸ mem_univ y
    obtain ⟨l, hl, hyl⟩ := mem_iUnion₂.1 hy
    by_cases hlk : l = k
    · exact hE (hlk ▸ hyl)
    · exact mem_biUnion (Finset.mem_erase.2 ⟨hlk, hl⟩) hyl
  have := hmin (s.erase k) hcov'
  rw [Finset.card_erase_of_mem hk] at this
  have : 0 < s.card := Finset.card_pos.2 ⟨k, hk⟩
  omega

end MathlibExt.Rado
