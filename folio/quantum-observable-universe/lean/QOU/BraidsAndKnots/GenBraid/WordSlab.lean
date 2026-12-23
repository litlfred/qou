/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.GenBraid.WordBridge
import QOU.BraidsAndKnots.GenBraid.Slab
import QOU.BraidsAndKnots.GenBraid.Subdivide

set_option autoImplicit false

/-!
# Braid words cut into a prefix, a slab and a suffix

For a braid word `u ++ (s ++ v)` the strand positions of `geomBraid` at breakpoint `j` are

* those of `u ++ t` for any `t`, when `j ≤ 2 |u|` (`wordPos_append_le`);
* those of the slab word `s` at breakpoint `j - 2 |u|`, with the strands relabelled by the
  permutation `endPerm u` of the prefix, when `2 |u| ≤ j ≤ 2 (|u| + |s|)` (`wordPos_slab`);
* those of the suffix `v` at breakpoint `j - 2 (|u| + |s|)`, relabelled by `endPerm s * endPerm u`,
  when `j ≥ 2 (|u| + |s|)` (`wordPos_suffix`).

So two words that differ only in their slab, with slabs of the same permutation, have the same
strand positions outside the slab, up to the shift of the suffix by the difference of the slab
lengths. On a slab of two crossings the positions are read off in closed form
(`wordPos_two_*`): the midpoint of a crossing of generator `g` puts its two strands at depth
`1/2` below `-ℓ`, `ℓ = lvl (loIdx g)`, at heights `±1` (`mid_lo`, `mid_hi`, `mid_other`).

Also: braids with a different but equal number of pieces (`castK`), so that the closures of
words of equal length can be compared.

## What is a DEFINITION here

* `GenBraid.castK` — a braid with `K` pieces as one with `K' = K` pieces.
* `GeomBraid.sg c` — `+1` for a positive crossing, `-1` for a negative one.
* `GeomBraid.mid c q` — the `(y, z)` of position `q` at the midpoint of crossing `c`.

## What is a THEOREM here

* `GenBraid.deltaEquiv_of_pos_eq'`, `GenBraid.deltaEquiv_stutter'` — the same with a cast.
* `GeomBraid.prefixPerm_append_le`, `GeomBraid.prefixPerm_append_add`, `GeomBraid.endPerm_append`.
* `GeomBraid.wordPos_congr` — positions depend only on the crossing and the relabelling.
* `GeomBraid.wordPos_append_le`, `GeomBraid.wordPos_slab`, `GeomBraid.wordPos_suffix`.
* `GeomBraid.wordPos_two_one`, `wordPos_two_two`, `wordPos_two_three`, `wordPos_two_four`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

namespace GenBraid

variable {n K K' : ℕ}

/-- A braid with `K` pieces as a braid with `K' = K` pieces. -/
def castK (h : K = K') (B : GenBraid n K) : GenBraid n K' := h ▸ B

lemma castK_pos (h : K = K') (B : GenBraid n K) (p : Fin n) (i : Fin (K' + 1)) :
    (castK h B).pos p i = B.pos p (Fin.cast (by omega) i) := by
  subst h; rfl

lemma castK_perm (h : K = K') (B : GenBraid n K) : (castK h B).perm = B.perm := by
  subst h; rfl

lemma castK_distinct (h : K = K') {B : GenBraid n K} (hB : B.Distinct) : (castK h B).Distinct := by
  subst h; exact hB

lemma genClosure_castK (h : K = K') (B : GenBraid n K) (hB : B.Distinct) :
    (castK h B).genClosure (castK_distinct h hB) = B.genClosure hB := by
  subst h; rfl

/-- **The breakpoints do not matter**, for braids with an equal number of pieces. -/
theorem deltaEquiv_of_pos_eq' (B₀ : GenBraid n K) (B₁ : GenBraid n K') (h : K = K')
    (hpos : ∀ p i, B₁.pos p i = B₀.pos p (Fin.cast (by omega) i)) (hperm : B₁.perm = B₀.perm)
    (h₀ : B₀.Distinct) (h₁ : B₁.Distinct) :
    DeltaEquiv (B₀.genClosure h₀) (B₁.genClosure h₁) := by
  subst h
  exact deltaEquiv_of_pos_eq B₀ B₁ (funext fun p => funext fun i => (hpos p i).symm) hperm h₀ h₁

/-- **The breakpoints do not matter**, for braids with an equal number of pieces: the closing arcs
stay as they are. -/
theorem strandEquiv_of_pos_eq' (hK : 0 < K) (B₀ : GenBraid n K) (B₁ : GenBraid n K') (h : K = K')
    (hpos : ∀ p i, B₁.pos p i = B₀.pos p (Fin.cast (by omega) i)) (hperm : B₁.perm = B₀.perm)
    (h₀ : B₀.Distinct) (h₁ : B₁.Distinct) : StrandEquiv h₀ h₁ := by
  subst h
  exact strandEquiv_of_pos_eq hK B₀ B₁ (funext fun p => funext fun i => (hpos p i).symm) hperm
    h₀ h₁

/-- `strandEquiv_stutter` for a braid with `K' = K + r` pieces. -/
theorem strandEquiv_stutter' (B : GenBraid n K) (hB : B.Distinct) (hK : 0 < K) (b : ℕ)
    (hb : b ≤ K) (r : ℕ) (h : K + r = K') (B' : GenBraid n K') (hB' : B'.Distinct)
    (hpos : ∀ p i, B'.pos p i = B.pos p (stutIdx b hb r (Fin.cast (by omega) i)))
    (hperm : B'.perm = B.perm) :
    StrandEquiv hB hB' := by
  subst h
  exact strandEquiv_stutter B hB hK b hb r B' hB' hpos hperm

/-- `deltaEquiv_stutter` for a braid with `K' = K + r` pieces. -/
theorem deltaEquiv_stutter' (B : GenBraid n K) (hB : B.Distinct) (hK : 0 < K) (b : ℕ)
    (hb : b ≤ K) (r : ℕ) (h : K + r = K') (B' : GenBraid n K') (hB' : B'.Distinct)
    (hpos : ∀ p i, B'.pos p i = B.pos p (stutIdx b hb r (Fin.cast (by omega) i)))
    (hperm : B'.perm = B.perm) :
    DeltaEquiv (B.genClosure hB) (B'.genClosure hB') :=
  (strandEquiv_stutter' B hB hK b hb r h B' hB' hpos hperm).1

end GenBraid

namespace GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure

variable {n : ℕ}

/-! ## Prefixes and suffixes -/

lemma prefixPerm_succ' (w : BraidWord n) (s : ℕ) :
    prefixPerm w (s + 1) =
      if h : s < w.length then crossingSwap (w.get ⟨s, h⟩) * prefixPerm w s else prefixPerm w s :=
  rfl

lemma prefixPerm_append_le (x y : BraidWord n) {k : ℕ} (hk : k ≤ x.length) :
    prefixPerm (x ++ y) k = prefixPerm x k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [prefixPerm_succ', prefixPerm_succ', dif_pos (by simp; omega), dif_pos (by omega),
      ih (by omega)]
    congr 2
    simp [List.getElem_append_left (show k < x.length by omega)]

lemma prefixPerm_append_add (x y : BraidWord n) (k : ℕ) :
    prefixPerm (x ++ y) (x.length + k) = prefixPerm y k * endPerm x := by
  induction k with
  | zero => rw [Nat.add_zero, prefixPerm_append_le x y le_rfl]; simp [prefixPerm, endPerm]
  | succ k ih =>
    rw [← Nat.add_assoc, prefixPerm_succ', prefixPerm_succ']
    by_cases hk : k < y.length
    · rw [dif_pos (by simp; omega), dif_pos hk, ih, mul_assoc]
      congr 2
      simp [List.getElem_append_right (show x.length ≤ x.length + k by omega)]
    · rw [dif_neg (by simp; omega), dif_neg hk, ih]

lemma endPerm_append (x y : BraidWord n) : endPerm (x ++ y) = endPerm y * endPerm x := by
  rw [endPerm, List.length_append, prefixPerm_append_add]; rfl

lemma zeta_congr {w w' : BraidWord n} {s s' : ℕ} (h : w[s]? = w'[s']?) : zeta w s = zeta w' s' := by
  funext q
  by_cases hs : s < w.length
  · have hs' : s' < w'.length := by
      by_contra hc
      have e0 : w'[s']? = none := List.getElem?_eq_none (by omega)
      rw [e0, List.getElem?_eq_getElem hs] at h
      exact Option.some_ne_none _ h
    have e : w.get ⟨s, hs⟩ = w'.get ⟨s', hs'⟩ := by
      rw [List.getElem?_eq_getElem hs, List.getElem?_eq_getElem hs'] at h
      simpa using h
    simp only [zeta, dif_pos hs, dif_pos hs', e]
  · have hs' : ¬ s' < w'.length := by
      intro hc
      have e0 : w[s]? = none := List.getElem?_eq_none (by omega)
      rw [e0, List.getElem?_eq_getElem hc] at h
      exact Option.some_ne_none _ h.symm
    simp only [zeta, dif_neg hs, dif_neg hs']

lemma stripYZ_congr {w w' : BraidWord n} {s s' : ℕ} (h : w[s]? = w'[s']?) :
    stripYZ w s = stripYZ w' s' := by
  funext q b u
  have hz := zeta_congr h
  by_cases hs : s < w.length
  · have hs' : s' < w'.length := by
      by_contra hc
      have e0 : w'[s']? = none := List.getElem?_eq_none (by omega)
      rw [e0, List.getElem?_eq_getElem hs] at h
      exact Option.some_ne_none _ h
    have e : w.get ⟨s, hs⟩ = w'.get ⟨s', hs'⟩ := by
      rw [List.getElem?_eq_getElem hs, List.getElem?_eq_getElem hs'] at h
      simpa using h
    simp only [stripYZ, dif_pos hs, dif_pos hs', e, hz]
  · have hs' : ¬ s' < w'.length := by
      intro hc
      have e0 : w[s]? = none := List.getElem?_eq_none (by omega)
      rw [e0, List.getElem?_eq_getElem hc] at h
      exact Option.some_ne_none _ h.symm
    simp only [stripYZ, dif_neg hs, dif_neg hs', hz]

/-- **Positions depend only on the crossing and the relabelling.** -/
lemma wordPos_congr {w w' : BraidWord n} {p p' : Fin n} {j j' : ℕ}
    (hq : prefixPerm w (j / 2) p = prefixPerm w' (j' / 2) p') (hb : j % 2 = j' % 2)
    (hc : j % 2 = 0 ∨ w[j / 2]? = w'[j' / 2]?) : wordPos w p j = wordPos w' p' j' := by
  unfold wordPos
  rw [hq, hb]
  rcases hc with h0 | hc
  · rw [← hb, h0]; simp [stripYZ]
  · rw [stripYZ_congr hc]

lemma wordPos_even (w : BraidWord n) (p : Fin n) {j : ℕ} (hj : j % 2 = 0) :
    wordPos w p j = (-lvl (prefixPerm w (j / 2) p), 0) := by
  simp [wordPos, hj, stripYZ]

/-- **The prefix part.** -/
lemma wordPos_append_le (u t t' : BraidWord n) (p : Fin n) {j : ℕ} (hj : j ≤ 2 * u.length) :
    wordPos (u ++ t) p j = wordPos (u ++ t') p j := by
  refine wordPos_congr ?_ rfl ?_
  · rw [prefixPerm_append_le _ _ (by omega), prefixPerm_append_le _ _ (by omega)]
  · by_cases h : j / 2 < u.length
    · right; rw [List.getElem?_append_left h, List.getElem?_append_left h]
    · left; omega

/-- **The slab part.** -/
lemma wordPos_slab (u s v : BraidWord n) (p : Fin n) {i : ℕ} (hi : i ≤ 2 * s.length) :
    wordPos (u ++ (s ++ v)) p (2 * u.length + i) = wordPos s (endPerm u p) i := by
  have e1 : (2 * u.length + i) / 2 = u.length + i / 2 := by omega
  have e2 : (2 * u.length + i) % 2 = i % 2 := by omega
  refine wordPos_congr ?_ e2 ?_
  · rw [e1, prefixPerm_append_add, prefixPerm_append_le _ _ (by omega), Equiv.Perm.mul_apply]
  · by_cases h : i % 2 = 0
    · left; omega
    · right
      rw [e1, List.getElem?_append_right (by omega), Nat.add_sub_cancel_left,
        List.getElem?_append_left (by omega)]

/-- **The suffix part.** -/
lemma wordPos_suffix (u s v : BraidWord n) (p : Fin n) (i : ℕ) :
    wordPos (u ++ (s ++ v)) p (2 * u.length + 2 * s.length + i) =
      wordPos v ((endPerm s * endPerm u) p) i := by
  have e1 : (2 * u.length + 2 * s.length + i) / 2 = u.length + (s.length + i / 2) := by omega
  have e2 : (2 * u.length + 2 * s.length + i) % 2 = i % 2 := by omega
  refine wordPos_congr ?_ e2 ?_
  · rw [e1, prefixPerm_append_add, prefixPerm_append_add, Equiv.Perm.mul_apply,
      Equiv.Perm.mul_apply, Equiv.Perm.mul_apply]
  · right
    rw [e1, List.getElem?_append_right (by omega), Nat.add_sub_cancel_left,
      List.getElem?_append_right (by omega), Nat.add_sub_cancel_left]

/-! ## Two-crossing slabs -/

/-- `+1` for a positive crossing, `-1` for a negative one. -/
def sg (c : BraidCrossing n) : ℝ := if c.positive then 1 else -1

lemma sg_sq (c : BraidCrossing n) : sg c * sg c = 1 := by unfold sg; split_ifs <;> norm_num

/-- The `(y, z)` of position `q` at the midpoint of crossing `c`. -/
noncomputable def mid (c : BraidCrossing n) (q : Fin n) : ℝ × ℝ :=
  ((-lvl q - lvl (crossingSwap c q)) / 2,
    if q = loIdx c.gen then sg c else if q = hiIdx c.gen then -sg c else 0)

lemma stripYZ_mid (w : BraidWord n) {s : ℕ} (hs : s < w.length) (q : Fin n) :
    stripYZ w s q 1 0 = mid (w.get ⟨s, hs⟩) q := by
  have hne := loIdx_ne_hiIdx (w.get ⟨s, hs⟩).gen
  unfold stripYZ mid zeta
  simp only [dif_pos hs, one_ne_zero, if_false, zero_mul, add_zero, sub_zero, one_mul]
  ext
  · simp only; ring
  · simp only
    split_ifs with h1 h2 h3 h4 <;> simp_all [sg]

lemma wordPos_two_zero (c d : BraidCrossing n) (q : Fin n) : wordPos [c, d] q 0 = (-lvl q, 0) := by
  simp [wordPos, stripYZ, prefixPerm]

lemma wordPos_two_one (c d : BraidCrossing n) (q : Fin n) : wordPos [c, d] q 1 = mid c q := by
  have := stripYZ_mid [c, d] (s := 0) (by simp) q
  simpa [wordPos, prefixPerm] using this

lemma wordPos_two_two (c d : BraidCrossing n) (q : Fin n) :
    wordPos [c, d] q 2 = (-lvl (crossingSwap c q), 0) := by
  simp [wordPos, stripYZ, prefixPerm]

lemma wordPos_two_three (c d : BraidCrossing n) (q : Fin n) :
    wordPos [c, d] q 3 = mid d (crossingSwap c q) := by
  have := stripYZ_mid [c, d] (s := 1) (by simp) (crossingSwap c q)
  simpa [wordPos, prefixPerm] using this

lemma wordPos_two_four (c d : BraidCrossing n) (q : Fin n) :
    wordPos [c, d] q 4 = (-lvl (crossingSwap d (crossingSwap c q)), 0) := by
  simp [wordPos, stripYZ, prefixPerm]

lemma swap_lo (c : BraidCrossing n) : crossingSwap c (loIdx c.gen) = hiIdx c.gen := by
  simp [crossingSwap]

lemma swap_hi (c : BraidCrossing n) : crossingSwap c (hiIdx c.gen) = loIdx c.gen := by
  simp [crossingSwap]

lemma swap_other (c : BraidCrossing n) {q : Fin n} (h1 : q ≠ loIdx c.gen) (h2 : q ≠ hiIdx c.gen) :
    crossingSwap c q = q := by
  simp only [crossingSwap]; exact Equiv.swap_apply_of_ne_of_ne h1 h2

lemma mid_lo (c : BraidCrossing n) :
    mid c (loIdx c.gen) = (-lvl (loIdx c.gen) - 1 / 2, sg c) := by
  rw [mid, swap_lo, GenBraid.lvl_lo_hi]; ext <;> simp; ring

lemma mid_hi (c : BraidCrossing n) :
    mid c (hiIdx c.gen) = (-lvl (loIdx c.gen) - 1 / 2, -sg c) := by
  have hne := loIdx_ne_hiIdx c.gen
  rw [mid, swap_hi, GenBraid.lvl_lo_hi]; ext <;> simp [Ne.symm hne]; ring

lemma mid_other (c : BraidCrossing n) {q : Fin n} (h1 : q ≠ loIdx c.gen) (h2 : q ≠ hiIdx c.gen) :
    mid c q = (-lvl q, 0) := by
  rw [mid, swap_other c h1 h2]; ext <;> simp [h1, h2]; ring

end GeomBraid

end QOU.MathlibExt.PL
