import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf.TauFnCobOnFace
import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf

/-! Chain step of `QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf`: `tauFn_cob_any_triple_of_face`, stated for any valid `TriSurface`. -/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech.TriSurface

variable {nV nE nF : ℕ} (S : TriSurface nV nE nF) [NeZero nF] [hS : S.Valid]

open CechGerbe

theorem tauFn_cob_any_triple_of_face (f : Fin nF) {i j k : Fin nV}
    (hi : i ∈ S.face f) (hj : j ∈ S.face f) (hk : k ∈ S.face f)
    (x : S.Surf) (hxi : x ∈ S.openStar i) (hxj : x ∈ S.openStar j) (hxk : x ∈ S.openStar k) :
    S.tauFn i j x.1 + S.tauFn j k x.1 - S.tauFn i k x.1 = (S.tripleChernOnFace f i j k : ℝ) := by
  by_cases hdeg : i = j ∨ j = k ∨ i = k
  · rw [TriSurface.tripleChernOnFace, if_pos hdeg, Int.cast_zero]
    rcases hdeg with rfl | rfl | rfl
    · rw [S.tauFn_self]; ring
    · rw [S.tauFn_self]; ring
    · rw [S.tauFn_antisymm j i, S.tauFn_self]; ring
  · rw [TriSurface.tripleChernOnFace, if_neg hdeg]
    push_neg at hdeg
    obtain ⟨hij, hjk, hik⟩ := hdeg
    simp only [TriSurface.face, Finset.mem_insert, Finset.mem_singleton] at hi hj hk
    rcases hi with rfl | rfl | rfl <;> rcases hj with rfl | rfl | rfl <;>
      rcases hk with rfl | rfl | rfl
    all_goals (try exact absurd rfl hij)
    all_goals (try exact absurd rfl hjk)
    all_goals (try exact absurd rfl hik)
    -- 6 permutations of (S.fA f, S.fB f, S.fC f):
    · -- (A, B, C)
      rw [if_pos (Or.inl ⟨rfl, rfl, rfl⟩)]
      exact S.tauFn_cob_on_face f x hxi hxj hxk
    · -- (A, C, B)
      obtain ⟨dab, dbc, dac⟩ := hS.face_distinct f
      have hf : ¬ ((S.fA f = S.fA f ∧ S.fC f = S.fB f ∧ S.fB f = S.fC f) ∨
          (S.fA f = S.fB f ∧ S.fC f = S.fC f ∧ S.fB f = S.fA f) ∨
          (S.fA f = S.fC f ∧ S.fC f = S.fA f ∧ S.fB f = S.fB f)) := by
        rintro (⟨_, h, _⟩ | ⟨h, _, _⟩ | ⟨h, _, _⟩)
        · exact dbc h.symm
        · exact dab h
        · exact dac h
      rw [if_neg hf, Int.cast_neg]
      have hbase := S.tauFn_cob_on_face f x hxi hxk hxj
      rw [S.tauFn_antisymm (S.fB f) (S.fC f)]
      linarith
    · -- (B, A, C)
      obtain ⟨dab, dbc, dac⟩ := hS.face_distinct f
      have hf : ¬ ((S.fB f = S.fA f ∧ S.fA f = S.fB f ∧ S.fC f = S.fC f) ∨
          (S.fB f = S.fB f ∧ S.fA f = S.fC f ∧ S.fC f = S.fA f) ∨
          (S.fB f = S.fC f ∧ S.fA f = S.fA f ∧ S.fC f = S.fB f)) := by
        rintro (⟨h, _, _⟩ | ⟨_, h, _⟩ | ⟨h, _, _⟩)
        · exact dab h.symm
        · exact dac h
        · exact dbc h
      rw [if_neg hf, Int.cast_neg]
      have hbase := S.tauFn_cob_on_face f x hxj hxi hxk
      rw [S.tauFn_antisymm (S.fA f) (S.fB f)]
      linarith
    · -- (B, C, A)
      rw [if_pos (Or.inr (Or.inl ⟨rfl, rfl, rfl⟩))]
      have hbase := S.tauFn_cob_on_face f x hxk hxi hxj
      rw [S.tauFn_antisymm (S.fA f) (S.fC f), S.tauFn_antisymm (S.fA f) (S.fB f)]
      linarith
    · -- (C, A, B)
      rw [if_pos (Or.inr (Or.inr ⟨rfl, rfl, rfl⟩))]
      have hbase := S.tauFn_cob_on_face f x hxj hxk hxi
      rw [S.tauFn_antisymm (S.fA f) (S.fC f), S.tauFn_antisymm (S.fB f) (S.fC f)]
      linarith
    · -- (C, B, A)
      obtain ⟨dab, dbc, dac⟩ := hS.face_distinct f
      have hf : ¬ ((S.fC f = S.fA f ∧ S.fB f = S.fB f ∧ S.fA f = S.fC f) ∨
          (S.fC f = S.fB f ∧ S.fB f = S.fC f ∧ S.fA f = S.fA f) ∨
          (S.fC f = S.fC f ∧ S.fB f = S.fA f ∧ S.fA f = S.fB f)) := by
        rintro (⟨h, _, _⟩ | ⟨h, _, _⟩ | ⟨_, h, _⟩)
        · exact dac h.symm
        · exact dbc h.symm
        · exact dab h.symm
      rw [if_neg hf, Int.cast_neg]
      have hbase := S.tauFn_cob_on_face f x hxk hxj hxi
      rw [S.tauFn_antisymm (S.fB f) (S.fC f), S.tauFn_antisymm (S.fA f) (S.fB f), S.tauFn_antisymm (S.fA f) (S.fC f)]
      linarith

end CentralExtension.Cech.TriSurface
