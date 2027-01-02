/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.ConnectedSum.WordPad
import QOU.BraidsAndKnots.GenBraid.Moves
import QOU.BraidsAndKnots.GenBraid.ConjMoves

set_option autoImplicit false

/-!
# Any strand of a closed braid can be moved to the outside

Every edge of the closure of a braid carries the same arcs as one of the closing arcs
(`GenBraid.exists_closing_arc`): follow the strand to the end of the braid. And the closing arc at
any level corresponds to the closing arc at the top level, or at the bottom level, of another word
with the same closure (`GeomBraid.exists_word_last`, `GeomBraid.exists_word_first`): put
`c c⁻¹` in front of the word, for `c` the crossing of the strand with its neighbour, and move `c`
to the back by conjugation.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

namespace GenBraid

open GeomBraid (lvl)

variable {n K : ℕ} {B : GenBraid n K}

/-- **Every edge of a closed braid carries the same arcs as a closing arc.** -/
theorem exists_closing_arc (hK : 0 < K) (hB : B.Distinct) {a b : Fin 3 → ℝ}
    (h : (a, b) ∈ (B.genClosure hB).dedges) :
    ∃ r, HostEquiv (B.genClosure hB) a b (B.genClosure hB) (B.closeS r) (B.closeT r) := by
  have hd := genClosure_dedges hB 1
  -- the edges of an arc
  have arc : ∀ (r : Fin n) (j : Fin 5), (rotV (B.x (Fin.last K)) 1 0 (lvl r) j,
      rotV (B.x (Fin.last K)) 1 0 (lvl r) (j + 1)) ∈ (B.genClosure hB).dedges := fun r j => by
    rw [hd]; exact ⟨.inr (r, j), rfl⟩
  have strip : ∀ (p : Fin n) (j : Fin K),
      (B.stripS (p, j), B.stripT (p, j)) ∈ (B.genClosure hB).dedges := fun p j => by
    rw [hd]; exact ⟨.inl (p, j), rfl⟩
  have arcs : ∀ (r : Fin n) (j : Fin 5), HostEquiv (B.genClosure hB)
      (rotV (B.x (Fin.last K)) 1 0 (lvl r) j) (rotV (B.x (Fin.last K)) 1 0 (lvl r) (j + 1))
      (B.genClosure hB) (B.closeS r) (B.closeT r) := fun r j => by
    have h2 := HostEquiv.next (arc r 1) (arc r 2)
    have h3 := h2.trans (HostEquiv.next (arc r 2) (arc r 3))
    fin_cases j
    · exact HostEquiv.next (arc r 0) (arc r 1)
    · exact .refl (arc r 1)
    · exact h2.symm
    · exact h3.symm
    · exact (h3.trans (HostEquiv.next (arc r 3) (arc r 4))).symm
  -- the pieces of a strand, from the last one back
  have strips : ∀ (i : ℕ) (p : Fin n) (j : Fin K), j.val + i + 1 = K →
      HostEquiv (B.genClosure hB) (B.stripS (p, j)) (B.stripT (p, j)) (B.genClosure hB)
        (B.closeS (B.perm p)) (B.closeT (B.perm p)) := by
    intro i
    induction i with
    | zero =>
      intro p j hj
      have e : B.stripT (p, j) = rotV (B.x (Fin.last K)) 1 0 (lvl (B.perm p)) 0 := by
        have : j.succ = Fin.last K := Fin.ext (by simp; omega)
        show B.vtx p j.succ = _
        rw [this, vtx_last]; rfl
      have h1 := strip p j
      have h2 := arcs (B.perm p) 0
      have h3 := arc (B.perm p) 0
      rw [e] at h1 ⊢
      exact (HostEquiv.next h1 h3).trans h2
    | succ i ih =>
      intro p j hj
      have h1 := strip p j
      have h2 := strip p ⟨j + 1, by omega⟩
      have h3 := ih p ⟨j + 1, by omega⟩ (by simp only; omega)
      exact (HostEquiv.next h1 h2).trans h3
  rw [hd] at h
  obtain ⟨⟨p, j⟩ | ⟨r, j⟩, e⟩ := h
  · obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
    exact ⟨B.perm p, strips (K - 1 - j) p j (by omega)⟩
  · obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
    exact ⟨r, arcs r j⟩

end GenBraid

namespace GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure GenBraid

variable {n : ℕ}

/-- **The closing arcs at level `r` of `w` and at level `r'` of `w'` correspond**, in two closed
braids that are Δ-equivalent. -/
def ArcEquiv (w : BraidWord n) (r : Fin n) (w' : BraidWord n) (r' : Fin n) : Prop :=
  DeltaEquiv (closureLink w) (closureLink w') ∧
    HostEquiv ((geomBraid w).genClosure (geomBraid_distinct w)) ((geomBraid w).closeS r)
      ((geomBraid w).closeT r) ((geomBraid w').genClosure (geomBraid_distinct w'))
      ((geomBraid w').closeS r') ((geomBraid w').closeT r')

lemma ArcEquiv.refl (w : BraidWord n) (r : Fin n) : ArcEquiv w r w r :=
  ⟨Relation.EqvGen.refl _, .refl (arc_mem _ r)⟩

lemma ArcEquiv.trans {w w' w'' : BraidWord n} {r r' r'' : Fin n} (h : ArcEquiv w r w' r')
    (h' : ArcEquiv w' r' w'' r'') : ArcEquiv w r w'' r'' :=
  ⟨Relation.EqvGen.trans _ _ _ h.1 h'.1, h.2.trans h'.2⟩

/-- **A strand changes places with its neighbour**: `w` and `c⁻¹ w c`. -/
theorem arcEquiv_swap (w : BraidWord n) (hw : w ≠ []) (c : BraidCrossing n) (r : Fin n) :
    ArcEquiv w r (flip c :: w ++ [c]) (crossingSwap c r) := by
  have h1 := (rII_genClosure [] w c).2 (by simpa using hw)
  have h2 := conj_genClosure c (flip c :: w)
  refine ⟨?_, (h1.2 r).trans (h2.2 r)⟩
  rw [closureLink_eq_genClosure, closureLink_eq_genClosure]
  exact Relation.EqvGen.trans _ _ _ h1.1 h2.1

/-- **Any strand can be moved to the last position.** -/
theorem exists_word_last {k : ℕ} (w : BraidWord (k + 1)) (hw : w ≠ []) (r : Fin (k + 1)) :
    ∃ w' : BraidWord (k + 1), w' ≠ [] ∧ ArcEquiv w r w' (Fin.last k) := by
  obtain ⟨i, hi⟩ : ∃ i, r.val + i = k := ⟨k - r, by omega⟩
  induction i generalizing w r with
  | zero =>
    obtain rfl : r = Fin.last k := Fin.ext (by simpa using hi)
    exact ⟨w, hw, .refl w _⟩
  | succ i ih =>
    let c : BraidCrossing (k + 1) := ⟨⟨r, by omega⟩, true⟩
    have e : crossingSwap c r = ⟨r + 1, by omega⟩ :=
      GenBraid.swap_lo c
    obtain ⟨w', hw', h⟩ := ih (flip c :: w ++ [c]) (by simp) ⟨r + 1, by omega⟩ (by simp only; omega)
    exact ⟨w', hw', (e ▸ arcEquiv_swap w hw c r).trans h⟩

/-- **Any strand can be moved to the first position.** -/
theorem exists_word_first {k : ℕ} (w : BraidWord (k + 1)) (hw : w ≠ []) (r : Fin (k + 1)) :
    ∃ w' : BraidWord (k + 1), w' ≠ [] ∧ ArcEquiv w r w' 0 := by
  obtain ⟨i, hi⟩ : ∃ i, r.val = i := ⟨_, rfl⟩
  induction i generalizing w r with
  | zero =>
    obtain rfl : r = 0 := Fin.ext hi
    exact ⟨w, hw, .refl w _⟩
  | succ i ih =>
    let c : BraidCrossing (k + 1) := ⟨⟨i, by omega⟩, true⟩
    have e0 : r = hiIdx c.gen := Fin.ext hi
    have e : crossingSwap c r = ⟨i, by omega⟩ :=
      (congrArg _ e0).trans (GenBraid.swap_hi c)
    obtain ⟨w', hw', h⟩ := ih (flip c :: w ++ [c]) (by simp) ⟨i, by omega⟩ rfl
    exact ⟨w', hw', (e ▸ arcEquiv_swap w hw c r).trans h⟩

/-- **The closing arcs of a word that is not empty and of the word with straight pieces after it
correspond.** -/
theorem strandEquiv_padBraid (w : BraidWord n) (hw : w ≠ []) (K : ℕ) (h : 2 * w.length ≤ K) :
    StrandEquiv (geomBraid_distinct w) (padBraid_distinct w K h) :=
  strandEquiv_stutter' _ _ (by have := List.length_pos_of_ne_nil hw; omega) (2 * w.length) le_rfl
    (K - 2 * w.length) (by omega) _ _ (padBraid_eq_stutter w K h) rfl

/-- **Every closed braid with a marked edge is a closed braid with a marked arc**, in the picture
with one straight piece after the word. The word is not empty when it has two or more strands. -/
theorem exists_marked_arc {L : PolygonalLink ℝ (Fin 3 → ℝ)} {w : BraidWord n}
    (h : DeltaEquiv L (closureLink w)) {a b : Fin 3 → ℝ} (hab : (a, b) ∈ L.dedges) :
    ∃ (k : ℕ) (w' : BraidWord (k + 1)) (r : Fin (k + 1)), DeltaEquiv L (closureLink w') ∧
      (w' = [] → k = 0) ∧
      HostEquiv L a b ((padBraid w' (2 * w'.length + 1) (by omega)).genClosure
        (padBraid_distinct w' _ _)) ((padBraid w' (2 * w'.length + 1) (by omega)).closeS r)
        ((padBraid w' (2 * w'.length + 1) (by omega)).closeT r) := by
  have key : ∀ (w : BraidWord n), DeltaEquiv L (closureLink w) → ∃ r : Fin n,
      HostEquiv L a b ((padBraid w (2 * w.length + 1) (by omega)).genClosure
        (padBraid_distinct w _ _)) ((padBraid w (2 * w.length + 1) (by omega)).closeS r)
        ((padBraid w (2 * w.length + 1) (by omega)).closeT r) := fun w h => by
    obtain ⟨a', b', h1, h2⟩ := (exists_hostEquiv (Relation.EqvGen.trans _ _ _ h
      (deltaEquiv_padBraid w (2 * w.length + 1) (by omega)))).1 a b hab
    obtain ⟨r, h3⟩ := exists_closing_arc (Nat.succ_pos _) _ h1
    exact ⟨r, h2.trans h3⟩
  obtain ⟨r, hr⟩ := key w h
  obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by have := r.isLt; omega⟩
  by_cases hw : w = [] ∧ k ≠ 0
  · obtain ⟨rfl, hk⟩ := hw
    let c : BraidCrossing (k + 1) := ⟨⟨0, by omega⟩, true⟩
    have h' : DeltaEquiv L (closureLink [c, flip c]) :=
      Relation.EqvGen.trans _ _ _ h (Relation.EqvGen.symm _ _ (by
        simpa [DeltaEquiv] using closureLink_rII [] [] c))
    obtain ⟨r', hr'⟩ := key _ h'
    exact ⟨k, [c, flip c], r', h', by simp, hr'⟩
  · exact ⟨k, w, r, h, fun e => by by_contra hk; exact hw ⟨e, hk⟩, hr⟩

end GeomBraid

end QOU.MathlibExt.PL
