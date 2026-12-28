import MathlibExt.OrbitChainsRel

/-!
# Integral chains are sums of simplices, up to relations

* `d_mem_rel`: the boundary of a relation is a relation.
* `exists_sum_sub_mem_rel`: every integral chain of tuples of at least two points is a sum of tuples of different points, all with coefficient `1`, up to
  translates and signed permutations.
* `linearCombination_eq_zero_of_mem_rel`: an invariant alternating function vanishes on the relations.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.OrbitChains

open Finsupp Equiv

variable {R : Type} [CommRing R] {G : Type} [Group G] {X : Type} [MulAction G X]

/-- **The boundary of a relation is a relation.** -/
theorem d_mem_rel {n : ℕ} {c : C R X (n + 1)} (hc : c ∈ rel R G X (n + 1)) : d R X n c ∈ rel R G X n := by
  have key : rel R G X (n + 1) ≤ (rel R G X n).comap (d R X n) := by
    refine Submodule.span_le.2 ?_
    rintro _ ((⟨s, hs, rfl⟩ | ⟨s, g, rfl⟩) | ⟨s, π, rfl⟩)
    · show d R X n (single s 1) ∈ rel R G X n
      rw [d_single]; exact dS_mem_rel R G hs
    · show d R X n (single (g • s) 1 - single s 1) ∈ rel R G X n
      rw [map_sub, d_single, d_single, dS, dS, ← Finset.sum_sub_distrib]
      refine Submodule.sum_mem _ fun i _ => ?_
      rw [← smul_sub]
      exact Submodule.smul_mem _ _ (smul_mem_rel (s ∘ i.succAbove) g)
    · show d R X n (single (s ∘ π) 1 - ((Perm.sign π : ℤ) : R) • single s 1) ∈ rel R G X n
      rw [map_sub, map_smul, d_single, d_single, dS, dS, Finset.smul_sum, ← Equiv.sum_comp π fun i => ((Perm.sign π : ℤ) : R) •
        (-1 : R) ^ (i : ℕ) • single (s ∘ i.succAbove) (1 : R), ← Finset.sum_sub_distrib]
      refine Submodule.sum_mem _ fun i _ => ?_
      obtain ⟨ρ, hρ, hsg⟩ := PermSubdivision.exists_face_perm π i
      have e1 : (s ∘ π) ∘ i.succAbove = (s ∘ (π i).succAbove) ∘ ρ := funext fun a => congrArg s (hρ a)
      have e2 : ((Perm.sign π : ℤ) : R) * (-1) ^ ((π i : Fin (n + 1)) : ℕ) = (-1) ^ (i : ℕ) * ((Perm.sign ρ : ℤ) : R) := by
        have := congrArg (fun u : ℤˣ => ((u : ℤ) : R)) hsg
        push_cast at this
        linear_combination -this
      rw [e1, smul_smul, e2, ← smul_smul, ← smul_sub]
      exact Submodule.smul_mem _ _ (perm_mem_rel (s ∘ (π i).succAbove) ρ)
  exact key hc

/-- **An invariant alternating function vanishes on the relations.** -/
theorem linearCombination_eq_zero_of_mem_rel {V : Type*} [AddCommGroup V] [Module R V] {n : ℕ} {F : (Fin n → X) → V}
    (h1 : ∀ s : Fin n → X, ¬ Function.Injective s → F s = 0) (h2 : ∀ (g : G) s, F (g • s) = F s)
    (h3 : ∀ (s : Fin n → X) (π : Perm (Fin n)), F (s ∘ π) = ((Perm.sign π : ℤ) : R) • F s) {c : C R X n} (hc : c ∈ rel R G X n) :
    linearCombination R F c = 0 := by
  have key : rel R G X n ≤ LinearMap.ker (linearCombination R F) := by
    refine Submodule.span_le.2 ?_
    rintro _ ((⟨s, hs, rfl⟩ | ⟨s, g, rfl⟩) | ⟨s, π, rfl⟩)
    · show linearCombination R F (single s 1) = 0
      rw [linearCombination_single, one_smul, h1 s hs]
    · show linearCombination R F (single (g • s) 1 - single s 1) = 0
      rw [map_sub, linearCombination_single, linearCombination_single, one_smul, one_smul, h2, sub_self]
    · show linearCombination R F (single (s ∘ π) 1 - ((Perm.sign π : ℤ) : R) • single s 1) = 0
      rw [map_sub, map_smul, linearCombination_single, linearCombination_single, one_smul, one_smul, h3, sub_self]
  exact key hc

variable (G) in
/-- **Every integral chain is a sum of simplices**, up to translates and signed permutations. -/
theorem exists_sum_sub_mem_rel {n : ℕ} (z : C ℤ X (n + 2)) : ∃ (m : ℕ) (c : Fin m → Fin (n + 2) → X), (∀ i, Function.Injective (c i)) ∧
    z - ∑ i, single (c i) 1 ∈ rel ℤ G X (n + 2) := by
  let P : C ℤ X (n + 2) → Prop := fun z => ∃ l : List (Fin (n + 2) → X), (∀ s ∈ l, Function.Injective s) ∧
    z - (l.map fun s => single s (1 : ℤ)).sum ∈ rel ℤ G X (n + 2)
  have hadd : ∀ z z', P z → P z' → P (z + z') := by
    rintro z z' ⟨l, hl, h⟩ ⟨l', hl', h'⟩
    refine ⟨l ++ l', fun s hs => (List.mem_append.1 hs).elim (hl s) (hl' s), ?_⟩
    have := Submodule.add_mem _ h h'
    rwa [List.map_append, List.sum_append, add_sub_add_comm]
  have hone : ∀ s, P (single s 1) := fun s => by
    by_cases hs : Function.Injective s
    · exact ⟨[s], fun t ht => (List.mem_singleton.1 ht) ▸ hs, by simp⟩
    · exact ⟨[], fun t ht => (List.not_mem_nil ht).elim, by simpa using single_mem_rel hs⟩
  have hneg : ∀ s, P (-single s 1) := fun s => by
    obtain ⟨l, hl, h⟩ := hone (s ∘ swap 0 1)
    refine ⟨l, hl, ?_⟩
    have h1 := perm_mem_rel (R := ℤ) (G := G) s (swap 0 1)
    rw [Perm.sign_swap (by simp)] at h1
    have h2 := Submodule.sub_mem _ h h1
    have e : -single s (1 : ℤ) - (l.map fun s => single s (1 : ℤ)).sum = single (s ∘ swap 0 1) 1 - (l.map fun s => single s (1 : ℤ)).sum -
        (single (s ∘ swap 0 1) 1 - (((-1 : ℤˣ) : ℤ) : ℤ) • single s 1) := by
      rw [Units.val_neg, Units.val_one, neg_smul, one_smul]; abel
    rw [e]; exact h2
  have hall : P z := by
    induction z using Finsupp.induction_linear with
    | zero => exact ⟨[], fun t ht => (List.not_mem_nil ht).elim, by simp⟩
    | add z z' h h' => exact hadd z z' h h'
    | single s a =>
      induction a using Int.induction_on with
      | zero => rw [single_zero]; exact ⟨[], fun t ht => (List.not_mem_nil ht).elim, by simp⟩
      | succ k h => rw [single_add]; exact hadd _ _ h (hone s)
      | pred k h => rw [single_sub, sub_eq_add_neg]; exact hadd _ _ h (hneg s)
  obtain ⟨l, hl, h⟩ := hall
  refine ⟨l.length, l.get, fun i => hl _ (l.get_mem i), ?_⟩
  have e : ∑ i, single (l.get i) (1 : ℤ) = (l.map fun s => single s (1 : ℤ)).sum := by
    rw [← List.sum_ofFn, ← Function.comp_def (fun s => single s (1 : ℤ)) l.get, ← List.map_ofFn, List.ofFn_get]
  rwa [e]

end MathlibExt.OrbitChains

end
