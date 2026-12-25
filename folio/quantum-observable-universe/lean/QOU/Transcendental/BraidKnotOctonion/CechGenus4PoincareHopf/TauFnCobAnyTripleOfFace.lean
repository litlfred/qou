import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf.TauFnCobOnFace
import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf
import QOU.Core.AlternatingTriple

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
  · push_neg at hdeg
    obtain ⟨hij, hjk, hik⟩ := hdeg
    obtain ⟨dab, dbc, dac⟩ := hS.face_distinct f
    simp only [TriSurface.face, Finset.mem_insert, Finset.mem_singleton] at hi hj hk
    have hcob := QOU.Core.cob_alternating (τ := fun u v => S.tauFn u v x.1)
      fun u v => S.tauFn_antisymm u v x.1
    -- the coboundary is alternating, and its value on `(fA, fB, fC)` is `faceChernInt f`
    have hx : x ∈ S.openStar (S.fA f) ∧ x ∈ S.openStar (S.fB f) ∧ x ∈ S.openStar (S.fC f) := by
      rcases hi with rfl | rfl | rfl <;> rcases hj with rfl | rfl | rfl <;>
        rcases hk with rfl | rfl | rfl <;> first
          | exact absurd rfl ‹_›
          | exact ⟨‹_›, ‹_›, ‹_›⟩
    rw [TriSurface.tripleChernOnFace, if_neg (by tauto), apply_ite (Int.cast : ℤ → ℝ), Int.cast_neg]
    exact QOU.Core.alternating_eq_ite
      (F := fun u v w => S.tauFn u v x.1 + S.tauFn v w x.1 - S.tauFn u w x.1)
      (fun u v w => (hcob u v w).1) (fun u v w => (hcob u v w).2)
      (S.tauFn_cob_on_face f x hx.1 hx.2.1 hx.2.2) dab dbc dac hi hj hk hij hjk hik

end CentralExtension.Cech.TriSurface
