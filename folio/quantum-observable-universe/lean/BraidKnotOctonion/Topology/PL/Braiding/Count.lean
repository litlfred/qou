/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braided
import BraidKnotOctonion.PLVertexSlide

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# Counting the edges that do not turn positively

Alexander's braiding argument removes, one at a time, the edges of a polygonal link in `𝕜³`
that do not turn positively about the vertical axis. This file counts them and records how the
count changes under the moves the argument uses.

## What is a DEFINITION here

* `Polygon.badCount P` — the number of edges `[v i, v (next i)]` of `P` with
  `turn (v i) (v (next i)) ≤ 0`.
* `PolygonalLink.badCount L` — the sum over the components.

## What is a THEOREM here

* `Polygon.badCount_rotateBy` — re-indexing does not change the count.
* `Polygon.badCount_subdivideLast` — inserting `c` on the closing edge `[a, b]` replaces the
  contribution of `[a, b]` by those of `[a, c]` and `[c, b]`.
* `PolygonalLink.badCount_deltaMove`, `PolygonalLink.badCount_rotateComp` — the same for links.
* `PolygonalLink.carrier_deltaMove_subset` — after a Δ-move the link lies in the old link and the
  two new edges.
* `PolygonalLink.isBraided_of_badCount_eq_zero` — a link with no such edge is braided.
* `Polygon.rotateBy_v_val` — the vertices of the polygon re-indexed by `r`.

Ring arithmetic and the order only. No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

namespace Polygon

/-- The number of edges of `P` that do not turn positively about the vertical axis. -/
def badCount (P : Polygon 𝕜 (Fin 3 → 𝕜)) : ℕ :=
  (Finset.univ.filter fun i => turn (P.v i) (P.v (P.next i)) ≤ 0).card

lemma badCount_eq_sum (P : Polygon 𝕜 (Fin 3 → 𝕜)) :
    P.badCount = ∑ i, if turn (P.v i) (P.v (P.next i)) ≤ 0 then 1 else 0 := by
  rw [badCount, Finset.card_filter]

theorem badCount_rotate (P : Polygon 𝕜 (Fin 3 → 𝕜)) : P.rotate.badCount = P.badCount := by
  rw [badCount_eq_sum, badCount_eq_sum]
  (try simp only [rotate_v, rotate_next])
  exact Equiv.sum_comp (finRotate (P.n + 1))
    (fun i => if turn (P.v i) (P.v (P.next i)) ≤ 0 then 1 else 0)

theorem badCount_rotateBy (P : Polygon 𝕜 (Fin 3 → 𝕜)) (r : ℕ) :
    (P.rotateBy r).badCount = P.badCount := by
  induction r with
  | zero => rfl
  | succ r ih => rw [rotateBy, badCount_rotate, ih]

section rotate

variable {E : Type*} [AddCommGroup E] [Module 𝕜 E]

lemma rotateBy_n' (P : Polygon 𝕜 E) (r : ℕ) : (P.rotateBy r).n = P.n := by
  induction r with
  | zero => rfl
  | succ r ih => exact ih

/-- **The vertices after re-indexing by `r`**: vertex `j` is the old vertex `j + r`, mod the
number of vertices. -/
lemma rotateBy_v_val (P : Polygon 𝕜 E) (r : ℕ) (j : Fin ((P.rotateBy r).n + 1)) :
    (P.rotateBy r).v j = P.v ⟨(j.val + r) % (P.n + 1), Nat.mod_lt _ (Nat.succ_pos _)⟩ := by
  induction r with
  | zero =>
    show P.v j = _
    congr 1
    ext
    simp only [Nat.add_zero]
    exact (Nat.mod_eq_of_lt j.isLt).symm
  | succ r ih =>
    show (P.rotateBy r).v (finRotate _ j) = _
    rw [ih]
    congr 1
    ext
    simp only
    have hn : (P.rotateBy r).n = P.n := rotateBy_n' P r
    have hj : (finRotate ((P.rotateBy r).n + 1) j).val = (j.val + 1) % (P.n + 1) := by
      rw [finRotate_apply, Fin.val_add_one]
      split_ifs with h
      · have : j.val = (P.rotateBy r).n := by rw [h]; rfl
        rw [this, hn, Nat.mod_self]
      · have hlt : j.val + 1 < P.n + 1 := by
          have h1 := j.isLt
          have hne : j.val ≠ (P.rotateBy r).n := fun e => h (Fin.ext (by rw [Fin.val_last]; exact e))
          have hn1 : (P.rotateBy (r + 1)).n = P.n := rotateBy_n' P (r + 1)
          omega
        rw [Nat.mod_eq_of_lt hlt]
    rw [hj, Nat.mod_add_mod]
    congr 1
    omega

end rotate

/-- **Inserting a vertex on the closing edge.** The contribution of the closing edge `[a, b]` is
replaced by those of `[a, c]` and `[c, b]`. -/
theorem badCount_subdivideLast (P : Polygon 𝕜 (Fin 3 → 𝕜)) (c : Fin 3 → 𝕜) :
    (P.subdivideLast c).badCount + (if turn (P.v (Fin.last P.n)) (P.v 0) ≤ 0 then 1 else 0) =
      P.badCount + (if turn (P.v (Fin.last P.n)) c ≤ 0 then 1 else 0) +
        (if turn c (P.v 0) ≤ 0 then 1 else 0) := by
  set Q := P.subdivideLast c
  have hQ : Q.badCount = ∑ i : Fin (P.n + 1 + 1),
      if turn (Q.v i) (Q.v (Q.next i)) ≤ 0 then 1 else 0 := badCount_eq_sum Q
  rw [hQ, badCount_eq_sum, Fin.sum_univ_castSucc, Fin.sum_univ_castSucc,
    Fin.sum_univ_castSucc (n := P.n)]
  have h1 : ∀ k : Fin P.n, Q.next k.castSucc.castSucc = (P.next k.castSucc).castSucc :=
    fun k => P.subdivideLast_next_castSucc c (Fin.castSucc_lt_last k).ne
  have h0 : (0 : Fin (P.n + 2)) = (0 : Fin (P.n + 1)).castSucc := rfl
  simp only [Q, h1, subdivideLast_next_castSucc_last, subdivideLast_next_last,
    subdivideLast_v_castSucc, subdivideLast_v_last, next_last]
  rw [h0, subdivideLast_v_castSucc]
  ring

end Polygon

namespace PolygonalLink

/-- The number of edges of `L` that do not turn positively about the vertical axis. -/
def badCount (L : PolygonalLink 𝕜 (Fin 3 → 𝕜)) : ℕ := ∑ i, (L.comp i).badCount

lemma sum_badCount_update {k : ℕ} (f : Fin k → Polygon 𝕜 (Fin 3 → 𝕜)) (m : Fin k)
    (P : Polygon 𝕜 (Fin 3 → 𝕜)) :
    (∑ i, (Function.update f m P i).badCount) + (f m).badCount =
      (∑ i, (f i).badCount) + P.badCount := by
  have h : ∀ i, (Function.update f m P i).badCount =
      Function.update (fun j => (f j).badCount) m P.badCount i := fun i => by
    by_cases hi : i = m
    · subst hi; simp
    · simp [Function.update_of_ne hi]
  simp only [h]
  rw [Finset.sum_update_of_mem (Finset.mem_univ m), ← Finset.add_sum_erase _ _
    (Finset.mem_univ m)]
  rw [Finset.sdiff_singleton_eq_erase]
  ring

variable (L : PolygonalLink 𝕜 (Fin 3 → 𝕜))

theorem badCount_deltaMove (m : Fin L.k) (c : Fin 3 → 𝕜) (hca) (hcb) (hseg) (htri) :
    (L.deltaMove m c hca hcb hseg htri).badCount + (L.comp m).badCount =
      L.badCount + ((L.comp m).subdivideLast c).badCount :=
  sum_badCount_update L.comp m _

theorem badCount_rotateComp (m : Fin L.k) (r : ℕ) : (L.rotateComp m r).badCount = L.badCount := by
  have := sum_badCount_update L.comp m ((L.comp m).rotateBy r)
  rw [Polygon.badCount_rotateBy] at this
  exact Nat.add_right_cancel this

/-- After a Δ-move on component `m` with new vertex `c`, the link lies in the old link together
with the two new edges. -/
theorem carrier_deltaMove_subset (m : Fin L.k) (c : Fin 3 → 𝕜) (hca) (hcb) (hseg) (htri) :
    (L.deltaMove m c hca hcb hseg htri).carrier ⊆
      L.carrier ∪ segment 𝕜 ((L.comp m).v (Fin.last _)) c ∪ segment 𝕜 c ((L.comp m).v 0) := by
  intro z hz
  simp only [carrier, deltaMove, mem_iUnion] at hz
  obtain ⟨i, hi⟩ := hz
  by_cases him : i = m
  · subst him
    rw [Function.update_self, Polygon.carrier_subdivideLast] at hi
    rcases hi with (hi | hi) | hi
    · obtain ⟨_, ⟨k, rfl⟩, hk⟩ := hi
      exact Or.inl (Or.inl (L.comp_carrier_subset i ((L.comp i).edge_subset_carrier _ hk)))
    · exact Or.inl (Or.inr hi)
    · exact Or.inr hi
  · rw [Function.update_of_ne him] at hi
    exact Or.inl (Or.inl (L.comp_carrier_subset i hi))

/-- **A link with no edge of non-positive turn is braided.** -/
theorem isBraided_of_badCount_eq_zero (h : L.badCount = 0) : L.IsBraided := by
  intro i j
  have hi : (L.comp i).badCount = 0 :=
    (Finset.sum_eq_zero_iff.mp h) i (Finset.mem_univ i)
  rw [Polygon.badCount, Finset.card_eq_zero, Finset.filter_eq_empty_iff] at hi
  exact lt_of_not_ge (hi (Finset.mem_univ j))

end PolygonalLink

end QOU.MathlibExt.PL
