-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.ConnectedSum.DirectedEdges

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# Reversing chosen components of a polygonal link

* `Polygon.rev` : the polygon with its vertices in the opposite order,
* `PolygonalLink.revComps L s` : the link `L` with component `i` reversed when `s i` holds,
* `mem_dedges_revComps` : its directed edges.
-/

namespace QOU.MathlibExt.PL

open Set

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E : Type*} [AddCommGroup E] [Module 𝕜 E] [NoZeroSMulDivisors 𝕜 E]

namespace Polygon

variable (P : Polygon 𝕜 E)

/-- The polygon with its vertices in the opposite order. -/
def rev : Polygon 𝕜 E where
  n := P.n
  two_le := P.two_le
  v := P.v ∘ Fin.rev

lemma rev_v (i : Fin (P.n + 1)) : P.rev.v i = P.v i.rev := rfl

lemma next_rev_next (i : Fin (P.n + 1)) : P.next (Fin.rev (P.rev.next i)) = Fin.rev i := by
  apply Fin.ext
  have h1 := P.next_val_eq_mod (Fin.rev (P.rev.next i))
  have h2 := P.rev.next_val_eq_mod i
  have hi : i.val < P.n + 1 := i.isLt
  change (P.rev.next i).val = (i.val + 1) % (P.n + 1) at h2
  rw [h1, Fin.val_rev, Fin.val_rev, h2]
  rcases Nat.lt_or_ge (i.val + 1) (P.n + 1) with h | h
  · rw [Nat.mod_eq_of_lt h, Nat.mod_eq_of_lt (by omega)]; omega
  · have : i.val + 1 = P.n + 1 := by omega
    rw [this, Nat.mod_self]
    simp only [Nat.zero_add, Nat.add_sub_cancel, Nat.mod_self]
    omega

lemma edge_rev (i : Fin (P.n + 1)) : P.rev.edge i = P.edge (Fin.rev (P.rev.next i)) := by
  unfold edge
  rw [next_rev_next, segment_symm]
  rfl

lemma carrier_rev : P.rev.carrier = P.carrier := by
  ext x
  simp only [carrier, mem_iUnion]
  constructor
  · rintro ⟨i, h⟩; exact ⟨_, P.edge_rev i ▸ h⟩
  · rintro ⟨i, h⟩
    obtain ⟨j, hj⟩ := P.rev.next_surjective (Fin.rev i)
    refine ⟨j, ?_⟩
    rw [edge_rev, hj, Fin.rev_rev]
    exact h

lemma isSimple_rev {P : Polygon 𝕜 E} (h : P.IsSimple) : P.rev.IsSimple := by
  refine ⟨h.1.comp Fin.rev_injective, fun i j hij => ?_⟩
  have hne : Fin.rev (P.rev.next i) ≠ Fin.rev (P.rev.next j) := fun e =>
    hij (P.rev.next_injective (Fin.rev_injective e))
  have two : ∀ {i j : Fin (P.n + 1)}, j = P.rev.next i → i ≠ P.rev.next j := fun {i j} e e' =>
    P.rev.next_next_ne i (by rw [← e, ← e'])
  have key : ∀ i j : Fin (P.n + 1), Fin.rev (P.rev.next i) = P.next (Fin.rev (P.rev.next j)) ↔
      j = P.rev.next i := fun i j => by
    rw [next_rev_next, Fin.rev_inj]; exact eq_comm
  rw [edge_rev, edge_rev, h.2 _ _ hne]
  by_cases h1 : j = P.rev.next i
  · rw [if_neg fun e => two h1 ((key j i).1 e), if_pos ((key i j).2 h1), if_pos h1, h1]; rfl
  · by_cases h2 : i = P.rev.next j
    · rw [if_pos ((key j i).2 h2), if_neg h1, if_pos h2, h2]; rfl
    · rw [if_neg fun e => h2 ((key j i).1 e), if_neg fun e => h1 ((key i j).1 e), if_neg h1, if_neg h2]

lemma mem_dedges_rev {a b : E} : (a, b) ∈ P.rev.dedges ↔ (b, a) ∈ P.dedges := by
  constructor
  · rintro ⟨i, h⟩
    refine ⟨Fin.rev (P.rev.next i), ?_⟩
    rw [next_rev_next]
    exact Prod.ext (congrArg Prod.snd h) (congrArg Prod.fst h)
  · rintro ⟨i, h⟩
    obtain ⟨j, hj⟩ := P.rev.next_surjective (Fin.rev i)
    have hi : i = Fin.rev (P.rev.next j) := by rw [hj, Fin.rev_rev]
    refine ⟨j, ?_⟩
    rw [hi, next_rev_next] at h
    exact Prod.ext (congrArg Prod.snd h) (congrArg Prod.fst h)

end Polygon

namespace PolygonalLink

variable (L : PolygonalLink 𝕜 E) (s : Fin L.k → Prop) [DecidablePred s]

/-- **The link with the chosen components reversed.** -/
def revComps : PolygonalLink 𝕜 E where
  k := L.k
  comp i := if s i then (L.comp i).rev else L.comp i
  simple i := by
    split_ifs
    exacts [Polygon.isSimple_rev (L.simple i), L.simple i]
  disjoint i j h := by
    have c : ∀ i, (if s i then (L.comp i).rev else L.comp i).carrier = (L.comp i).carrier := fun i => by
      split_ifs
      exacts [(L.comp i).carrier_rev, rfl]
    beta_reduce
    rw [c, c]
    exact L.disjoint h

lemma mem_dedges_revComps {a b : E} : (a, b) ∈ (L.revComps s).dedges ↔
    ∃ i, (s i ∧ (b, a) ∈ (L.comp i).dedges) ∨ (¬ s i ∧ (a, b) ∈ (L.comp i).dedges) := by
  change (∃ i, (a, b) ∈ (if s i then (L.comp i).rev else L.comp i).dedges) ↔ _
  refine exists_congr fun i => ?_
  by_cases h : s i
  · simp [h, Polygon.mem_dedges_rev]
  · simp [h]

end PolygonalLink

end QOU.MathlibExt.PL
