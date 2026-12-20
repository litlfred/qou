import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf.OneSubCoordNeZero
import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf

/-! Chain step of `QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf`: `coord_zero_outside_face`. Statement and proof unchanged. -/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech.Genus4
open CechGerbe

/-- On a face `f`, any point `x : Surf` in `U4 (fA f) ⊓ U4 (fB f) ⊓ U4 (fC f)` has coordinate `0`
at every vertex outside `face4 f`, and `x (fA f) + x (fB f) + x (fC f) = 1`. -/
theorem coord_zero_outside_face (f : Fin 50) (x : Surf)
    (ha : x ∈ U4 (fA f)) (hb : x ∈ U4 (fB f)) (hc : x ∈ U4 (fC f)) :
    (∀ w : Fin 19, w ∉ face4 f → x.1 w = 0) ∧
      x.1 (fA f) + x.1 (fB f) + x.1 (fC f) = 1 := by
  obtain ⟨hp0, hp1, g, hg⟩ := x.2
  have hsub : face4 f ⊆ face4 g := by
    intro v hv
    simp only [face4, Finset.mem_insert, Finset.mem_singleton] at hv
    rcases hv with rfl | rfl | rfl
    · exact hg _ ha
    · exact hg _ hb
    · exact hg _ hc
  have hfg : f = g := face_unique_of_subset f g hsub
  subst hfg
  have hout : ∀ w : Fin 19, w ∉ face4 f → x.1 w = 0 := by
    intro w hw
    by_contra hne
    exact hw (hg w (lt_of_le_of_ne (hp0 w) (Ne.symm hne)))
  refine ⟨hout, ?_⟩
  obtain ⟨dab, dbc, dac⟩ := face_distinct f
  have hsum : ∑ w : Fin 19, x.1 w = ∑ w ∈ face4 f, x.1 w := by
    symm
    exact Finset.sum_subset (Finset.subset_univ _) fun w _ hw => hout w hw
  rw [← hp1, hsum]
  simp [face4, dab, dbc, dac, add_assoc]

end CentralExtension.Cech.Genus4
