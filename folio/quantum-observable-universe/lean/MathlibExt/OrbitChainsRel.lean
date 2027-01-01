import MathlibExt.OrbitChainsBaseChange
import MathlibExt.PermSubdivision

/-!
# Relations between ordered simplices: change of the ring, and degenerate simplices

* `baseChange_mem_rel`: the relations go to relations under a change of the ring.
* `dS_mem_rel`: the boundary of a simplex with a repeated vertex is a relation. So degenerate simplices can be removed from a cycle modulo a group.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.OrbitChains

open Finsupp Equiv

/-- **Relations go to relations.** -/
theorem baseChange_mem_rel (R : Type) [CommRing R] (A : Type) [CommRing A] [Algebra R A] {G X : Type} [Group G] [MulAction G X] {n : ℕ} {c : C R X n}
    (hc : c ∈ rel R G X n) : baseChange R A n c ∈ rel A G X n := by
  have h1 : ∀ s : Fin n → X, baseChange R A n (single s 1) = single s 1 := fun s => by
    rw [baseChange_single, map_one, one_smul]
  have key : rel R G X n ≤ ((rel A G X n).restrictScalars R).comap (baseChange R A n) := by
    refine Submodule.span_le.2 ?_
    rintro _ ((⟨s, hs, rfl⟩ | ⟨s, g, rfl⟩) | ⟨s, π, rfl⟩)
    · show baseChange R A n _ ∈ rel A G X n
      rw [h1]; exact single_mem_rel hs
    · show baseChange R A n _ ∈ rel A G X n
      rw [map_sub, h1, h1]; exact smul_mem_rel s g
    · show baseChange R A n _ ∈ rel A G X n
      rw [map_sub, map_smul, h1, h1]
      have := perm_mem_rel (R := A) (G := G) s π
      rwa [← algebraMap_smul A ((Perm.sign π : ℤ) : R), map_intCast]
  exact key hc

/-- The boundary commutes with the change of the ring. -/
theorem baseChange_dS (R : Type) [CommRing R] (A : Type) [CommRing A] [Algebra R A] {X : Type} {n : ℕ} (s : Fin (n + 1) → X) :
    baseChange R A n (dS R s) = dS A s := by
  rw [dS, dS, map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [map_smul, baseChange_single, map_one, one_smul, ← algebraMap_smul A ((-1 : R) ^ (i : ℕ)), map_pow, map_neg, map_one]

/-- **A sum of simplices that is a cycle over `R`** modulo the group is a cycle over every algebra. -/
theorem d_sum_mem_rel (R : Type) [CommRing R] (A : Type) [CommRing A] [Algebra R A] {G X : Type} [Group G] [MulAction G X] {n : ℕ} {ι : Type*}
    {I : Finset ι} {c : ι → Fin (n + 1) → X} (hc : d R X n (∑ i ∈ I, single (c i) 1) ∈ rel R G X n) :
    d A X n (∑ i ∈ I, single (c i) 1) ∈ rel A G X n := by
  have h := baseChange_mem_rel R A hc
  simp only [map_sum, d_single, baseChange_dS] at h
  simpa only [map_sum, d_single] using h

/-- **The boundary of a degenerate simplex is a relation.** -/
theorem dS_mem_rel (R : Type) [CommRing R] (G : Type) [Group G] {X : Type} [MulAction G X] {n : ℕ} {s : Fin (n + 1) → X} (hs : ¬ Function.Injective s) :
    dS R s ∈ rel R G X n := by
  obtain ⟨i, j, hij, hne⟩ : ∃ i j, s i = s j ∧ i ≠ j := by
    simp only [Function.Injective, not_forall] at hs
    obtain ⟨i, j, h, h'⟩ := hs
    exact ⟨i, j, h, h'⟩
  -- the faces that contain both vertices are degenerate
  have h1 : ∀ k, k ≠ i ∧ k ≠ j → (-1 : R) ^ (k : ℕ) • single (s ∘ k.succAbove) (1 : R) ∈ rel R G X n := fun k hk => by
    refine Submodule.smul_mem _ _ (single_mem_rel fun hinj => ?_)
    obtain ⟨a, ha⟩ := Fin.exists_succAbove_eq hk.1.symm
    obtain ⟨b, hb⟩ := Fin.exists_succAbove_eq hk.2.symm
    refine hne ?_
    rw [← ha, ← hb, hinj (a₁ := a) (a₂ := b) (by simp only [Function.comp_apply, ha, hb, hij])]
  -- the other two are a permutation of each other
  have h2 : (-1 : R) ^ (i : ℕ) • single (s ∘ i.succAbove) (1 : R) + (-1 : R) ^ (j : ℕ) • single (s ∘ j.succAbove) (1 : R) ∈ rel R G X n := by
    obtain ⟨ρ, hρ, hsg⟩ := PermSubdivision.exists_face_perm (swap i j) i
    rw [swap_apply_left] at hρ hsg
    have e1 : s ∘ i.succAbove = (s ∘ j.succAbove) ∘ ρ := funext fun a => by
      have h3 : ∀ m, s (swap i j m) = s m := fun m => by
        rw [swap_apply_def]
        split_ifs with h4 h5
        · rw [h4, hij]
        · rw [h5, hij]
        · rfl
      show s (i.succAbove a) = s (j.succAbove (ρ a))
      rw [← hρ, h3]
    have e2 : (-1 : R) ^ (j : ℕ) = -((-1) ^ (i : ℕ) * ((Perm.sign ρ : ℤ) : R)) := by
      rw [Perm.sign_swap hne] at hsg
      have := congrArg (fun u : ℤˣ => ((u : ℤ) : R)) hsg
      push_cast at this
      linear_combination this
    have h3 := Submodule.smul_mem _ ((-1 : R) ^ (i : ℕ)) (perm_mem_rel (R := R) (G := G) (s ∘ j.succAbove) ρ)
    rwa [← e1, smul_sub, smul_smul, sub_eq_add_neg, ← neg_smul, ← e2] at h3
  haveI : DecidableEq (Fin (n + 1)) := inferInstance
  rw [dS, ← Finset.sum_erase_add _ _ (Finset.mem_univ i), ← Finset.sum_erase_add _ _ (Finset.mem_erase.2 ⟨hne.symm, Finset.mem_univ j⟩), add_assoc]
  refine Submodule.add_mem _ (Submodule.sum_mem _ fun k hk => h1 k ?_) (by rw [add_comm]; exact h2)
  rw [Finset.mem_erase, Finset.mem_erase] at hk
  exact ⟨hk.2.1, hk.1⟩

end MathlibExt.OrbitChains

end
