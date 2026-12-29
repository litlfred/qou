/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartRuns
import QOU.Transcendental.MathlibExt.Rado.ChainOrder
import QOU.Transcendental.MathlibExt.Rado.ChartSystem.PmMemSource

/-!
# The cells of one disc

Bean `qou-0nr6`, issue #16026: Radó's theorem in Lean, step S8 (the cells of a chart).

Fix a disc `m` such that no other circle lies inside its closed disc. Seen in the chart at `m`, the
runs of all other circles cut the open disc into finitely many cells. Each cell is bounded by a
cycle of segments: segments of circle `m` and in segments of other circles. The insides of the
cells are pairwise disjoint and together make up the open disc minus the in segments.

No axiom, no `sorry`.
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)
  (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι] [T2Space X] (m : ι)

/-- The points of the in segments of the other circles, seen in the chart at `m`. -/
def inPts : Set Plane :=
  {z | ∃ σ : S d hfin, σ.1 ≠ m ∧ In d hfin m σ ∧ ∃ s ∈ Icc (0 : ℝ) 1,
    z = cplx ((d m).φ (π d hfin σ s))}

include hfin in
/-- **The cells of a disc.** -/
theorem chart_cells (hnot : ∀ j, j ≠ m → ¬ (d j).γ ⊆ (d m).E) :
    ∃ 𝒞 : Set (List (Em d hfin m × Bool)), 𝒞.Finite ∧
      (∀ C ∈ 𝒞, Chain.IsCycle (pm d hfin m) C ∧
        ∀ e ∈ C.map Prod.fst, e.1.1 = m ∨ (e.1.1 ≠ m ∧ In d hfin m e.1)) ∧
      𝒞.PairwiseDisjoint (fun C => inside (Chain.pset (pm d hfin m) C)) ∧
      ⋃ C ∈ 𝒞, inside (Chain.pset (pm d hfin m) C) =
        ball (cplx (d m).c) (d m).ρ \ inPts d hfin m := by
  have hs := sys d hfin m
  -- the runs of each circle
  have hR : ∀ j, ∃ Qs : List (List (Em d hfin m × Bool) × Plane × Plane),
      (j ≠ m → (∀ Q ∈ Qs, Chain.IsPath (pm d hfin m) Q.1 Q.2.1 Q.2.2 ∧
        Q.2.1 ∈ Chain.pset (pm d hfin m) (J₀ d hfin m) ∧
        Q.2.2 ∈ Chain.pset (pm d hfin m) (J₀ d hfin m) ∧
        Chain.pset (pm d hfin m) Q.1 \ {Q.2.1, Q.2.2} ⊆
          inside (Chain.pset (pm d hfin m) (J₀ d hfin m))) ∧
      (Qs.flatMap fun Q => Q.1.map Prod.fst).Nodup ∧
      (∀ Q ∈ Qs, ∀ e ∈ Q.1.map Prod.fst, e.1.1 = j ∧ In d hfin m e.1) ∧
      ∀ σ : S d hfin, σ.1 = j → In d hfin m σ →
        ∃ Q ∈ Qs, ∃ b, (toE d hfin m σ, b) ∈ Q.1) ∧ (j = m → Qs = []) := by
    intro j
    by_cases hj : j = m
    · exact ⟨[], fun h => absurd hj h, fun _ => rfl⟩
    · have hout : ∃ k : Fin (n d hfin j), ¬ In d hfin m ⟨j, k⟩ := by
        by_contra h
        push_neg at h
        apply hnot j hj
        rw [γ_eq d hfin j]
        exact iUnion_subset fun k => in_E d hfin m (σ := ⟨j, k⟩) hj (h k)
      obtain ⟨k, hk⟩ := hout
      obtain ⟨Qs, hQs⟩ := circle_runs d hfin m j hj k k.isLt hk
      exact ⟨Qs, fun _ => hQs, fun h => absurd h hj⟩
  choose R hRs hRm using hR
  haveI := Fintype.ofFinite ι
  set all := (Finset.univ : Finset ι).toList.flatMap R with hall
  have hmemall : ∀ Q ∈ all, ∃ j, j ≠ m ∧ Q ∈ R j := by
    intro Q hQ
    obtain ⟨j, -, hQj⟩ := List.mem_flatMap.1 hQ
    by_cases hj : j = m
    · rw [hRm j hj] at hQj; simp at hQj
    · exact ⟨j, hj, hQj⟩
  have hnd : (all.flatMap fun Q => Q.1.map Prod.fst).Nodup := by
    rw [hall, List.flatMap_assoc]
    refine List.nodup_flatMap.2 ⟨fun j _ => ?_, ?_⟩
    · by_cases hj : j = m
      · rw [hRm j hj]; simp
      · exact (hRs j hj).2.1
    · refine (Finset.nodup_toList _).pairwise_of_forall_ne fun j _ j' _ hjj' => ?_
      show List.Disjoint _ _
      rw [List.disjoint_left]
      intro x hx hx'
      obtain ⟨Q, hQ, hxQ⟩ := List.mem_flatMap.1 hx
      obtain ⟨Q', hQ', hxQ'⟩ := List.mem_flatMap.1 hx'
      by_cases hj : j = m
      · rw [hRm j hj] at hQ; simp at hQ
      by_cases hj' : j' = m
      · rw [hRm j' hj'] at hQ'; simp at hQ'
      have h1 := ((hRs j hj).2.2.1 Q hQ x hxQ).1
      have h2 := ((hRs j' hj').2.2.1 Q' hQ' x hxQ').1
      exact hjj' (h1.symm.trans h2)
  obtain ⟨L, hL, hU, hE⟩ := Chain.cut_runs hs all [] trivial
    (fun Q hQ => by
      obtain ⟨j, hj, hQj⟩ := hmemall Q hQ
      exact (hRs j hj).1 Q hQj)
    hnd (fun _ _ _ _ _ hP => by simp at hP)
  rw [List.append_nil] at hL hU
  obtain ⟨𝒞, h𝒞, hcyc, hdisj, hcov⟩ := Chain.chain_cut_arcs hs (J₀_cycle d hfin m) L hL
  refine ⟨𝒞, h𝒞, fun C hC => ⟨(hcyc C hC).1, fun e he => ?_⟩, hdisj, ?_⟩
  · rcases (hcyc C hC).2 e he with h | ⟨P, hP, heP⟩
    · left
      simp only [J₀, List.map_map, List.mem_map, List.mem_finRange, true_and,
        Function.comp] at h
      obtain ⟨k, rfl⟩ := h
      rfl
    · right
      obtain ⟨Q, hQ, heQ⟩ := hE P hP e heP
      obtain ⟨j, hj, hQj⟩ := hmemall Q hQ
      obtain ⟨h1, h2⟩ := (hRs j hj).2.2.1 Q hQj e heQ
      exact ⟨h1 ▸ hj, h2⟩
  · rw [hcov, inside_J₀, hU, Chain.cutsUnion_nil, empty_union]
    congr 1
    ext z
    constructor
    · rintro ⟨Q, hQ, hz⟩
      obtain ⟨j, hj, hQj⟩ := hmemall Q hQ
      obtain ⟨dd, hdd, s, hs01, rfl⟩ := Chain.mem_pset.1 hz
      obtain ⟨h1, h2⟩ := (hRs j hj).2.2.1 Q hQj dd.1 (List.mem_map_of_mem hdd)
      exact ⟨dd.1.1, h1 ▸ hj, h2, s, hs01, rfl⟩
    · rintro ⟨σ, hσ, hin, s, hs01, rfl⟩
      obtain ⟨Q, hQ, b, hb⟩ := (hRs σ.1 hσ).2.2.2 σ rfl hin
      refine ⟨Q, List.mem_flatMap.2 ⟨σ.1, Finset.mem_toList.2 (Finset.mem_univ _), hQ⟩, ?_⟩
      refine Chain.mem_pset.2 ⟨_, hb, s, hs01, ?_⟩
      simp only [pm]
      rw [toE_val d hfin m (in_E d hfin m hσ hin)]

end Segs

end MathlibExt.Rado
