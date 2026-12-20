import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf.TauFnCobOnFace
import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf

/-! Chain step of `QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf`: `tauFn_cob_any_triple_of_face`. Statement and proof unchanged. -/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech.Genus4
open CechGerbe

theorem tauFn_cob_any_triple_of_face (f : Fin 50) {i j k : Fin 19}
    (hi : i ∈ face4 f) (hj : j ∈ face4 f) (hk : k ∈ face4 f)
    (x : Surf) (hxi : x ∈ U4 i) (hxj : x ∈ U4 j) (hxk : x ∈ U4 k) :
    tauFn i j x.1 + tauFn j k x.1 - tauFn i k x.1 = (tripleChernOnFace f i j k : ℝ) := by
  by_cases hdeg : i = j ∨ j = k ∨ i = k
  · rw [tripleChernOnFace, if_pos hdeg, Int.cast_zero]
    rcases hdeg with rfl | rfl | rfl
    · rw [tauFn_self]; ring
    · rw [tauFn_self]; ring
    · rw [tauFn_antisymm j i, tauFn_self]; ring
  · rw [tripleChernOnFace, if_neg hdeg]
    push_neg at hdeg
    obtain ⟨hij, hjk, hik⟩ := hdeg
    simp only [face4, Finset.mem_insert, Finset.mem_singleton] at hi hj hk
    rcases hi with rfl | rfl | rfl <;> rcases hj with rfl | rfl | rfl <;>
      rcases hk with rfl | rfl | rfl
    all_goals (try exact absurd rfl hij)
    all_goals (try exact absurd rfl hjk)
    all_goals (try exact absurd rfl hik)
    -- 6 permutations of (fA f, fB f, fC f):
    · -- (A, B, C)
      rw [if_pos (Or.inl ⟨rfl, rfl, rfl⟩)]
      exact tauFn_cob_on_face f x hxi hxj hxk
    · -- (A, C, B)
      obtain ⟨dab, dbc, dac⟩ := face_distinct f
      have hf : ¬ ((fA f = fA f ∧ fC f = fB f ∧ fB f = fC f) ∨
          (fA f = fB f ∧ fC f = fC f ∧ fB f = fA f) ∨
          (fA f = fC f ∧ fC f = fA f ∧ fB f = fB f)) := by
        rintro (⟨_, h, _⟩ | ⟨h, _, _⟩ | ⟨h, _, _⟩)
        · exact dbc h.symm
        · exact dab h
        · exact dac h
      rw [if_neg hf, Int.cast_neg]
      have hbase := tauFn_cob_on_face f x hxi hxk hxj
      rw [tauFn_antisymm (fB f) (fC f)]
      linarith
    · -- (B, A, C)
      obtain ⟨dab, dbc, dac⟩ := face_distinct f
      have hf : ¬ ((fB f = fA f ∧ fA f = fB f ∧ fC f = fC f) ∨
          (fB f = fB f ∧ fA f = fC f ∧ fC f = fA f) ∨
          (fB f = fC f ∧ fA f = fA f ∧ fC f = fB f)) := by
        rintro (⟨h, _, _⟩ | ⟨_, h, _⟩ | ⟨h, _, _⟩)
        · exact dab h.symm
        · exact dac h
        · exact dbc h
      rw [if_neg hf, Int.cast_neg]
      have hbase := tauFn_cob_on_face f x hxj hxi hxk
      rw [tauFn_antisymm (fA f) (fB f)]
      linarith
    · -- (B, C, A)
      rw [if_pos (Or.inr (Or.inl ⟨rfl, rfl, rfl⟩))]
      have hbase := tauFn_cob_on_face f x hxk hxi hxj
      rw [tauFn_antisymm (fA f) (fC f), tauFn_antisymm (fA f) (fB f)]
      linarith
    · -- (C, A, B)
      rw [if_pos (Or.inr (Or.inr ⟨rfl, rfl, rfl⟩))]
      have hbase := tauFn_cob_on_face f x hxj hxk hxi
      rw [tauFn_antisymm (fA f) (fC f), tauFn_antisymm (fB f) (fC f)]
      linarith
    · -- (C, B, A)
      obtain ⟨dab, dbc, dac⟩ := face_distinct f
      have hf : ¬ ((fC f = fA f ∧ fB f = fB f ∧ fA f = fC f) ∨
          (fC f = fB f ∧ fB f = fC f ∧ fA f = fA f) ∨
          (fC f = fC f ∧ fB f = fA f ∧ fA f = fB f)) := by
        rintro (⟨h, _, _⟩ | ⟨h, _, _⟩ | ⟨_, h, _⟩)
        · exact dac h.symm
        · exact dbc h.symm
        · exact dab h.symm
      rw [if_neg hf, Int.cast_neg]
      have hbase := tauFn_cob_on_face f x hxk hxj hxi
      rw [tauFn_antisymm (fB f) (fC f), tauFn_antisymm (fA f) (fB f), tauFn_antisymm (fA f) (fC f)]
      linarith

end CentralExtension.Cech.Genus4
