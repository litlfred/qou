/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Crosscut

/-!
# Cutting a Jordan domain along finitely many arcs: `subset_of_pairwiseDisjoint_open`

One step of `QOU.Transcendental.MathlibExt.Rado.Cutting`.

Archimedean step: T3 `subset_of_pairwiseDisjoint_open`
-/

namespace MathlibExt.Rado

open Set Schoenflies

/-- A connected set inside a union of pairwise disjoint open sets lies in one of them. -/
theorem subset_of_pairwiseDisjoint_open {α ι : Type*} [TopologicalSpace α]
    {S : Set α} (hS : IsPreconnected S) {𝒰 : Set ι} {U : ι → Set α} (hU : ∀ i ∈ 𝒰, IsOpen (U i))
    (hdisj : 𝒰.PairwiseDisjoint U) (hsub : S ⊆ ⋃ i ∈ 𝒰, U i) {x : α} (hx : x ∈ S) :
    ∃ i ∈ 𝒰, S ⊆ U i := by
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (hsub hx)
  refine ⟨i, hi, ?_⟩
  have hopen : IsOpen (⋃ j ∈ 𝒰 \ {i}, U j) :=
    isOpen_biUnion fun j hj => hU j hj.1
  rcases (isPreconnected_iff_subset_of_disjoint.1 hS) (U i) _ (hU i hi) hopen
      (fun y hy => by
        obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.1 (hsub hy)
        by_cases hji : j = i
        · exact Or.inl (hji ▸ hyj)
        · exact Or.inr (mem_biUnion ⟨hj, hji⟩ hyj))
      (by
        refine eq_empty_of_forall_notMem fun y ⟨_, hyi, hy⟩ => ?_
        obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.1 hy
        exact disjoint_left.1 (hdisj hi hj.1 (Ne.symm hj.2)) hyi hyj) with h | h
  · exact h
  · obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 (h hx)
    exact absurd hxj (disjoint_left.1 (hdisj hi hj.1 (Ne.symm hj.2)) hxi)

end MathlibExt.Rado
