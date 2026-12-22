import QOU.Transcendental.BraidKnotOctonion.CechSubdivCover.FamSubdivEqSplit
import QOU.Transcendental.BraidKnotOctonion.CechSubdivCover
import QOU.Transcendental.BraidKnotOctonion.CechEdgeSubdiv
import QOU.Transcendental.BraidKnotOctonion.CechSameNerve

/-!
# `CechSubdivCover`, step 6 of 6: `reach_subdiv`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSubdivCover` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 reach_subdiv
-/

set_option linter.unusedSectionVars false

open CategoryTheory Opposite TopologicalSpace
open CentralExtension.CechGerbe

namespace CentralExtension.Cech.PL

variable {X : Type} [TopologicalSpace X]

section StepCover

variable {G : Type} [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G] [DiscreteTopology G]
  {ι₀ : Type} {U₀ : ι₀ → Opens X}

namespace Tri

variable (T : Tri X) {a b : T.V} (hab : a ≠ b)


include hab in
theorem reach_subdiv (h : Reach G U₀ T.fam) : Reach G U₀ (T.subdiv hab).fam := by
  -- step 1: shrink to `ostar`
  have hO : ConnFamily (fun w => tr T.H (ostar T.F a b w)) :=
    connFamily_tr T.H (connFamily_ostar T.F a b hab)
  have hle : ∀ w, tr T.H (ostar T.F a b w) ≤ T.fam (Equiv.refl T.V w) :=
    fun w => tr_mono T.H (ostar_le T.F a b w)
  have h1 : Reach G U₀ (fun w => tr T.H (ostar T.F a b w)) := by
    refine reach_of_pull h (Equiv.refl T.V) hle ?_
    refine sameNerve_pull_bijective (Equiv.refl T.V) hle T.connFamily_fam hO
      (fun i j k hn => ?_) (fun i j k l hn => ?_)
    · obtain ⟨y, hy⟩ := hn
      have hy' : T.H.symm y ∈ piece T.F {i, j, k} ∅ := by
        rw [← star_inter3]; exact hy
      obtain ⟨f, hf, hSf⟩ := (inter_nonempty_iff T.F (by simp)).1 ⟨_, hy'⟩
      obtain ⟨x, hx⟩ := ostar_nonempty T.F a b hab (S := {i, j, k}) (by simp) hf hSf
      exact ⟨T.H x, by simpa [tr, and_assoc] using hx⟩
    · obtain ⟨y, hy⟩ := hn
      have hy' : T.H.symm y ∈ piece T.F {i, j, k, l} ∅ := by
        rw [← star_inter4]; exact hy
      obtain ⟨f, hf, hSf⟩ := (inter_nonempty_iff T.F (by simp)).1 ⟨_, hy'⟩
      obtain ⟨x, hx⟩ := ostar_nonempty T.F a b hab (S := {i, j, k, l}) (by simp) hf hSf
      exact ⟨T.H x, by simpa [tr, and_assoc] using hx⟩
  -- step 2: split `ostar a = star a`
  have hA : tr T.H (T.nstar (a := a) (b := b) none) ≤ tr T.H (ostar T.F a b a) := by
    refine tr_mono T.H fun x hx => ?_
    have := (bwd_none_pos (a := a) (b := b) (p := x.1)).1 hx
    exact ⟨this.1, fun e => (hab e).elim⟩
  have hB : tr T.H (T.nstar (a := a) (b := b) (some a)) ≤ tr T.H (ostar T.F a b a) := by
    refine tr_mono T.H fun x hx => ?_
    have h1 := (bwd_a_pos hab (p := x.1)).1 hx
    have := x.2.1 b
    exact ⟨by linarith, fun e => (hab e).elim⟩
  have hcov : tr T.H (ostar T.F a b a) ≤
      tr T.H (T.nstar (a := a) (b := b) none) ⊔ tr T.H (T.nstar (a := a) (b := b) (some a)) := by
    rw [← tr_sup]
    refine tr_mono T.H fun x hx => ?_
    have hxa : 0 < x.1 a := hx.1
    by_cases hb : 0 < x.1 b
    · exact Or.inl ((bwd_none_pos (a := a) (b := b) (p := x.1)).2 ⟨hxa, hb⟩)
    · have : x.1 b = 0 := le_antisymm (not_lt.1 hb) (x.2.1 b)
      exact Or.inr ((bwd_a_pos hab (p := x.1)).2 (by linarith))
  have hS : ConnFamily (splitFam (fun w => tr T.H (ostar T.F a b w)) a
      (tr T.H (T.nstar (a := a) (b := b) none)) (tr T.H (T.nstar (a := a) (b := b) (some a)))) := by
    rw [← T.fam_subdiv_eq_split hab]; exact (T.subdiv hab).connFamily_fam
  have h2 := reach_of_pull h1 (splitR a)
    (fun x => splitFam_le (U := fun w => tr T.H (ostar T.F a b w)) hA hB x)
    (split_pull_bijective (U := fun w => tr T.H (ostar T.F a b w)) hA hB hcov hO hS)
  exact reach_congr (T.fam_subdiv_eq_split hab).symm h2


end Tri
end StepCover
end CentralExtension.Cech.PL
