-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Annulus
import BraidKnotOctonion.Topology.PL.BraidClosure

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The twisted band of a two-strand closure

For a braid word `w` on two strands whose strand permutation is the identity, the two
components of the closure `closureLink w` bound an embedded annulus: the band swept by the
segment joining the two strands, one rung per piece vertex.

## Coordinates

Write `m` for the length of `w`. Column `k` of the band is the rung from `pt w 0 k 0` to
`pt w 1 k 0`.

* `k = 2s ≤ 2m`: both strands are at `x = s`, `z = 0`, one at `y = -1` and one at `y = -2`.
* `k = 2s + 1 < 2m`: both are at `x = s + 1/2`, `y = -3/2`, one at `z = 1` and one at `z = -1`.
* `k = 2m + j`, `1 ≤ j ≤ 4`: the `j`-th corner of the closing rectangles at levels `1` and `2`.

## What is a DEFINITION here

* `bandMap w` — the realization of `annulus (passLen w)` with row `0` along the strand from
  position `0`, row `2` along the strand from position `1`, and row `1` the midpoint.
* `CoboundAnnulus P Q` — two polygons are the parallel boundary rows of an embedded annulus.

## What is a THEOREM here

* `bandMap_embedded` — for `w` of positive length the realization is an embedding.
* `closure_cobound` — the two closure components cobound an embedded annulus.

## Proof

Pairs of steps (consecutive columns) split three ways: the same step (an explicit slab of
three affine functionals, `slab_even` / `slab_odd` / `slab_arc`), consecutive steps (a
functional below, at and above a level on the three columns, `meets_next`), and steps sharing
no column (an axis-parallel box separation, `meets_far`, whose combinatorics is `far_sep`).
-/

namespace QOU.MathlibExt.PL

namespace GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure

section two

variable (w : BraidWord 2)

lemma lo_two (c : BraidCrossing 2) : loIdx c.gen = (0 : Fin 2) := by
  apply Fin.ext; have := c.gen.isLt; simp [loIdx]

lemma hi_two (c : BraidCrossing 2) : hiIdx c.gen = (1 : Fin 2) := by
  apply Fin.ext; have := c.gen.isLt; simp [hiIdx]

lemma crossingSwap_two (c : BraidCrossing 2) : crossingSwap c = Equiv.swap 0 1 := by
  simp [crossingSwap, lo_two, hi_two]

lemma lvl_two (q : Fin 2) : lvl q = 1 ∨ lvl q = 2 := by
  fin_cases q <;> simp [lvl]; norm_num

lemma lvl_add_swap (q : Fin 2) : lvl q + lvl (Equiv.swap (0 : Fin 2) 1 q) = 3 := by
  fin_cases q <;> simp [lvl] <;> norm_num

lemma lvl_perm_add (π : Equiv.Perm (Fin 2)) : lvl (π 0) + lvl (π 1) = 3 := by
  have h : π 0 ≠ π 1 := π.injective.ne (by decide)
  generalize π 0 = a at h; generalize π 1 = b at h
  fin_cases a <;> fin_cases b <;> simp_all [lvl] <;> norm_num

lemma zeta_two {s : ℕ} (hs : s < w.length) (π : Equiv.Perm (Fin 2)) :
    (zeta w s (π 0) = 1 ∨ zeta w s (π 0) = -1) ∧ zeta w s (π 1) = - zeta w s (π 0) := by
  have h : π 0 ≠ π 1 := π.injective.ne (by decide)
  have h0 := lo_two (w.get ⟨s, hs⟩)
  have h1 := hi_two (w.get ⟨s, hs⟩)
  generalize π 0 = a at h; generalize π 1 = b at h
  unfold zeta
  rw [dif_pos hs, dif_pos hs, h0, h1]
  fin_cases a <;> fin_cases b <;> simp_all <;> split_ifs <;> norm_num

/-- Even strip columns, including the last one `2m`. -/
lemma pt_even {s : ℕ} (hs : s ≤ w.length) (hw : endPerm w = 1) (q : Fin 2) :
    pt w q (2 * s) 0 = ![(s : ℝ), -lvl (prefixPerm w s q), 0] := by
  rcases Nat.lt_or_ge s w.length with h | h
  · rw [pt_strip w (by omega)]
    have e1 : 2 * s / 2 = s := by omega
    have e2 : 2 * s % 2 = 0 := by omega
    rw [e1, e2, stripYZ_zero w _ _ 0]
    ext i; fin_cases i <;> simp
  · have e : s = w.length := by omega
    subst e
    rw [pt_arc w (by omega)]
    have e3 : 2 * w.length - 2 * w.length = 0 := by omega
    have e4 : prefixPerm w w.length = endPerm w := rfl
    rw [e3, e4, hw]
    ext i; fin_cases i <;> simp [closureRect]

/-- Odd strip columns. -/
lemma pt_odd {s : ℕ} (hs : s < w.length) (q : Fin 2) :
    pt w q (2 * s + 1) 0 = ![(s : ℝ) + 1 / 2, -3 / 2, zeta w s (prefixPerm w s q)] := by
  rw [pt_strip w (by omega)]
  have e1 : (2 * s + 1) / 2 = s := by omega
  have e2 : (2 * s + 1) % 2 = 1 := by omega
  rw [e1, e2]
  have hl := lvl_add_swap (prefixPerm w s q)
  ext i; fin_cases i <;> simp [stripYZ, hs, crossingSwap_two]
  · ring
  · linarith

/-- The corners of the closing rectangles. -/
lemma pt_corner (hw : endPerm w = 1) (q : Fin 2) (j : ℕ) (hj : 1 ≤ j) :
    pt w q (2 * w.length + j) 0 =
      ![(closureRect (w.length : ℝ) (lvl q) j 0).1, (closureRect (w.length : ℝ) (lvl q) j 0).2,
        0] := by
  rw [pt_arc w (by omega), hw]
  simp

lemma lvl_zero_two : lvl (0 : Fin 2) = 1 := by simp [lvl]
lemma lvl_one_two : lvl (1 : Fin 2) = 2 := by simp [lvl]; norm_num

/-- The `x`-coordinate of corner `j` of the closing rectangle at level `a`. -/
def cornerX (m a : ℝ) : ℕ → ℝ
  | 0 => m
  | 1 => m + a
  | 2 => m + a
  | _ => -a

/-- The `y`-coordinate of corner `j` of the closing rectangle at level `a`. -/
def cornerY (a : ℝ) : ℕ → ℝ
  | 0 => -a
  | 1 => -a
  | 2 => a
  | 3 => a
  | _ => -a

/-- The arc columns `2m + j`, `j ≤ 4`. -/
lemma pt_arcCol (hw : endPerm w = 1) (q : Fin 2) {j : ℕ} (hj : j ≤ 4) :
    pt w q (2 * w.length + j) 0 =
      ![cornerX (w.length : ℝ) (lvl q) j, cornerY (lvl q) j, 0] := by
  rcases Nat.eq_zero_or_pos j with rfl | hj1
  · rw [Nat.add_zero, pt_even w le_rfl hw]
    show _ = ![(w.length : ℝ), -lvl q, 0]
    rw [show prefixPerm w w.length = endPerm w from rfl, hw]; rfl
  · rw [pt_corner w hw q j hj1]
    interval_cases j <;> simp [closureRect, cornerX, cornerY]

/-- Column `0`. -/
lemma pt_zeroCol (hw : endPerm w = 1) (q : Fin 2) : pt w q 0 0 = ![0, -lvl q, 0] := by
  have := pt_even w (Nat.zero_le _) hw q
  simpa [prefixPerm] using this

end two

section band

variable (w : BraidWord 2)

/-- **The twisted band**, as a realization of the standard annulus with `passLen w` columns. -/
noncomputable def bandMap (x : Fin 3 × Fin (passLen w)) : Fin 3 → ℝ :=
  ![pt w 0 x.2 0, (1 / 2 : ℝ) • (pt w 0 x.2 0 + pt w 1 x.2 0), pt w 1 x.2 0] x.1

lemma bandMap_mid : IsMidRealization (bandMap w) := fun _ => rfl

lemma two_le_passLen : 2 ≤ passLen w := by unfold passLen; omega

lemma nx_val_of_lt {N : ℕ} (h : 0 < N) (k : Fin N) (hk : k.val + 1 < N) :
    (nx h k).val = k.val + 1 := Nat.mod_eq_of_lt hk

lemma nx_val_last {N : ℕ} (h : 0 < N) (k : Fin N) (hk : k.val + 1 = N) : (nx h k).val = 0 := by
  show (k.val + 1) % N = 0; rw [hk, Nat.mod_self]

/-- A column of the band from its two boundary points. -/
lemma band_col (k : Fin (passLen w)) {a b c a' b' c' : ℝ} (h0 : pt w 0 k.val 0 = ![a, b, c])
    (h2 : pt w 1 k.val 0 = ![a', b', c']) :
    bandMap w (0, k) = ![a, b, c] ∧
      bandMap w (1, k) = ![(a + a') / 2, (b + b') / 2, (c + c') / 2] ∧
      bandMap w (2, k) = ![a', b', c'] := by
  refine ⟨h0, ?_, h2⟩
  show (1 / 2 : ℝ) • (pt w 0 k.val 0 + pt w 1 k.val 0) = _
  rw [h0, h2]; ext i; fin_cases i <;> simp <;> ring

end band

section slabs

variable (w : BraidWord 2) (hw : endPerm w = 1)

include hw in
/-- The step from an even strip column `2s` to the odd column `2s + 1`. -/
lemma slab_even (k : Fin (passLen w)) {s : ℕ} (hs : s < w.length) (hk : k.val = 2 * s)
    (p p' : Fin 4) :
    MeetsProperly (bandMap w) (annTri (by have := two_le_passLen w; omega) k p)
      (annTri (by have := two_le_passLen w; omega) k p') := by
  have hN := two_le_passLen w
  have hN0 : 0 < passLen w := by omega
  have hne := nx_ne hN k
  have hk1 : (nx hN0 k).val = 2 * s + 1 := by
    rw [nx_val_of_lt hN0 k (by unfold passLen at *; omega), hk]
  have hl2 := lvl_perm_add (prefixPerm w s)
  have hz2 := (zeta_two w hs (prefixPerm w s)).2
  obtain ⟨y, hy, hyv⟩ : ∃ y, lvl (prefixPerm w s 0) = y ∧ (y = 1 ∨ y = 2) := ⟨_, rfl, lvl_two _⟩
  obtain ⟨z, hz, hzv⟩ : ∃ z, zeta w s (prefixPerm w s 0) = z ∧ (z = 1 ∨ z = -1) :=
    ⟨_, rfl, (zeta_two w hs (prefixPerm w s)).1⟩
  obtain ⟨c0, c1, c2⟩ := band_col w k (a := s) (b := -y) (c := 0) (a' := s) (b' := y - 3)
    (c' := 0) (by rw [hk, pt_even w hs.le hw, hy])
    (by rw [hk, pt_even w hs.le hw]; congr 2; linarith)
  obtain ⟨d0, d1, d2⟩ := band_col w (nx hN0 k) (a := s + 1 / 2) (b := -3 / 2) (c := z)
    (a' := s + 1 / 2) (b' := -3 / 2) (c' := -z) (by rw [hk1, pt_odd w hs, hz])
    (by rw [hk1, pt_odd w hs, hz2, hz])
  refine meets_slab k hne (lin3 0 (3 - 2 * y) z) (lin3 1 (3 - 2 * y) z) (lin3 2 (3 - 2 * y) z)
    (lin3 0 (3 - 2 * y) z (bandMap w (1, k))) (lin3 1 (3 - 2 * y) z (bandMap w (0, k)))
    (lin3 2 (3 - 2 * y) z (bandMap w (1, k))) rfl ?_ ?_ ?_ ?_ ?_ rfl ?_ ?_ ?_ rfl ?_ ?_ ?_
    ?_ ?_ ?_ ?_ p p' <;>
  rcases hyv with rfl | rfl <;> rcases hzv with rfl | rfl <;>
  simp only [c0, c1, c2, d0, d1, d2, lin3_apply, cross_apply, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, ne_eq,
    Matrix.cons_eq_zero_iff, Matrix.zero_empty, Matrix.cons_sub_cons] <;> norm_num <;> linarith

include hw in
/-- The step from an odd strip column `2s + 1` to the even column `2s + 2`. -/
lemma slab_odd (k : Fin (passLen w)) {s : ℕ} (hs : s < w.length) (hk : k.val = 2 * s + 1)
    (p p' : Fin 4) :
    MeetsProperly (bandMap w) (annTri (by have := two_le_passLen w; omega) k p)
      (annTri (by have := two_le_passLen w; omega) k p') := by
  have hN := two_le_passLen w
  have hN0 : 0 < passLen w := by omega
  have hne := nx_ne hN k
  have hk1 : (nx hN0 k).val = 2 * (s + 1) := by
    rw [nx_val_of_lt hN0 k (by unfold passLen at *; omega), hk]; ring
  have hl2 := lvl_perm_add (prefixPerm w (s + 1))
  have hz2 := (zeta_two w hs (prefixPerm w s)).2
  obtain ⟨y, hy, hyv⟩ : ∃ y, lvl (prefixPerm w (s + 1) 0) = y ∧ (y = 1 ∨ y = 2) :=
    ⟨_, rfl, lvl_two _⟩
  obtain ⟨z, hz, hzv⟩ : ∃ z, zeta w s (prefixPerm w s 0) = z ∧ (z = 1 ∨ z = -1) :=
    ⟨_, rfl, (zeta_two w hs (prefixPerm w s)).1⟩
  obtain ⟨c0, c1, c2⟩ := band_col w k (a := s + 1 / 2) (b := -3 / 2) (c := z)
    (a' := s + 1 / 2) (b' := -3 / 2) (c' := -z) (by rw [hk, pt_odd w hs, hz])
    (by rw [hk, pt_odd w hs, hz2, hz])
  obtain ⟨d0, d1, d2⟩ := band_col w (nx hN0 k) (a := s + 1) (b := -y) (c := 0) (a' := s + 1)
    (b' := y - 3) (c' := 0) (by rw [hk1, pt_even w (by omega) hw, hy]; push_cast; rfl)
    (by rw [hk1, pt_even w (by omega) hw]; push_cast; congr 2; linarith)
  refine meets_slab k hne (lin3 0 (3 - 2 * y) z) (lin3 2 (3 - 2 * y) z) (lin3 1 (3 - 2 * y) z)
    (lin3 0 (3 - 2 * y) z (bandMap w (1, k))) (lin3 2 (3 - 2 * y) z (bandMap w (0, k)))
    (lin3 1 (3 - 2 * y) z (bandMap w (1, k))) rfl ?_ ?_ ?_ ?_ ?_ rfl ?_ ?_ ?_ rfl ?_ ?_ ?_
    ?_ ?_ ?_ ?_ p p' <;>
  rcases hyv with rfl | rfl <;> rcases hzv with rfl | rfl <;>
  simp only [c0, c1, c2, d0, d1, d2, lin3_apply, cross_apply, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, ne_eq,
    Matrix.cons_eq_zero_iff, Matrix.zero_empty, Matrix.cons_sub_cons] <;> norm_num <;> linarith

/-- The evaluation used to close every arithmetic goal of a step. -/
macro "band_close" : tactic => `(tactic|
  (simp only [*, lin3_apply, cross_apply, Matrix.cons_val_zero, cornerX, cornerY, lvl_zero_two,
    lvl_one_two, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
    ne_eq, Matrix.cons_eq_zero_iff, Matrix.zero_empty, Matrix.cons_sub_cons] <;>
    norm_num <;> linarith))

include hw in
/-- The steps along the closing arcs, `k = 2m + j`. -/
lemma slab_arc (k : Fin (passLen w)) {j : ℕ} (hj : j ≤ 4) (hk : k.val = 2 * w.length + j)
    (p p' : Fin 4) :
    MeetsProperly (bandMap w) (annTri (by have := two_le_passLen w; omega) k p)
      (annTri (by have := two_le_passLen w; omega) k p') := by
  have hN := two_le_passLen w
  have hN0 : 0 < passLen w := by omega
  have hne := nx_ne hN k
  set m : ℝ := (w.length : ℝ) with hm
  have e0 : pt w 0 k.val 0 = ![cornerX m (lvl (0 : Fin 2)) j, cornerY (lvl (0 : Fin 2)) j, 0] := by
    rw [hk]; exact pt_arcCol w hw 0 hj
  have e2 : pt w 1 k.val 0 = ![cornerX m (lvl (1 : Fin 2)) j, cornerY (lvl (1 : Fin 2)) j, 0] := by
    rw [hk]; exact pt_arcCol w hw 1 hj
  obtain ⟨c0, c1, c2⟩ := band_col w k e0 e2
  rcases (show j < 4 ∨ j = 4 by omega) with hj4 | rfl
  · have hk1 : (nx hN0 k).val = 2 * w.length + (j + 1) := by
      rw [nx_val_of_lt hN0 k (by unfold passLen; omega), hk]; ring
    have f0 : pt w 0 (nx hN0 k).val 0 =
        ![cornerX m (lvl (0 : Fin 2)) (j + 1), cornerY (lvl (0 : Fin 2)) (j + 1), 0] := by
      rw [hk1]; exact pt_arcCol w hw 0 (by omega)
    have f2 : pt w 1 (nx hN0 k).val 0 =
        ![cornerX m (lvl (1 : Fin 2)) (j + 1), cornerY (lvl (1 : Fin 2)) (j + 1), 0] := by
      rw [hk1]; exact pt_arcCol w hw 1 (by omega)
    obtain ⟨d0, d1, d2⟩ := band_col w (nx hN0 k) f0 f2
    interval_cases j
    · refine meets_slab k hne (lin3 0 1 0) (lin3 1 3 0) (lin3 1 4 0)
        (lin3 0 1 0 (bandMap w (1, k))) (lin3 1 3 0 (bandMap w (0, k)))
        (lin3 1 4 0 (bandMap w (1, k))) rfl ?_ ?_ ?_ ?_ ?_ rfl ?_ ?_ ?_ rfl ?_ ?_ ?_
        ?_ ?_ ?_ ?_ p p' <;> band_close
    · refine meets_slab k hne (lin3 (-1) 0 0) (lin3 (-5) 1 0) (lin3 (-7) 1 0)
        (lin3 (-1) 0 0 (bandMap w (1, k))) (lin3 (-5) 1 0 (bandMap w (0, k)))
        (lin3 (-7) 1 0 (bandMap w (1, k))) rfl ?_ ?_ ?_ ?_ ?_ rfl ?_ ?_ ?_ rfl ?_ ?_ ?_
        ?_ ?_ ?_ ?_ p p' <;> band_close
    · refine meets_slab k hne (lin3 0 (-1) 0) (lin3 (-1) (-(2 * m + 5)) 0)
        (lin3 (-1) (-(2 * m + 7)) 0)
        (lin3 0 (-1) 0 (bandMap w (1, k))) (lin3 (-1) (-(2 * m + 5)) 0 (bandMap w (0, k)))
        (lin3 (-1) (-(2 * m + 7)) 0 (bandMap w (1, k))) rfl ?_ ?_ ?_ ?_ ?_ rfl ?_ ?_ ?_ rfl
        ?_ ?_ ?_ ?_ ?_ ?_ ?_ p p' <;> band_close
    · refine meets_slab k hne (lin3 1 0 0) (lin3 5 (-1) 0) (lin3 7 (-1) 0)
        (lin3 1 0 0 (bandMap w (1, k))) (lin3 5 (-1) 0 (bandMap w (0, k)))
        (lin3 7 (-1) 0 (bandMap w (1, k))) rfl ?_ ?_ ?_ ?_ ?_ rfl ?_ ?_ ?_ rfl ?_ ?_ ?_
        ?_ ?_ ?_ ?_ p p' <;> band_close
  · have hk1 : (nx hN0 k).val = 0 := nx_val_last hN0 k (by unfold passLen; omega)
    have f0 : pt w 0 (nx hN0 k).val 0 = ![0, -lvl (0 : Fin 2), 0] := by rw [hk1]; exact pt_zeroCol w hw 0
    have f2 : pt w 1 (nx hN0 k).val 0 = ![0, -lvl (1 : Fin 2), 0] := by rw [hk1]; exact pt_zeroCol w hw 1
    obtain ⟨d0, d1, d2⟩ := band_col w (nx hN0 k) f0 f2
    refine meets_slab k hne (lin3 0 1 0) (lin3 1 2 0) (lin3 1 3 0)
      (lin3 0 1 0 (bandMap w (1, k))) (lin3 1 2 0 (bandMap w (0, k)))
      (lin3 1 3 0 (bandMap w (1, k))) rfl ?_ ?_ ?_ ?_ ?_ rfl ?_ ?_ ?_ rfl ?_ ?_ ?_
      ?_ ?_ ?_ ?_ p p' <;> band_close

end slabs

section boxes

variable (w : BraidWord 2) (hw : endPerm w = 1)

/-- Twice the least `x`-coordinate on column `c` (`m` the length of the word). -/
def cxlo (m c : ℕ) : ℤ := if c ≤ 2 * m then c else if c ≤ 2 * m + 2 then 2 * m + 2 else -4
/-- Twice the greatest `x`-coordinate on column `c`. -/
def cxhi (m c : ℕ) : ℤ := if c ≤ 2 * m then c else if c ≤ 2 * m + 2 then 2 * m + 4 else -2
/-- Twice the least `y`-coordinate on column `c`. -/
def cylo (m c : ℕ) : ℤ := if c ≤ 2 * m + 1 then -4 else if c ≤ 2 * m + 3 then 2 else -4
/-- Twice the greatest `y`-coordinate on column `c`. -/
def cyhi (m c : ℕ) : ℤ := if c ≤ 2 * m + 1 then -2 else if c ≤ 2 * m + 3 then 4 else -2

include hw in
/-- Every point of column `c` lies in its box. -/
lemma col_in_box {c : ℕ} (hc : c < passLen w) (q : Fin 2) :
    ((cxlo w.length c : ℤ) : ℝ) ≤ 2 * pt w q c 0 0 ∧ 2 * pt w q c 0 0 ≤ (cxhi w.length c : ℝ) ∧
      ((cylo w.length c : ℤ) : ℝ) ≤ 2 * pt w q c 0 1 ∧
        2 * pt w q c 0 1 ≤ (cyhi w.length c : ℝ) := by
  unfold passLen at hc
  have hl := lvl_two q
  rcases Nat.lt_or_ge c (2 * w.length + 1) with h | h
  · have h1 : c ≤ 2 * w.length := by omega
    have h2 : c ≤ 2 * w.length + 1 := by omega
    simp only [cxlo, cxhi, cylo, cyhi, h1, h2, if_true]
    rcases Nat.even_or_odd' c with ⟨s, rfl | rfl⟩
    · rw [pt_even w (by omega) hw]
      have := lvl_two (prefixPerm w s q)
      simp only [Matrix.cons_val_zero, Matrix.cons_val_one]
      push_cast
      refine ⟨by linarith, by linarith, ?_, ?_⟩ <;> rcases this with h | h <;> rw [h] <;> norm_num
    · rw [pt_odd w (by omega)]
      simp only [Matrix.cons_val_zero, Matrix.cons_val_one]
      push_cast
      refine ⟨by linarith, by linarith, by norm_num, by norm_num⟩
  · obtain ⟨j, rfl⟩ : ∃ j, c = 2 * w.length + j := ⟨c - 2 * w.length, by omega⟩
    have hj : j ≤ 4 := by omega
    rw [pt_arcCol w hw q hj]
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one]
    interval_cases j <;> simp [cxlo, cxhi, cylo, cyhi, cornerX, cornerY] <;>
      rcases hl with h | h <;> rw [h] <;> norm_num <;> refine ⟨?_, ?_⟩ <;> linarith

end boxes

section far

variable (w : BraidWord 2) (hw : endPerm w = 1)

lemma bandMap_row0 (k : Fin (passLen w)) : bandMap w (0, k) = pt w 0 k.val 0 := rfl
lemma bandMap_row2 (k : Fin (passLen w)) : bandMap w (2, k) = pt w 1 k.val 0 := rfl

/-- Two steps whose boxes are separated by a linear functional, with integer bounds on twice
its values, meet properly. -/
lemma sep_steps (hN0 : 0 < passLen w) (ℓ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (k k' : Fin (passLen w))
    (A B A' B' : ℤ) (hA : ∀ q, 2 * ℓ (pt w q k.val 0) ≤ A)
    (hB : ∀ q, 2 * ℓ (pt w q (nx hN0 k).val 0) ≤ B)
    (hA' : ∀ q, (A' : ℝ) ≤ 2 * ℓ (pt w q k'.val 0))
    (hB' : ∀ q, (B' : ℝ) ≤ 2 * ℓ (pt w q (nx hN0 k').val 0))
    (h : A < A' ∧ B < A' ∧ A < B' ∧ B < B') (p p' : Fin 4) :
    MeetsProperly (bandMap w) (annTri hN0 k p) (annTri hN0 k' p') := by
  have hf := bandMap_mid w
  have e1 : A ≤ max A B := le_max_left _ _
  have e2 : B ≤ max A B := le_max_right _ _
  have e3 : max A B + 1 ≤ A' := Int.add_one_le_iff.2 (max_lt h.1 h.2.1)
  have e4 : max A B + 1 ≤ B' := Int.add_one_le_iff.2 (max_lt h.2.2.1 h.2.2.2)
  have r1 : (A : ℝ) ≤ max A B := by exact_mod_cast e1
  have r2 : (B : ℝ) ≤ max A B := by exact_mod_cast e2
  have r3 : ((max A B : ℤ) : ℝ) + 1 ≤ A' := by exact_mod_cast e3
  have r4 : ((max A B : ℤ) : ℝ) + 1 ≤ B' := by exact_mod_cast e4
  refine meets_strict ℓ (((max A B : ℤ) : ℝ) / 2 + 1 / 4) k k' ?_ ?_ ?_ ?_ p p'
  · refine rows_lt hf ℓ ?_ ?_
    · rw [bandMap_row0]; linarith [hA 0]
    · rw [bandMap_row2]; linarith [hA 1]
  · refine rows_lt hf ℓ ?_ ?_
    · rw [bandMap_row0]; linarith [hB 0]
    · rw [bandMap_row2]; linarith [hB 1]
  · refine rows_gt hf ℓ ?_ ?_
    · rw [bandMap_row0]; linarith [hA' 0]
    · rw [bandMap_row2]; linarith [hA' 1]
  · refine rows_gt hf ℓ ?_ ?_
    · rw [bandMap_row0]; linarith [hB' 0]
    · rw [bandMap_row2]; linarith [hB' 1]

lemma nx_cases (hN0 : 0 < passLen w) (k : Fin (passLen w)) :
    ((nx hN0 k).val = k.val + 1 ∧ k.val + 1 < passLen w) ∨
      ((nx hN0 k).val = 0 ∧ k.val + 1 = passLen w) := by
  have := k.isLt
  rcases Nat.lt_or_ge (k.val + 1) (passLen w) with h | h
  · exact Or.inl ⟨nx_val_of_lt hN0 k h, h⟩
  · exact Or.inr ⟨nx_val_last hN0 k (by omega), by omega⟩

section boxlemmas
variable {m c : ℕ}
lemma cx_strip (h : c ≤ 2 * m) : cxlo m c = c ∧ cxhi m c = c := by simp [cxlo, cxhi, h]
lemma cx_mid (h : 2 * m < c) (h' : c ≤ 2 * m + 2) :
    cxlo m c = 2 * m + 2 ∧ cxhi m c = 2 * m + 4 := by
  simp [cxlo, cxhi, h', show ¬ c ≤ 2 * m by omega]
lemma cx_far (h : 2 * m + 2 < c) : cxlo m c = -4 ∧ cxhi m c = -2 := by
  simp [cxlo, cxhi, show ¬ c ≤ 2 * m by omega, show ¬ c ≤ 2 * m + 2 by omega]
lemma cy_low (h : c ≤ 2 * m + 1) : cylo m c = -4 ∧ cyhi m c = -2 := by simp [cylo, cyhi, h]
lemma cy_mid (h : 2 * m + 1 < c) (h' : c ≤ 2 * m + 3) : cylo m c = 2 ∧ cyhi m c = 4 := by
  simp [cylo, cyhi, h', show ¬ c ≤ 2 * m + 1 by omega]
lemma cy_far (h : 2 * m + 3 < c) : cylo m c = -4 ∧ cyhi m c = -2 := by
  simp [cylo, cyhi, show ¬ c ≤ 2 * m + 1 by omega, show ¬ c ≤ 2 * m + 3 by omega]
end boxlemmas

set_option maxHeartbeats 2000000 in
/-- The combinatorial core: two steps sharing no column have boxes separated in `x` or
in `y`. -/
lemma far_sep (m k k' n n' : ℕ) (hm : 0 < m) (hK : k < 2 * m + 5) (hK' : k' < 2 * m + 5)
    (n1 : (n = k + 1 ∧ k + 1 < 2 * m + 5) ∨ (n = 0 ∧ k + 1 = 2 * m + 5))
    (n2 : (n' = k' + 1 ∧ k' + 1 < 2 * m + 5) ∨ (n' = 0 ∧ k' + 1 = 2 * m + 5))
    (i1 : k ≠ k') (i2 : k' ≠ n) (i3 : k ≠ n') :
    (cxhi m k < cxlo m k' ∧ cxhi m n < cxlo m k' ∧ cxhi m k < cxlo m n' ∧ cxhi m n < cxlo m n') ∨
    (cxhi m k' < cxlo m k ∧ cxhi m n' < cxlo m k ∧ cxhi m k' < cxlo m n ∧ cxhi m n' < cxlo m n) ∨
    (cyhi m k < cylo m k' ∧ cyhi m n < cylo m k' ∧ cyhi m k < cylo m n' ∧ cyhi m n < cylo m n') ∨
    (cyhi m k' < cylo m k ∧ cyhi m n' < cylo m k ∧ cyhi m k' < cylo m n ∧ cyhi m n' < cylo m n) := by
  have R : ∀ c, c < 2 * m + 5 → c < 2 * m ∨ c = 2 * m ∨ c = 2 * m + 1 ∨ c = 2 * m + 2 ∨
      c = 2 * m + 3 ∨ c = 2 * m + 4 := fun c hc => by omega
  rcases R k hK with h | rfl | rfl | rfl | rfl | rfl <;>
  rcases R k' hK' with h' | rfl | rfl | rfl | rfl | rfl <;>
  rcases n1 with ⟨rfl, e1⟩ | ⟨rfl, e1⟩ <;> rcases n2 with ⟨rfl, e2⟩ | ⟨rfl, e2⟩ <;>
  first
  | (exfalso; omega)
  | (simp (disch := omega) only [cx_strip, cx_mid, cx_far, cy_low, cy_mid, cy_far]; omega)

include hw in
/-- **Steps that share no column meet properly.** -/
theorem meets_far (hm : 0 < w.length) (hN0 : 0 < passLen w) (k k' : Fin (passLen w))
    (h1 : k ≠ k') (h2 : k' ≠ nx hN0 k) (h3 : k ≠ nx hN0 k') (p p' : Fin 4) :
    MeetsProperly (bandMap w) (annTri hN0 k p) (annTri hN0 k' p') := by
  have hK := k.isLt
  have hK' := k'.isLt
  have n1 := nx_cases w hN0 k
  have n2 := nx_cases w hN0 k'
  have i1 : k.val ≠ k'.val := fun h => h1 (Fin.ext h)
  have i2 : k'.val ≠ (nx hN0 k).val := fun h => h2 (Fin.ext h)
  have i3 : k.val ≠ (nx hN0 k').val := fun h => h3 (Fin.ext h)
  have hc1 := fun q => col_in_box w hw hK q
  have hc2 := fun q => col_in_box w hw (nx hN0 k).isLt q
  have hc3 := fun q => col_in_box w hw hK' q
  have hc4 := fun q => col_in_box w hw (nx hN0 k').isLt q
  unfold passLen at hK hK' n1 n2
  have H := far_sep w.length k.val k'.val (nx hN0 k).val (nx hN0 k').val hm (by omega) (by omega)
    n1 n2 i1 i2 i3
  rcases H with H | H | H | H
  · exact sep_steps w hN0 (lin3 1 0 0) k k' _ _ _ _ (fun q => by simp; linarith [hc1 q])
      (fun q => by simp; linarith [hc2 q]) (fun q => by simp; linarith [hc3 q])
      (fun q => by simp; linarith [hc4 q]) H p p'
  · exact (sep_steps w hN0 (lin3 1 0 0) k' k _ _ _ _ (fun q => by simp; linarith [hc3 q])
      (fun q => by simp; linarith [hc4 q]) (fun q => by simp; linarith [hc1 q])
      (fun q => by simp; linarith [hc2 q]) H p' p).symm
  · exact sep_steps w hN0 (lin3 0 1 0) k k' _ _ _ _ (fun q => by simp; linarith [hc1 q])
      (fun q => by simp; linarith [hc2 q]) (fun q => by simp; linarith [hc3 q])
      (fun q => by simp; linarith [hc4 q]) H p p'
  · exact (sep_steps w hN0 (lin3 0 1 0) k' k _ _ _ _ (fun q => by simp; linarith [hc3 q])
      (fun q => by simp; linarith [hc4 q]) (fun q => by simp; linarith [hc1 q])
      (fun q => by simp; linarith [hc2 q]) H p' p).symm

end far

section adj

variable (w : BraidWord 2) (hw : endPerm w = 1)

/-- The two boundary vertices of a column of the band are distinct. -/
lemma band_PQ (j : Fin (passLen w)) : bandMap w (0, j) ≠ bandMap w (2, j) := by
  intro h
  have := (pt_injective w j.isLt j.isLt (u := 0) (u' := 0) ⟨le_rfl, one_pos⟩ ⟨le_rfl, one_pos⟩
    h).1
  exact absurd this (by decide)

/-- Consecutive steps meet properly once a functional is below a level on the first column,
at it on the shared column and above it on the third. -/
lemma band_adj (hN0 : 0 < passLen w) (ℓ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (c : ℝ) (k : Fin (passLen w))
    {j₁ j₂ : ℕ} (e₁ : (nx hN0 k).val = j₁) (e₂ : (nx hN0 (nx hN0 k)).val = j₂)
    (hk : ∀ q, ℓ (pt w q k.val 0) < c) (h₁ : ∀ q, ℓ (pt w q j₁ 0) = c)
    (h₂ : ∀ q, c < ℓ (pt w q j₂ 0)) (p p' : Fin 4) :
    MeetsProperly (bandMap w) (annTri hN0 k p) (annTri hN0 (nx hN0 k) p') := by
  have hf := bandMap_mid w
  subst e₁ e₂
  exact meets_adj (two_le_passLen w) hf ℓ c k (rows_lt hf ℓ (hk 0) (hk 1))
    (rows_eq hf ℓ (h₁ 0) (h₁ 1)) (rows_gt hf ℓ (h₂ 0) (h₂ 1)) (band_PQ w _) p p'

include hw in
lemma x_strip {c : ℕ} (hc : c ≤ 2 * w.length) (q : Fin 2) : 2 * pt w q c 0 0 = c := by
  have h := col_in_box w hw (c := c) (by unfold passLen; omega) q
  rw [(cx_strip hc).1, (cx_strip hc).2] at h
  push_cast at h
  linarith [h.1, h.2.1]

include hw in
lemma x_ge {c : ℕ} (hc : c ≤ 2 * w.length + 2) (q : Fin 2) : (c : ℝ) ≤ 2 * pt w q c 0 0 := by
  rcases Nat.lt_or_ge (2 * w.length) c with h | h
  · have hb := col_in_box w hw (c := c) (by unfold passLen; omega) q
    rw [(cx_mid h hc).1] at hb
    have : (c : ℝ) ≤ 2 * w.length + 2 := by exact_mod_cast hc
    push_cast at hb; linarith [hb.1]
  · rw [x_strip w hw h]

include hw in
/-- **Consecutive steps meet properly.** -/
theorem meets_next (hm : 0 < w.length) (hN0 : 0 < passLen w) (k : Fin (passLen w))
    (p p' : Fin 4) : MeetsProperly (bandMap w) (annTri hN0 k p) (annTri hN0 (nx hN0 k) p') := by
  have hK := k.isLt
  unfold passLen at hK
  have nv : ∀ j : Fin (passLen w), j.val + 1 < passLen w → (nx hN0 j).val = j.val + 1 :=
    fun j hj => nx_val_of_lt hN0 j hj
  have hl : ∀ q : Fin 2, lvl q = 1 ∨ lvl q = 2 := lvl_two
  have hL : (0 : ℝ) ≤ w.length := Nat.cast_nonneg _
  rcases (show k.val < 2 * w.length ∨ k.val = 2 * w.length ∨ k.val = 2 * w.length + 1 ∨ k.val = 2 * w.length + 2 ∨
      k.val = 2 * w.length + 3 ∨ k.val = 2 * w.length + 4 by omega) with h | h | h | h | h | h
  · -- a strip step: the `x`-coordinate increases by `1/2` per column
    have e₁ := nv k (by unfold passLen; omega)
    have e₂ : (nx hN0 (nx hN0 k)).val = k.val + 2 := by
      rw [nv _ (by rw [e₁]; unfold passLen; omega), e₁]
    refine band_adj w hN0 (lin3 1 0 0) ((k.val + 1 : ℝ) / 2) k e₁ e₂ (fun q => ?_) (fun q => ?_)
      (fun q => ?_) p p'
    · have := x_strip w hw (c := k.val) (by omega) q
      simp only [lin3_apply]; linarith
    · have := x_strip w hw (c := k.val + 1) (by omega) q
      push_cast at this; simp only [lin3_apply]; linarith
    · have := x_ge w hw (c := k.val + 2) (by omega) q
      push_cast at this; simp only [lin3_apply]; linarith
  · have e₁ : (nx hN0 k).val = 2 * w.length + 1 := by
      rw [nv k (by unfold passLen; omega)]; omega
    have e₂ : (nx hN0 (nx hN0 k)).val = 2 * w.length + 2 := by
      rw [nv _ (by rw [e₁]; unfold passLen; omega), e₁]
    refine band_adj w hN0 (lin3 1 1 0) (w.length : ℝ) k e₁ e₂ (fun q => ?_) (fun q => ?_) (fun q => ?_) p p'
    · rw [h, ← Nat.add_zero (2 * w.length), pt_arcCol w hw q (by norm_num)]
      rcases hl q with hq | hq <;> simp [cornerX, cornerY, hq]
    · rw [pt_arcCol w hw q (by norm_num)]
      rcases hl q with hq | hq <;> simp [cornerX, cornerY, hq]
    · rw [pt_arcCol w hw q (by norm_num)]
      rcases hl q with hq | hq <;> simp [cornerX, cornerY, hq] <;> linarith
  · have e₁ : (nx hN0 k).val = 2 * w.length + 2 := by
      rw [nv k (by unfold passLen; omega)]; omega
    have e₂ : (nx hN0 (nx hN0 k)).val = 2 * w.length + 3 := by
      rw [nv _ (by rw [e₁]; unfold passLen; omega), e₁]
    refine band_adj w hN0 (lin3 (-1) 1 0) (-(w.length : ℝ)) k e₁ e₂ (fun q => ?_) (fun q => ?_) (fun q => ?_)
      p p'
    · rw [h, pt_arcCol w hw q (by norm_num)]
      rcases hl q with hq | hq <;> simp [cornerX, cornerY, hq]
    · rw [pt_arcCol w hw q (by norm_num)]
      rcases hl q with hq | hq <;> simp [cornerX, cornerY, hq]
    · rw [pt_arcCol w hw q (by norm_num)]
      rcases hl q with hq | hq <;> simp [cornerX, cornerY, hq] <;> linarith
  · have e₁ : (nx hN0 k).val = 2 * w.length + 3 := by
      rw [nv k (by unfold passLen; omega)]; omega
    have e₂ : (nx hN0 (nx hN0 k)).val = 2 * w.length + 4 := by
      rw [nv _ (by rw [e₁]; unfold passLen; omega), e₁]
    refine band_adj w hN0 (lin3 (-1) (-1) 0) 0 k e₁ e₂ (fun q => ?_) (fun q => ?_) (fun q => ?_)
      p p'
    · rw [h, pt_arcCol w hw q (by norm_num)]
      rcases hl q with hq | hq <;> simp [cornerX, cornerY, hq] <;> linarith
    · rw [pt_arcCol w hw q (by norm_num)]
      rcases hl q with hq | hq <;> simp [cornerX, cornerY, hq]
    · rw [pt_arcCol w hw q (by norm_num)]
      rcases hl q with hq | hq <;> simp [cornerX, cornerY, hq]
  · have e₁ : (nx hN0 k).val = 2 * w.length + 4 := by
      rw [nv k (by unfold passLen; omega)]; omega
    have e₂ : (nx hN0 (nx hN0 k)).val = 0 := by
      rw [nx_val_last hN0 _ (by rw [e₁]; unfold passLen; omega)]
    refine band_adj w hN0 (lin3 1 (-1) 0) 0 k e₁ e₂ (fun q => ?_) (fun q => ?_) (fun q => ?_)
      p p'
    · rw [h, pt_arcCol w hw q (by norm_num)]
      rcases hl q with hq | hq <;> simp [cornerX, cornerY, hq]
    · rw [pt_arcCol w hw q (by norm_num)]
      rcases hl q with hq | hq <;> simp [cornerX, cornerY, hq]
    · rw [pt_zeroCol w hw q]
      rcases hl q with hq | hq <;> simp [hq]
  · have e₁ : (nx hN0 k).val = 0 := nx_val_last hN0 k (by unfold passLen; omega)
    have e₂ : (nx hN0 (nx hN0 k)).val = 1 := by
      rw [nv _ (by rw [e₁]; unfold passLen; omega), e₁]
    refine band_adj w hN0 (lin3 1 0 0) 0 k e₁ e₂ (fun q => ?_) (fun q => ?_) (fun q => ?_) p p'
    · have hb := col_in_box w hw k.isLt q
      rw [(cx_far (m := w.length) (c := k.val) (by omega)).2] at hb
      simp only [lin3_apply]; push_cast at hb; linarith [hb.2.1]
    · rw [pt_zeroCol w hw q]; simp
    · have := x_strip w hw (c := 1) (by omega) q
      simp only [lin3_apply]; push_cast at this; linarith

include hw in
/-- **The twisted band is embedded.** For a two-strand braid word of positive length whose
strand permutation is trivial, the band spanned by the two closure strands (row `0` and row `2`,
with the midpoint core as row `1`) is an embedded annulus. -/
theorem bandMap_embedded (hm : 0 < w.length) :
    (annulus (passLen w) (two_le_passLen w)).Embedded (bandMap w) := by
  have hN := two_le_passLen w
  refine annulus_embedded hN fun k p k' p' => ?_
  have hN0 : 0 < passLen w := by omega
  by_cases e : k = k'
  · subst e
    have hK := k.isLt
    unfold passLen at hK
    rcases Nat.lt_or_ge k.val (2 * w.length) with h | h
    · rcases Nat.even_or_odd' k.val with ⟨s, hs | hs⟩
      · exact slab_even w hw k (by omega) hs p p'
      · exact slab_odd w hw k (by omega) hs p p'
    · exact slab_arc w hw k (j := k.val - 2 * w.length) (by omega) (by omega) p p'
  by_cases e₂ : k' = nx hN0 k
  · subst e₂; exact meets_next w hw hm hN0 k p p'
  by_cases e₃ : k = nx hN0 k'
  · subst e₃; exact (meets_next w hw hm hN0 k' p' p).symm
  exact meets_far w hw hm hN0 k k' e e₂ e₃ p p'

end adj

section cobound

/-- **Two polygons cobound an embedded annulus**: they have the same number of vertices and are
the two boundary rows, traversed in parallel, of an embedded realization of the standard
annulus. -/
def CoboundAnnulus (P Q : Polygon ℝ (Fin 3 → ℝ)) : Prop :=
  ∃ (N : ℕ) (hN : 2 ≤ N) (eP : P.n + 1 = N) (eQ : Q.n + 1 = N)
    (f : Fin 3 × Fin N → Fin 3 → ℝ), (annulus N hN).Embedded f ∧
      (∀ k : Fin N, f (0, k) = P.v (Fin.cast eP.symm k)) ∧
      (∀ k : Fin N, f (2, k) = Q.v (Fin.cast eQ.symm k))

variable (w : BraidWord 2) (hw : endPerm w = 1)

include hw in
lemma period_of_pure (r : Fin 2) : period w r = 1 := by
  unfold period; rw [hw, Equiv.Perm.coe_one]; exact Function.minimalPeriod_id

include hw in
lemma closureComp_card (r : Fin 2) : (closureComp w r).n + 1 = passLen w := by
  rw [closureComp_N, period_of_pure w hw, one_mul]

include hw in
lemma closureComp_v_eq (r : Fin 2) (k : Fin (passLen w)) :
    (closureComp w r).v (Fin.cast (closureComp_card w hw r).symm k) = pt w r k.val 0 := by
  show compVerts w r k.val = _
  unfold compVerts
  rw [hw, one_pow, Nat.mod_eq_of_lt k.isLt]
  rfl

include hw in
/-- **The two components of a pure two-strand braid closure cobound an embedded annulus**: the
twisted band. -/
theorem closure_cobound (hm : 0 < w.length) :
    CoboundAnnulus (closureComp w 0) (closureComp w 1) :=
  ⟨passLen w, two_le_passLen w, closureComp_card w hw 0, closureComp_card w hw 1, bandMap w,
    bandMap_embedded w hw hm, fun k => (closureComp_v_eq w hw 0 k).symm,
    fun k => (closureComp_v_eq w hw 1 k).symm⟩

end cobound

end GeomBraid

end QOU.MathlibExt.PL
