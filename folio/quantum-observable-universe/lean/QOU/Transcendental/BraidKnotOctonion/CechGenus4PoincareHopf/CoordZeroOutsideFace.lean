import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf.OneSubCoordNeZero
import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf

/-! Chain step of `QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf`: `coord_zero_outside_face`, stated for any valid `TriSurface`. -/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech.TriSurface

variable {nV nE nF : ℕ} (S : TriSurface nV nE nF) [NeZero nF] [hS : S.Valid]

open CechGerbe

/-- On a face `f`, any point `x : S.Surf` in `S.openStar (S.fA f) ⊓ S.openStar (S.fB f) ⊓ S.openStar (S.fC f)` has coordinate `0`
at every vertex outside `S.face f`, and `x (S.fA f) + x (S.fB f) + x (S.fC f) = 1`. -/
theorem coord_zero_outside_face (f : Fin nF) (x : S.Surf)
    (ha : x ∈ S.openStar (S.fA f)) (hb : x ∈ S.openStar (S.fB f)) (hc : x ∈ S.openStar (S.fC f)) :
    (∀ w : Fin nV, w ∉ S.face f → x.1 w = 0) ∧
      x.1 (S.fA f) + x.1 (S.fB f) + x.1 (S.fC f) = 1 := by
  obtain ⟨hp0, hp1, _, hgF, hg⟩ := x.2
  obtain ⟨g, -, rfl⟩ := Finset.mem_image.1 hgF
  have hsub : S.face f ⊆ S.face g := by
    intro v hv
    simp only [TriSurface.face, Finset.mem_insert, Finset.mem_singleton] at hv
    rcases hv with rfl | rfl | rfl
    · exact hg _ ha
    · exact hg _ hb
    · exact hg _ hc
  have hfg : f = g := hS.face_unique_of_subset f g hsub
  subst hfg
  have hout : ∀ w : Fin nV, w ∉ S.face f → x.1 w = 0 := by
    intro w hw
    by_contra hne
    exact hw (hg w (lt_of_le_of_ne (hp0 w) (Ne.symm hne)))
  refine ⟨hout, ?_⟩
  obtain ⟨dab, dbc, dac⟩ := hS.face_distinct f
  have hsum : ∑ w : Fin nV, x.1 w = ∑ w ∈ S.face f, x.1 w := by
    symm
    exact Finset.sum_subset (Finset.subset_univ _) fun w _ hw => hout w hw
  rw [← hp1, hsum]
  simp [TriSurface.face, dab, dbc, dac, add_assoc]

end CentralExtension.Cech.TriSurface
