import Mathlib.Data.Nat.Choose.Sum

/-!
# The alternating face count of the boundary of a simplex

The boundary of the `(n + 1)`-simplex on the vertex set `Fin (n + 2)` has as faces the proper
subsets of the vertex set. The alternating count of its nonempty faces is `1 + (-1)^n`
(`sum_proper`): the alternating sum over all subsets vanishes, and the empty set and the whole
vertex set are left out.
-/

set_option autoImplicit false

namespace MathlibExt.SphereFaceCount

open Finset

/-- The faces of the boundary of the simplex on `Fin (n + 2)`: the proper subsets. -/
def properFaces (n : ℕ) : Finset (Finset (Fin (n + 2))) :=
  (univ : Finset (Fin (n + 2))).powerset.erase univ

theorem sum_proper (n : ℕ) :
    ∑ T ∈ (univ : Finset (Fin (n + 2))).powerset,
      (if T.Nonempty ∧ ∃ f ∈ properFaces n, T ⊆ f then (-1 : ℤ) ^ (T.card + 1) else 0) =
      1 + (-1) ^ n := by
  have hne : (∅ : Finset (Fin (n + 2))) ≠ univ := fun h =>
    absurd (h ▸ mem_univ (0 : Fin (n + 2))) (notMem_empty _)
  have key : ∀ T : Finset (Fin (n + 2)),
      (if T.Nonempty ∧ ∃ f ∈ properFaces n, T ⊆ f then (-1 : ℤ) ^ (T.card + 1) else 0) =
        (-1) ^ (T.card + 1) - (if T = ∅ then (-1) ^ (T.card + 1) else 0) -
          (if T = univ then (-1) ^ (T.card + 1) else 0) := by
    intro T
    have hiff : (T.Nonempty ∧ ∃ f ∈ properFaces n, T ⊆ f) ↔ T ≠ ∅ ∧ T ≠ univ := by
      constructor
      · rintro ⟨hT, f, hf, hTf⟩
        refine ⟨hT.ne_empty, fun h => ?_⟩
        rw [h] at hTf
        exact (mem_erase.1 hf).1 (eq_univ_of_forall fun x => hTf (mem_univ x))
      · rintro ⟨h1, h2⟩
        exact ⟨nonempty_iff_ne_empty.2 h1, T, mem_erase.2 ⟨h2, mem_powerset.2 (subset_univ T)⟩,
          subset_rfl⟩
    by_cases h1 : T = ∅
    · subst h1
      simp [hne]
    · by_cases h2 : T = univ
      · subst h2
        simp [hne.symm, nonempty_iff_ne_empty, properFaces]
      · rw [if_pos (hiff.2 ⟨h1, h2⟩), if_neg h1, if_neg h2]
        ring
  rw [sum_congr rfl fun T _ => key T, sum_sub_distrib, sum_sub_distrib, sum_ite_eq',
    sum_ite_eq', if_pos (empty_mem_powerset _), if_pos (mem_powerset.2 subset_rfl)]
  have h0 : ∑ T ∈ (univ : Finset (Fin (n + 2))).powerset, (-1 : ℤ) ^ (T.card + 1) = 0 := by
    simp only [pow_succ, ← sum_mul, sum_powerset_neg_one_pow_card_of_nonempty univ_nonempty,
      zero_mul]
  rw [h0, card_empty, card_univ, Fintype.card_fin]
  ring

end MathlibExt.SphereFaceCount
