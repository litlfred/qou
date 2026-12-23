/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.GenBraid.MoveStates
import QOU.Transcendental.BraidKnotOctonion.GenBraid.WordSlab

set_option autoImplicit false

/-!
# Braid word moves give Δ-equivalent closures

**Second Reidemeister move** (`closureLink_rII`): inserting a crossing followed by its inverse,
`u ++ [c, c⁻¹] ++ v`, does not change the closure of `u ++ v` up to Δ-equivalence. The proof:

1. `closureLink (u ++ v)` is the closure of `geomBraid (u ++ v)` (`closureLink_eq_genClosure`).
2. Repeat breakpoint `2 |u|` four times (`deltaEquiv_stutter'`): a braid with the pieces of
   `u ++ [c, c⁻¹] ++ v` whose slab `2 |u|, …, 2 |u| + 4` is straight. Outside the slab its
   positions are those of `geomBraid (u ++ [c, c⁻¹] ++ v)` (`wordPos_append_le`,
   `wordPos_suffix`), since `c⁻¹ c` has the trivial permutation.
3. Three straight-line steps on the slab (`deltaEquiv_slab`, `pairOK_rII_*`): lift, move, lower.
   The last slab is the word picture of `[c, c⁻¹]` (`wordPos_rII`).
4. That braid has the positions of `geomBraid (u ++ [c, c⁻¹] ++ v)` (`deltaEquiv_of_pos_eq`).

**Far commutation** (`closureLink_far`): for generators at distance at least two,
`u ++ [c, d] ++ v` and `u ++ [d, c] ++ v` have Δ-equivalent closures. Both are slab replacements
of one braid; the pair of `c` moves its crossing from the first two pieces of the slab to the
last two while the pair of `d` moves its crossing the other way, in three straight-line steps
(`pairOK_far_*`). The two pairs live in disjoint bands (`pairSt_band`).

The second Reidemeister move is stated for `u ++ v ≠ []`: repeating a breakpoint needs a piece
to repeat it on, and the braid of the empty word has none.

## What is a DEFINITION here

* `GeomBraid.flip c` — the crossing `c` with the opposite sign.

## What is a THEOREM here

* `GeomBraid.wordPos_rII`, `GeomBraid.wordPos_far` — the word pictures of `[c, c⁻¹]` and of
  `[c, d]` as pair states.
* `GeomBraid.closureLink_rII` — **`u ++ [c, c⁻¹] ++ v` and `u ++ v` have Δ-equivalent closures.**
* `GeomBraid.closureLink_far` — **far commutation: `u ++ [c, d] ++ v` and `u ++ [d, c] ++ v`
  have Δ-equivalent closures.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

namespace GenBraid

variable {n : ℕ}

open QOU.Knot.BraidClosure GeomBraid

lemma slabDistinct_left {L : ℕ} {X Y : Fin n → ℕ → ℝ × ℝ}
    (h : ∀ s ∈ Icc (0 : ℝ) 1, SlabDistinct L fun q k => (1 - s) • X q k + s • Y q k) :
    SlabDistinct L X := by
  have := h 0 ⟨le_rfl, zero_le_one⟩
  simpa using this

lemma slabDistinct_right {L : ℕ} {X Y : Fin n → ℕ → ℝ × ℝ}
    (h : ∀ s ∈ Icc (0 : ℝ) 1, SlabDistinct L fun q k => (1 - s) • X q k + s • Y q k) :
    SlabDistinct L Y := by
  have := h 1 ⟨zero_le_one, le_rfl⟩
  simpa using this

lemma pairOK_bounds {L : ℕ} {A A' B B' : ℕ → ℝ × ℝ}
    (h : ∀ s ∈ Icc (0 : ℝ) 1, PairOK L (fun k => (1 - s) • A k + s • A' k)
      (fun k => (1 - s) • B k + s • B' k)) :
    (∀ k ≤ L, (A k).1 ∈ Icc (0 : ℝ) 1 ∧ (B k).1 ∈ Icc (0 : ℝ) 1) ∧
      (∀ k ≤ L, (A' k).1 ∈ Icc (0 : ℝ) 1 ∧ (B' k).1 ∈ Icc (0 : ℝ) 1) := by
  constructor
  · intro k hk; simpa using (h 0 ⟨le_rfl, zero_le_one⟩).1 k hk
  · intro k hk; simpa using (h 1 ⟨zero_le_one, le_rfl⟩).1 k hk

/-- One pair moving, the other strands at rest. -/
theorem single_slabDistinct (g : Fin (n - 1)) (A A' B B' : ℕ → ℝ × ℝ)
    (hok : ∀ s ∈ Icc (0 : ℝ) 1, PairOK 4 (fun k => (1 - s) • A k + s • A' k)
      (fun k => (1 - s) • B k + s • B' k)) :
    ∀ s ∈ Icc (0 : ℝ) 1, SlabDistinct 4 fun q k =>
      (1 - s) • pairSt g A B constSt q k + s • pairSt g A' B' constSt q k := by
  intro s hs
  have e : (fun q k => (1 - s) • pairSt g A B constSt q k + s • pairSt g A' B' constSt q k) =
      pairSt g (fun k => (1 - s) • A k + s • A' k) (fun k => (1 - s) • B k + s • B' k)
        constSt := by
    funext q k; rw [pairSt_lerp, constSt_lerp]
  rw [e]
  exact pairSt_slabDistinct 4 g _ _ constSt (hok s hs) (constSt_slabDistinct 4)
    (fun q h1 h2 => constSt_band 4 g q h1 h2)

/-- Two pairs moving in disjoint bands, the other strands at rest. -/
theorem double_slabDistinct (g g' : Fin (n - 1))
    (hgg : g.val + 2 ≤ g'.val ∨ g'.val + 2 ≤ g.val) (A A' B B' C C' D D' : ℕ → ℝ × ℝ)
    (hok : ∀ s ∈ Icc (0 : ℝ) 1, PairOK 4 (fun k => (1 - s) • A k + s • A' k)
      (fun k => (1 - s) • B k + s • B' k))
    (hok' : ∀ s ∈ Icc (0 : ℝ) 1, PairOK 4 (fun k => (1 - s) • C k + s • C' k)
      (fun k => (1 - s) • D k + s • D' k)) :
    ∀ s ∈ Icc (0 : ℝ) 1, SlabDistinct 4 fun q k =>
      (1 - s) • pairSt g A B (pairSt g' C D constSt) q k +
        s • pairSt g A' B' (pairSt g' C' D' constSt) q k := by
  intro s hs
  have e : (fun q k => (1 - s) • pairSt g A B (pairSt g' C D constSt) q k +
        s • pairSt g A' B' (pairSt g' C' D' constSt) q k) =
      pairSt g (fun k => (1 - s) • A k + s • A' k) (fun k => (1 - s) • B k + s • B' k)
        (pairSt g' (fun k => (1 - s) • C k + s • C' k) (fun k => (1 - s) • D k + s • D' k)
          constSt) := by
    funext q k
    rw [pairSt_lerp]
    congr 1
    funext q k
    rw [pairSt_lerp, constSt_lerp]
  rw [e]
  refine pairSt_slabDistinct 4 g _ _ _ (hok s hs) ?_ (fun q h1 h2 =>
    pairSt_band 4 g g' hgg _ _ (hok' s hs).1 q h1 h2)
  exact pairSt_slabDistinct 4 g' _ _ constSt (hok' s hs) (constSt_slabDistinct 4)
    (fun q h1 h2 => constSt_band 4 g' q h1 h2)

lemma cls (g : Fin (n - 1)) (q : Fin n) :
    q = loIdx g ∨ q = hiIdx g ∨ (q ≠ loIdx g ∧ q ≠ hiIdx g) := by
  by_cases a : q = loIdx g <;> by_cases b : q = hiIdx g <;> tauto

/-- A pair at rest at breakpoint `k`. -/
lemma pairSt_std (g : Fin (n - 1)) (A B : ℕ → ℝ × ℝ) {k : ℕ} (hA : A k = (0, 0))
    (hB : B k = (1, 0)) (q : Fin n) : pairSt g A B constSt q k = (-lvl q, 0) := by
  have hne := loIdx_ne_hiIdx g
  rcases cls g q with rfl | rfl | ⟨h1, h2⟩
  · simp [pairSt, hA]
  · simp [pairSt, hB, Ne.symm hne, lvl_lo_hi]; ring
  · simp [pairSt, h1, h2, constSt]

lemma pairSt_fst_le' (g : Fin (n - 1)) (A B : ℕ → ℝ × ℝ)
    (hα : ∀ k ≤ 4, (A k).1 ∈ Icc (0 : ℝ) 1 ∧ (B k).1 ∈ Icc (0 : ℝ) 1) (q : Fin n) (k : ℕ)
    (hk : k ≤ 4) : (pairSt g A B constSt q k).1 ≤ -1 :=
  pairSt_fst_le g A B constSt 4 hα (fun q k _ => constSt_fst_le q k trivial) q k hk

end GenBraid

namespace GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure GenBraid

variable {n : ℕ}

/-- The crossing `c` with the opposite sign. -/
def flip (c : BraidCrossing n) : BraidCrossing n := ⟨c.gen, !c.positive⟩

lemma sg_flip (c : BraidCrossing n) : sg (flip c) = -sg c := by
  cases h : c.positive <;> simp [sg, flip, h]

lemma swap_flip (c : BraidCrossing n) : crossingSwap (flip c) = crossingSwap c := rfl

lemma sg_cases (c : BraidCrossing n) : sg c = 1 ∨ sg c = -1 := by
  unfold sg; split_ifs <;> simp

lemma mid_flip (c : BraidCrossing n) (q : Fin n) :
    mid (flip c) q = ((mid c q).1, -(mid c q).2) := by
  have e : (flip c).gen = c.gen := rfl
  simp only [mid, swap_flip, e, sg_flip]
  ext
  · rfl
  · simp only; split_ifs <;> simp

lemma endPerm_two (c d : BraidCrossing n) :
    endPerm [c, d] = crossingSwap d * crossingSwap c := by
  simp [endPerm, prefixPerm]

lemma endPerm_rII (c : BraidCrossing n) : endPerm [c, flip c] = 1 := by
  rw [endPerm_two, swap_flip]; simp [crossingSwap]

lemma wordPos_suffix0 (u v : BraidWord n) (p : Fin n) (t : ℕ) :
    wordPos (u ++ v) p (2 * u.length + t) = wordPos v (endPerm u p) t := by
  have := wordPos_suffix u [] v p t
  simpa [endPerm, prefixPerm] using this

/-- **The word picture of `[c, c⁻¹]`** as a pair state. -/
lemma wordPos_rII (c : BraidCrossing n) (q : Fin n) {k : ℕ} (hk : k ≤ 4) :
    wordPos [c, flip c] q k = pairSt c.gen (rA3 (sg c)) (rB3 (sg c)) constSt q k := by
  have hne := loIdx_ne_hiIdx c.gen
  have hl := lvl_lo_hi c.gen
  rcases cls c.gen q with rfl | rfl | ⟨h1, h2⟩
  · interval_cases k <;>
      simp [wordPos_two_zero, wordPos_two_one, wordPos_two_two, wordPos_two_three,
        wordPos_two_four, mid_flip, mid_lo, mid_hi, swap_lo, swap_hi, swap_flip, pairSt, rA3,
        rB3, st5, hne, Ne.symm hne, hl] <;> ring
  · interval_cases k <;>
      simp [wordPos_two_zero, wordPos_two_one, wordPos_two_two, wordPos_two_three,
        wordPos_two_four, mid_flip, mid_lo, mid_hi, swap_lo, swap_hi, swap_flip, pairSt, rA3,
        rB3, st5, hne, Ne.symm hne, hl] <;> ring
  · interval_cases k <;>
      simp [wordPos_two_zero, wordPos_two_one, wordPos_two_two, wordPos_two_three,
        wordPos_two_four, mid_flip, mid_other c h1 h2, swap_other c h1 h2, swap_flip, pairSt,
        constSt, h1, h2]

/-- **The second Reidemeister move.** For `u ++ v ≠ []`, the closures of `u ++ [c, c⁻¹] ++ v` and
`u ++ v` are Δ-equivalent. -/
theorem closureLink_rII (u v : BraidWord n) (c : BraidCrossing n) (huv : u ++ v ≠ []) :
    DeltaEquiv (closureLink (u ++ [c, flip c] ++ v)) (closureLink (u ++ v)) := by
  rw [List.append_assoc]
  -- the braids
  have hs2 : ([c, flip c] : BraidWord n).length = 2 := rfl
  have hW : (u ++ ([c, flip c] ++ v)).length = u.length + v.length + 2 := by simp; omega
  have hUV : (u ++ v).length = u.length + v.length := by simp
  have hK0 : 0 < 2 * (u ++ v).length := by have := List.length_pos_iff.2 huv; omega
  have hL : 2 * u.length + 4 ≤ 2 * (u ++ ([c, flip c] ++ v)).length := by omega
  have hb : 2 * u.length ≤ 2 * (u ++ v).length := by omega
  set W := u ++ ([c, flip c] ++ v) with hWdef
  set B := geomBraid W
  have hB := geomBraid_distinct W
  set G0 := geomBraid (u ++ v)
  have hG0 := geomBraid_distinct (u ++ v)
  set g := c.gen
  set ε := sg c
  have hε : ε = 1 ∨ ε = -1 := sg_cases c
  -- the ends of the slab
  have hBa : ∀ p, B.pos p ⟨2 * u.length, by omega⟩ = (-lvl (endPerm u p), 0) := fun p => by
    have := wordPos_slab u [c, flip c] v p (i := 0) (by simp)
    simp only [Nat.add_zero] at this
    rw [geomBraid_pos, this, wordPos_two_zero]
  have hBa4 : ∀ p, B.pos p ⟨2 * u.length + 4, by omega⟩ = (-lvl (endPerm u p), 0) := fun p => by
    have := wordPos_slab u [c, flip c] v p (i := 4) (by simp)
    rw [geomBraid_pos, this, wordPos_two_four, swap_flip]
    simp [crossingSwap]
  -- the steps
  have ok01 := fun s hs => pairOK_rII_01 ε hε s hs
  have ok12 := fun s hs => pairOK_rII_12 ε hε s hs
  have ok23 := fun s hs => pairOK_rII_23 ε hε s hs
  have S01 := single_slabDistinct g _ _ _ _ ok01
  have S12 := single_slabDistinct g _ _ _ _ ok12
  have S23 := single_slabDistinct g _ _ _ _ ok23
  have st0 : ∀ (A B' : ℕ → ℝ × ℝ), A 0 = (0, 0) → B' 0 = (1, 0) → ∀ p,
      pairSt g A B' constSt (endPerm u p) 0 = B.pos p ⟨2 * u.length, by omega⟩ :=
    fun A B' hA hB' p => by rw [pairSt_std g A B' hA hB', hBa]
  have st4 : ∀ (A B' : ℕ → ℝ × ℝ), A 4 = (0, 0) → B' 4 = (1, 0) → ∀ p,
      pairSt g A B' constSt (endPerm u p) 4 = B.pos p ⟨2 * u.length + 4, by omega⟩ :=
    fun A B' hA hB' p => by rw [pairSt_std g A B' hA hB', hBa4]
  have f0 := pairSt_fst_le' g _ _ (pairOK_bounds ok01).1
  have f1 := pairSt_fst_le' g _ _ (pairOK_bounds ok12).1
  have f2 := pairSt_fst_le' g _ _ (pairOK_bounds ok23).1
  have f3 := pairSt_fst_le' g _ _ (pairOK_bounds ok23).2
  set F0 := B.slabBraid _ 4 hL (fun p k => pairSt g rA0 rB0 constSt (endPerm u p) k)
    (st0 _ _ rfl rfl) (st4 _ _ rfl rfl) (fun p k hk => f0 _ k hk)
  set F1 := B.slabBraid _ 4 hL (fun p k => pairSt g (rA1 ε) (rB1 ε) constSt (endPerm u p) k)
    (st0 _ _ rfl rfl) (st4 _ _ rfl rfl) (fun p k hk => f1 _ k hk)
  set F2 := B.slabBraid _ 4 hL (fun p k => pairSt g (rA2 ε) (rB2 ε) constSt (endPerm u p) k)
    (st0 _ _ rfl rfl) (st4 _ _ rfl rfl) (fun p k hk => f2 _ k hk)
  set F3 := B.slabBraid _ 4 hL (fun p k => pairSt g (rA3 ε) (rB3 ε) constSt (endPerm u p) k)
    (st0 _ _ rfl rfl) (st4 _ _ rfl rfl) (fun p k hk => f3 _ k hk)
  have hF0 : F0.Distinct := slabBraid_distinct _ _ _ _ _ _ _ _ hB
    ((slabDistinct_left S01).comp (endPerm u))
  have hF1 : F1.Distinct := slabBraid_distinct _ _ _ _ _ _ _ _ hB
    ((slabDistinct_left S12).comp (endPerm u))
  have hF2 : F2.Distinct := slabBraid_distinct _ _ _ _ _ _ _ _ hB
    ((slabDistinct_left S23).comp (endPerm u))
  have hF3 : F3.Distinct := slabBraid_distinct _ _ _ _ _ _ _ _ hB
    ((slabDistinct_right S23).comp (endPerm u))
  have e01 := deltaEquiv_slab B hB _ 4 hL _ _ _ _ _ _ _ _
    (fun s hs => (S01 s hs).comp (endPerm u)) hF0 hF1
  have e12 := deltaEquiv_slab B hB _ 4 hL _ _ _ _ _ _ _ _
    (fun s hs => (S12 s hs).comp (endPerm u)) hF1 hF2
  have e23 := deltaEquiv_slab B hB _ 4 hL _ _ _ _ _ _ _ _
    (fun s hs => (S23 s hs).comp (endPerm u)) hF2 hF3
  -- the last slab is the word picture
  have e3B : DeltaEquiv (F3.genClosure hF3) (B.genClosure hB) := by
    refine deltaEquiv_of_pos_eq F3 B (funext fun p => funext fun i => ?_) rfl hF3 hB
    change slabPos B (2 * u.length) 4
      (fun p k => pairSt g (rA3 ε) (rB3 ε) constSt (endPerm u p) k) p i = B.pos p i
    by_cases hi : 2 * u.length ≤ i.val ∧ i.val ≤ 2 * u.length + 4
    · rw [slabPos_in B _ 4 _ p hi.1 hi.2, ← wordPos_rII c _ (by omega), geomBraid_pos]
      have := wordPos_slab u [c, flip c] v p (i := i.val - 2 * u.length) (by simp; omega)
      rw [show 2 * u.length + (i.val - 2 * u.length) = i.val by omega] at this
      exact this.symm
    · exact slabPos_out B _ 4 hL _ (st0 _ _ rfl rfl) (st4 _ _ rfl rfl) p (by omega)
  -- the straight slab is the braid of `u ++ v` with a repeated breakpoint
  have eS : DeltaEquiv (G0.genClosure hG0) (F0.genClosure hF0) := by
    refine deltaEquiv_stutter' G0 hG0 hK0 _ hb 4 (by omega) F0 hF0 (fun p i => ?_) ?_
    · change slabPos B (2 * u.length) 4
        (fun p k => pairSt g rA0 rB0 constSt (endPerm u p) k) p i = G0.pos p _
      rw [geomBraid_pos (u ++ v), stutIdx_val, Fin.coe_cast]
      by_cases h1 : i.val ≤ 2 * u.length
      · rw [if_pos h1, slabPos_out B _ 4 hL _ (st0 _ _ rfl rfl) (st4 _ _ rfl rfl) p (Or.inl h1),
          geomBraid_pos]
        exact wordPos_append_le u _ v p h1
      · rw [if_neg h1]
        by_cases h2 : i.val ≤ 2 * u.length + 4
        · rw [if_pos h2, slabPos_in B _ 4 _ p (by omega) h2]
          have hr0 : ∀ k, rA0 k = (0, 0) := fun k => by
            simp only [rA0, st5]; split_ifs <;> rfl
          have hr1 : ∀ k, rB0 k = (1, 0) := fun k => by
            simp only [rB0, st5]; split_ifs <;> rfl
          rw [pairSt_std g _ _ (hr0 _) (hr1 _), wordPos_even _ _ (by omega),
            show 2 * u.length / 2 = u.length by omega, prefixPerm_append_le u v le_rfl]
          rfl
        · rw [if_neg h2, slabPos_out B _ 4 hL _ (st0 _ _ rfl rfl) (st4 _ _ rfl rfl) p (by omega),
            geomBraid_pos]
          have := wordPos_suffix u [c, flip c] v p (i.val - 2 * u.length - 4)
          rw [hs2, endPerm_rII, one_mul,
            show 2 * u.length + 2 * 2 + (i.val - 2 * u.length - 4) = i.val by omega] at this
          rw [this, show i.val - 4 = 2 * u.length + (i.val - 2 * u.length - 4) by omega,
            wordPos_suffix0]
    · show endPerm W = endPerm (u ++ v)
      rw [hWdef, endPerm_append, endPerm_append, endPerm_rII, endPerm_append, mul_one]
  have chain := Relation.EqvGen.trans _ _ _ eS (Relation.EqvGen.trans _ _ _ e01
    (Relation.EqvGen.trans _ _ _ e12 (Relation.EqvGen.trans _ _ _ e23 e3B)))
  rw [closureLink_eq_genClosure, closureLink_eq_genClosure]
  exact Relation.EqvGen.symm _ _ chain

end GeomBraid

end QOU.MathlibExt.PL
