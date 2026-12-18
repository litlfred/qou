/-
Copyright (c) 2026 Carl Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.

# A₅ cannot move fewer than five things

Group-theory steps for bean `qou-60sp` (abelian A₅-equivariant braid images of
π₁(Bring), audit `docs/audits/2026-12-14-bring-theta-abelian-images.md`).

* `hom_eq_one_of_card_lt`: every homomorphism from A₅ to a finite group of order
  less than 60 is trivial (A₅ is simple of order 60).
* `perm_hom_eq_one`: in particular A₅ acts trivially on any set of at most four points.
* `index_ge_five_of_ne_top`: a proper subgroup of A₅ has index at least 5, so every
  non-trivial orbit of a group that maps onto A₅ through the stabiliser has at least
  five points.
* `card_le_of_pairwise_disjoint`: k pairwise disjoint subsets of `Fin n`, each with at
  least m elements, force `k * m ≤ n`; with k = 5, m = 2 this is `n ≥ 10`.

No measured values enter; everything is finite group theory and counting.
-/
import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.GroupTheory.Index
import Mathlib.GroupTheory.GroupAction.Quotient
import Mathlib.Data.Fintype.Perm
import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple

namespace alternatingGroup

open Equiv

/-- The order of A₅ is 60. -/
theorem card_A5 : Fintype.card (alternatingGroup (Fin 5)) = 60 := by
  have h := two_mul_card_alternatingGroup (α := Fin 5)
  rw [Fintype.card_perm, Fintype.card_fin] at h
  have : (Nat.factorial 5) = 120 := by decide
  omega

/-- Every homomorphism from A₅ to a finite group of order less than 60 is trivial. -/
theorem hom_eq_one_of_card_lt {H : Type*} [Group H] [Fintype H]
    (hH : Fintype.card H < 60) (φ : alternatingGroup (Fin 5) →* H) : φ = 1 := by
  have hs : IsSimpleGroup (alternatingGroup (Fin 5)) := alternatingGroup.isSimpleGroup_five
  rcases hs.eq_bot_or_eq_top_of_normal φ.ker inferInstance with h | h
  · exfalso
    have hinj : Function.Injective φ := (MonoidHom.ker_eq_bot_iff φ).1 h
    have := Fintype.card_le_of_injective φ hinj
    rw [card_A5] at this
    omega
  · ext g
    have : g ∈ φ.ker := h ▸ Subgroup.mem_top g
    simpa using this

/-- A₅ acts trivially on any set with at most four points. -/
theorem perm_hom_eq_one {X : Type*} [Fintype X] [DecidableEq X]
    (hX : Fintype.card X ≤ 4) (φ : alternatingGroup (Fin 5) →* Perm X) : φ = 1 := by
  apply hom_eq_one_of_card_lt _ φ
  rw [Fintype.card_perm]
  have : (Fintype.card X).factorial ≤ (4 : ℕ).factorial := Nat.factorial_le hX
  have h4 : (4 : ℕ).factorial = 24 := by decide
  omega

/-- A proper subgroup of A₅ has index at least 5. Decidable equality on the
coset space is taken as a hypothesis rather than supplied classically. -/
theorem index_ge_five_of_ne_top (K : Subgroup (alternatingGroup (Fin 5)))
    [DecidableEq (alternatingGroup (Fin 5) ⧸ K)] (hK : K ≠ ⊤) : 5 ≤ K.index := by
  by_contra hlt
  push_neg at hlt
  apply hK
  letI : Fintype (alternatingGroup (Fin 5) ⧸ K) := Fintype.ofFinite _
  have hcard : Fintype.card (alternatingGroup (Fin 5) ⧸ K) ≤ 4 := by
    rw [← Nat.card_eq_fintype_card, ← Subgroup.index]
    omega
  have hφ := perm_hom_eq_one hcard (MulAction.toPermHom _ (alternatingGroup (Fin 5) ⧸ K))
  rw [eq_top_iff]
  intro g _
  have h1 : (MulAction.toPermHom _ (alternatingGroup (Fin 5) ⧸ K)) g
      (QuotientGroup.mk 1) = QuotientGroup.mk 1 := by
    rw [hφ]; rfl
  have h2 : (QuotientGroup.mk (g * 1) : alternatingGroup (Fin 5) ⧸ K)
      = QuotientGroup.mk 1 := h1
  rw [QuotientGroup.eq] at h2
  simpa using h2

end alternatingGroup

namespace Finset

/-- k pairwise disjoint subsets of `Fin n`, each of size at least m, force `k * m ≤ n`. -/
theorem card_le_of_pairwise_disjoint {n k m : ℕ} (s : Fin k → Finset (Fin n))
    (hdisj : Pairwise (Function.onFun Disjoint s)) (hcard : ∀ i, m ≤ (s i).card) :
    k * m ≤ n := by
  have hU : (Finset.univ.biUnion s).card = ∑ i, (s i).card :=
    Finset.card_biUnion (fun i _ j _ hij => hdisj hij)
  have hsum : k * m ≤ ∑ i, (s i).card := by
    calc k * m = ∑ _i : Fin k, m := by simp
      _ ≤ ∑ i, (s i).card := Finset.sum_le_sum (fun i _ => hcard i)
  have hle : (Finset.univ.biUnion s).card ≤ n := by
    simpa using Finset.card_le_univ (Finset.univ.biUnion s)
  omega

/-- Five pairwise disjoint subsets of `Fin n`, each with at least two elements,
force `n ≥ 10`: five reduction curves with disjoint insides holding at least two
punctures each need at least ten strands. -/
theorem ten_le_of_five_disjoint_pairs {n : ℕ} (s : Fin 5 → Finset (Fin n))
    (hdisj : Pairwise (Function.onFun Disjoint s)) (hcard : ∀ i, 2 ≤ (s i).card) :
    10 ≤ n :=
  card_le_of_pairwise_disjoint s hdisj hcard

/-- Five pairwise disjoint subsets of `Fin n`, each with at least three elements,
force `n ≥ 15`: five components carrying a pseudo-Anosov (each needs at least three
punctures inside its outer curve) need at least fifteen strands. -/
theorem fifteen_le_of_five_disjoint_triples {n : ℕ} (s : Fin 5 → Finset (Fin n))
    (hdisj : Pairwise (Function.onFun Disjoint s)) (hcard : ∀ i, 3 ≤ (s i).card) :
    15 ≤ n :=
  card_le_of_pairwise_disjoint s hdisj hcard

end Finset
