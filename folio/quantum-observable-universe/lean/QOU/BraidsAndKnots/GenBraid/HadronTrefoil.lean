/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.ClosureLinkingNumber
import BraidKnotOctonion.Topology.PL.GenBraid.CycleEdges
import QOU.BraidsAndKnots.GenBraid.Conjugation
import QOU.Transcendental.BraidKnotOctonion.UnknotReal.PolygonalLinkSingleK

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# Each component of the hadron closure is a left-handed trefoil

`hadronWord = σ₁⁻³ σ₂⁻² σ₃⁻³ ∈ B₄` (`ClosureLinkingNumber`) closes to a link of two components:
the strands `{1, 2}` and the strands `{3, 4}`. Each of the two, taken alone, is the closure of
`σ₁⁻³ ∈ B₂`, the left-handed trefoil `leftTrefoil`.

## Why

Take one component, say the one through the strands `{1, 2}`. Its edges are the strip pieces of
its two strands and their two closing arcs (`GenBraid.comp_dedges_level`): it is the closure of
the braid on those two strands, with the arcs at the levels the strands have in `B₄`. The other
two strands are gone, so nothing else is in the way, and a single straight-line family of closed
braids (`LevelClosure.mix`) moves it to the closure of a braid on two strands at the standard
levels:

* for `{1, 2}`, the three crossings `σ₁⁻¹` are kept, and the excursion of the second strand out
  to position `3` and back during the clasp `σ₂⁻²` is pulled straight. Along the way the first
  strand stays at `y = -1` and the second at `y ≤ -2`, so they never meet;
* for `{3, 4}`, the strands are moved up to the levels `1, 2`, the excursion of the first one to
  position `2` during the clasp is pulled straight, and the three crossings `σ₃⁻¹` are kept, now
  as `σ₁⁻¹`. During the clasp the two strands keep their order in `y`; during the crossings the
  whole picture is translated (`LevelClosure.distinct_mix`).

The braid reached repeats breakpoints of the picture of `σ₁⁻³` (after the crossings for the
first component, before them for the second), so its closure is the closure of `σ₁⁻³`
(`GenBraid.deltaEquiv_stutter_all'`).

## What is a DEFINITION here

* `GeomBraid.leftTrefoilWord` : `σ₁⁻³ ∈ B₂`.
* `GeomBraid.leftTrefoil` : its closure, the left-handed trefoil.

## What is a THEOREM here

* `GeomBraid.single_deltaEquiv_of` : one component of the hadron closure is the trefoil, given
  the straight-line family that moves it there.
* `GeomBraid.single_closureComp_hadronWord_zero`, `GeomBraid.single_closureComp_hadronWord_two` :
  the components through the strands `{1, 2}` and `{3, 4}`.
* `GeomBraid.closureLink_hadronWord_comp_trefoil` : **every component of the closure of
  `σ₁⁻³ σ₂⁻² σ₃⁻³`, as a knot on its own, is Δ-equivalent to the left-handed trefoil.**

No `sorry`, no axiom, no empirical input.

## Literature

Deleting strands from a closed braid whose permutation does not mix them with the rest leaves
the closure of the braid on the remaining strands; see J. S. Birman, *Braids, Links, and Mapping
Class Groups*, Ann. of Math. Studies 82, Princeton 1974, §1.4 (pure braids and the forgetful
maps). The closure of `σ₁⁻³` is the left-handed trefoil: Rolfsen, *Knots and Links*, 1976, §10.
-/

namespace QOU.MathlibExt.PL

open Set
open QOU.BraidKnot QOU.Knot.BraidClosure
open LevelClosure (lS lT mixP mixF ArcSep ShiftOn BelowOn)

namespace GeomBraid

/-- `σ₁⁻³` in `B₂` (generator index zero-based). -/
def leftTrefoilWord : BraidWord 2 := [⟨0, false⟩, ⟨0, false⟩, ⟨0, false⟩]

/-- **The left-handed trefoil**, the closure of `σ₁⁻³`. -/
noncomputable def leftTrefoil : PolygonalLink ℝ (Fin 3 → ℝ) := closureLink leftTrefoilWord

lemma endPerm_leftTrefoilWord : endPerm leftTrefoilWord = Equiv.swap 0 1 := by decide

lemma hadron_len : 2 * leftTrefoilWord.length + 10 = 2 * hadronWord.length := rfl

lemma hadron_len1 : 2 * hadronWord.length + 1 = 2 * leftTrefoilWord.length + 10 + 1 := rfl

/-- The picture of `σ₁⁻³` with breakpoint `b` repeated ten times, drawn with the breakpoints of
the picture of `hadronWord`. -/
noncomputable def trefStut (b : ℕ) (hb : b ≤ 2 * leftTrefoilWord.length) :
    GenBraid 2 (2 * hadronWord.length) where
  x := (geomBraid hadronWord).x
  x_strictMono := (geomBraid hadronWord).x_strictMono
  x_zero := (geomBraid hadronWord).x_zero
  pos p i := (geomBraid leftTrefoilWord).pos p (GenBraid.stutIdx b hb 10 (Fin.cast hadron_len1 i))
  perm := endPerm leftTrefoilWord
  pos_zero p := by
    have : GenBraid.stutIdx b hb 10 (Fin.cast hadron_len1 0) = 0 :=
      Fin.ext (by rw [GenBraid.stutIdx_val]; simp)
    rw [this]; exact (geomBraid leftTrefoilWord).pos_zero p
  pos_last p := by
    have : GenBraid.stutIdx b hb 10 (Fin.cast hadron_len1 (Fin.last _)) = Fin.last _ :=
      Fin.ext (by
        rw [GenBraid.stutIdx_val]
        simp only [Fin.coe_cast, Fin.val_last, hadronWord, leftTrefoilWord, List.length_cons,
          List.length_nil] at hb ⊢
        split_ifs <;> omega)
    rw [this]; exact (geomBraid leftTrefoilWord).pos_last p
  pos_fst_le p i := (geomBraid leftTrefoilWord).pos_fst_le p _

lemma trefStut_pos (b : ℕ) (hb : b ≤ 2 * leftTrefoilWord.length) (p : Fin 2)
    (i : Fin (2 * hadronWord.length + 1)) :
    (trefStut b hb).pos p i =
      wordPos leftTrefoilWord p (if i.val ≤ b then i.val else if i.val ≤ b + 10 then b else i.val - 10) :=
  rfl

lemma trefStut_distinct (b : ℕ) (hb : b ≤ 2 * leftTrefoilWord.length) :
    (trefStut b hb).Distinct :=
  (GenBraid.distinct_iff _).2
    (GenBraid.distinctPos_stutter _ (geomBraid_distinct _) (by decide) b hb 10)

/-- The single knot made of one polygon has the directed edges of that polygon. -/
lemma single_dedges (P : Polygon ℝ (Fin 3 → ℝ)) (hP : P.IsSimple) :
    (PolygonalLink.single P hP).dedges = P.dedges := by
  ext d
  simp only [PolygonalLink.dedges, Polygon.dedges, PolygonalLink.single, mem_setOf_eq]
  constructor
  · rintro ⟨-, j, h⟩; exact ⟨j, h⟩
  · rintro ⟨j, h⟩; exact ⟨0, j, h⟩

/-- **One component of the hadron closure is a left-handed trefoil**, given the straight-line
family that moves it there: the strands of the component are `e 0, e 1`, and on each piece the
positions of the component and of `trefStut b` either differ by a translation or keep the two
strands in one order. -/
theorem single_deltaEquiv_of (r : Fin 4) (e : Fin 2 → Fin 4)
    (he : ∀ q, (endPerm hadronWord).SameCycle r q ↔ ∃ p, e p = q)
    (hσ : ∀ p, endPerm hadronWord (e p) = e (Equiv.swap 0 1 p))
    (b : ℕ) (hb : b ≤ 2 * leftTrefoilWord.length)
    (hsep : ∀ t ∈ Icc (0 : ℝ) 1,
      ArcSep (mixF t (fun p => lvl (e p)) lvl) (mixF t (fun _ => 0) fun _ => 0))
    (hD : ∀ j, ShiftOn (fun p k => (geomBraid hadronWord).pos (e p) k) (trefStut b hb).pos j ∨
      ∀ p p', p ≠ p' →
        BelowOn (fun p k => (geomBraid hadronWord).pos (e p) k) (trefStut b hb).pos j p p' ∨
        BelowOn (fun p k => (geomBraid hadronWord).pos (e p) k) (trefStut b hb).pos j p' p)
    (hP : (closureComp hadronWord r).IsSimple) :
    DeltaEquiv (PolygonalLink.single (closureComp hadronWord r) hP) leftTrefoil := by
  set B := geomBraid hadronWord
  set T := trefStut b hb
  have hT := trefStut_distinct b hb
  have hTperm : T.perm = Equiv.swap 0 1 := endPerm_leftTrefoilWord
  have hL : (PolygonalLink.single (closureComp hadronWord r) hP).dedges =
      edgeSet (lS B.x (fun p j => B.pos (e p) j) (fun p => lvl (e p)) fun _ => 0)
        (lT B.x (fun p j => B.pos (e p) j) (fun p => lvl (e p)) fun _ => 0) := by
    rw [single_dedges, closureComp_eq]
    exact B.comp_dedges_level r e he
  have hL' := GenBraid.genClosure_dedges_level T hT
  have hmix := (LevelClosure.mix (K := 2 * hadronWord.length) (by decide) B.x_strictMono B.x_zero
    (Equiv.swap 0 1) (P₀ := fun p j => B.pos (e p) j) (P₁ := T.pos)
    (lam₀ := fun p => lvl (e p)) (lam₁ := lvl) (ζ₀ := fun _ => 0) (ζ₁ := fun _ => 0)
    (fun p => B.pos_zero (e p)) (fun p => T.pos_zero p)
    (fun p => by (try simp only); rw [B.pos_last, geomBraid_perm, hσ])
    (fun p => by (try simp only); rw [T.pos_last, hTperm])
    (fun p j => B.pos_fst_le _ _) (fun p j => T.pos_fst_le _ _)
    (fun r => by linarith [one_le_lvl (e r)]) (fun r => by linarith [one_le_lvl r])
    hsep (fun t ht => LevelClosure.distinct_mix hT hD ht) hL hL').1
  refine Relation.EqvGen.trans _ _ _ hmix ?_
  refine Relation.EqvGen.symm _ _ (Relation.EqvGen.trans _ _ _
    (closureLink_deltaEquiv_genClosure leftTrefoilWord) ?_)
  exact GenBraid.deltaEquiv_stutter_all' (geomBraid leftTrefoilWord) (geomBraid_distinct _) b hb
    10 hadron_len T hT (fun p i => rfl) rfl

/-- Evaluates a position of the pictures of `hadronWord` and `σ₁⁻³` and closes the goal. -/
macro "hadron_eval" : tactic => `(tactic| (simp [wordPos, stripYZ, prefixPerm, zeta, hadronWord,
  leftTrefoilWord, lvl, crossingSwap, loIdx, hiIdx, Equiv.swap_apply_def] <;> norm_num <;> done))

set_option maxHeartbeats 1000000 in
/-- **The component through the strands `{1, 2}` is a left-handed trefoil.** -/
theorem single_closureComp_hadronWord_zero (hP : (closureComp hadronWord 0).IsSimple) :
    DeltaEquiv (PolygonalLink.single (closureComp hadronWord 0) hP) leftTrefoil := by
  refine single_deltaEquiv_of 0 ![0, 1] (by rw [endPerm_hadronWord]; decide)
    (by rw [endPerm_hadronWord]; decide) 6 (by decide) ?_ ?_ hP
  · intro t _ r r' h _
    fin_cases r <;> fin_cases r' <;> simp [mixF, lvl] at h ⊢ <;> linarith
  · intro j
    simp only [ShiftOn, BelowOn, trefStut_pos, geomBraid_pos]
    fin_cases j
    all_goals first
      | (left; refine ⟨0, fun p => ?_⟩; fin_cases p <;> hadron_eval)
      | (right; intro p p' h
         fin_cases p <;> fin_cases p' <;> simp at h <;>
         first
          | (left; hadron_eval)
          | (right; hadron_eval))

set_option maxHeartbeats 1000000 in
/-- **The component through the strands `{3, 4}` is a left-handed trefoil.** -/
theorem single_closureComp_hadronWord_two (hP : (closureComp hadronWord 2).IsSimple) :
    DeltaEquiv (PolygonalLink.single (closureComp hadronWord 2) hP) leftTrefoil := by
  refine single_deltaEquiv_of 2 ![2, 3] (by rw [endPerm_hadronWord]; decide)
    (by rw [endPerm_hadronWord]; decide) 0 (by decide) ?_ ?_ hP
  · intro t _ r r' h _
    fin_cases r <;> fin_cases r' <;> simp [mixF, lvl] at h ⊢ <;> linarith
  · intro j
    simp only [ShiftOn, BelowOn, trefStut_pos, geomBraid_pos]
    fin_cases j
    all_goals first
      | (left; refine ⟨(-2, 0), fun p => ?_⟩; fin_cases p <;> hadron_eval)
      | (right; intro p p' h
         fin_cases p <;> fin_cases p' <;> simp at h <;>
         first
          | (left; hadron_eval)
          | (right; hadron_eval))

lemma single_closureComp_hadronWord (r : Fin 4) (hr : r = 0 ∨ r = 2)
    (hP : (closureComp hadronWord r).IsSimple) :
    DeltaEquiv (PolygonalLink.single (closureComp hadronWord r) hP) leftTrefoil := by
  rcases hr with rfl | rfl
  · exact single_closureComp_hadronWord_zero hP
  · exact single_closureComp_hadronWord_two hP

/-- **Each component of the closure of `σ₁⁻³ σ₂⁻² σ₃⁻³` is a left-handed trefoil**: the knot made
of component `a` alone is Δ-equivalent to the closure of `σ₁⁻³`. -/
theorem closureLink_hadronWord_comp_trefoil (a : Fin (closureLink hadronWord).k) :
    DeltaEquiv (PolygonalLink.single ((closureLink hadronWord).comp a)
      ((closureLink hadronWord).simple a)) leftTrefoil := by
  have hr := repOf_mem hadronWord a
  rw [reps_hadronWord] at hr
  simp only [Finset.mem_insert, Finset.mem_singleton] at hr
  exact single_closureComp_hadronWord (repOf hadronWord a) hr _

end GeomBraid

end QOU.MathlibExt.PL
