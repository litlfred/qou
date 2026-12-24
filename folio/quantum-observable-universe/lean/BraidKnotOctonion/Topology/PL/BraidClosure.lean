-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.PieceInjective
import BraidKnotOctonion.BraidClosure

set_option autoImplicit false

/-!
# The geometric closure of a braid word

A braid word `w` on `n` strands is realized as a polygonal link in `ℝ³`.

## The model

Strand position `q : Fin n` sits at level `lvl q = q + 1`. The braid occupies the strip
`0 ≤ x ≤ m` (`m` the length of `w`), `y < 0`: at `x = s` the strand at position `q` is at
`(s, -lvl q, 0)`. Crossing `s` (generator `σ_i`, positions `i` and `i + 1`) is drawn on
`[s, s + 1]` with a middle vertex at `x = s + 1/2`, where the two strands are at height
`z = +1` and `z = -1`: the strand at position `i` is over for `σ_i`, under for `σ_i⁻¹`. The
other strands run straight at `z = 0`.

A strand leaving the strip at position `q` (`x = m`, `y = -a`, `a = lvl q`) closes up around
the rectangle `(m, -a) → (m + a, -a) → (m + a, a) → (-a, a) → (-a, -a) → (0, -a)`. These arcs
are nested (`closureLevel` reads `a` off any of their points), and they meet the strip only in
their endpoints.

So every point of the link is `pt p k u` for a unique strand start `p`, phase `k < 2m + 5`
and `u ∈ [0, 1)` (`pt_injective`); the components are the cycles of the strand permutation.

## What is a DEFINITION here

* `prefixPerm w s` — the permutation of positions after the first `s` crossings.
* `pt w p k u` — the point at parameter `u` on piece `k` of the pass of the strand starting at
  position `p`.
* `closureComp w r` — the polygon of the component through `r`.
* `closureLink w` — the closure, a `PolygonalLink ℝ (Fin 3 → ℝ)`.

## What is a THEOREM here

* `closureRect_injective` — the closing arcs are disjoint and each is injective.
* `pt_injective` — **the pieces of all passes are jointly injective.**
* `closureLink_k` — the components are the orbits of the strand permutation.
-/

namespace QOU.MathlibExt.PL

namespace GeomBraid

open Set

/-! ## 1. The closing rectangles (plane geometry) -/

/-- The point at parameter `u` on side `j` of the closing arc at level `a`, for a strip of
length `m`. -/
noncomputable def closureRect (m a : ℝ) : ℕ → ℝ → ℝ × ℝ
  | 0, u => (m + a * u, -a)
  | 1, u => (m + a, -a + 2 * a * u)
  | 2, u => (m + a - (m + 2 * a) * u, a)
  | 3, u => (-a, a - 2 * a * u)
  | _, u => (-a + a * u, -a)

/-- Reads the level off a point of a closing arc. -/
noncomputable def closureLevel (m : ℝ) (z : ℝ × ℝ) : ℝ := max (max (z.1 - m) (-z.1)) |z.2|

lemma closureLevel_rect {m a : ℝ} (hm : 0 ≤ m) (ha : 0 < a) {j : ℕ} (hj : j < 5) {u : ℝ}
    (hu : u ∈ Ico (0 : ℝ) 1) : closureLevel m (closureRect m a j u) = a := by
  obtain ⟨hu0, hu1⟩ := hu
  have h1 : 0 ≤ a * u := mul_nonneg ha.le hu0
  have h2 : a * u < a := by nlinarith
  have h3 : 0 ≤ (m + 2 * a) * u := mul_nonneg (by linarith) hu0
  have h4 : (m + 2 * a) * u < m + 2 * a := by nlinarith
  interval_cases j <;>
    simp only [closureRect, closureLevel] <;>
    apply le_antisymm <;>
    simp only [max_le_iff, le_max_iff, abs_le, le_abs] <;>
    first
    | (refine ⟨⟨by linarith, by linarith⟩, by linarith, by linarith⟩)
    | (right; first | (left; linarith) | (right; linarith))
    | (left; first | (left; linarith) | (right; linarith))

/-- **The closing arcs are disjoint, and each is injective on its half-open sides.** -/
theorem closureRect_injective {m a a' : ℝ} (hm : 0 ≤ m) (ha : 0 < a) (ha' : 0 < a')
    {j j' : ℕ} (hj : j < 5) (hj' : j' < 5) {u u' : ℝ} (hu : u ∈ Ico (0 : ℝ) 1)
    (hu' : u' ∈ Ico (0 : ℝ) 1) (h : closureRect m a j u = closureRect m a' j' u') :
    a = a' ∧ j = j' ∧ u = u' := by
  have haa : a = a' := by
    have := congrArg (closureLevel m) h
    rwa [closureLevel_rect hm ha hj hu, closureLevel_rect hm ha' hj' hu'] at this
  subst haa
  obtain ⟨hu0, hu1⟩ := hu
  obtain ⟨hu0', hu1'⟩ := hu'
  have h1 : 0 ≤ a * u := mul_nonneg ha.le hu0
  have h2 : a * u < a := by nlinarith
  have h1' : 0 ≤ a * u' := mul_nonneg ha.le hu0'
  have h2' : a * u' < a := by nlinarith
  have h3 : 0 ≤ (m + 2 * a) * u := mul_nonneg (by linarith) hu0
  have h4 : (m + 2 * a) * u < m + 2 * a := by nlinarith
  have h3' : 0 ≤ (m + 2 * a) * u' := mul_nonneg (by linarith) hu0'
  have h4' : (m + 2 * a) * u' < m + 2 * a := by nlinarith
  have hne : (m + 2 * a) ≠ 0 := by linarith
  refine ⟨rfl, ?_⟩
  interval_cases j <;> interval_cases j' <;>
    simp only [closureRect, Prod.mk.injEq] at h <;> obtain ⟨hx, hy⟩ := h <;>
    first
    | (exact ⟨rfl, mul_left_cancel₀ ha.ne' (by linarith)⟩)
    | (exact ⟨rfl, mul_left_cancel₀ (by linarith : (2 * a) ≠ 0) (by linarith)⟩)
    | (exact ⟨rfl, mul_left_cancel₀ hne (by linarith)⟩)
    | (exfalso; linarith)


/-! ## 2. Positions and heights in the strip -/

open QOU.BraidKnot QOU.Knot.BraidClosure

variable {n : ℕ} (w : BraidWord n)

/-- The permutation of positions after the first `s` crossings (read left to right). -/
def prefixPerm : ℕ → Equiv.Perm (Fin n)
  | 0 => 1
  | s + 1 => if h : s < w.length then crossingSwap (w.get ⟨s, h⟩) * prefixPerm s
      else prefixPerm s

/-- The strand permutation: position at the end of the strip of the strand starting at `p`. -/
def endPerm : Equiv.Perm (Fin n) := prefixPerm w w.length

lemma prefixPerm_succ {s : ℕ} (h : s < w.length) (p : Fin n) :
    prefixPerm w (s + 1) p = crossingSwap (w.get ⟨s, h⟩) (prefixPerm w s p) := by
  simp [prefixPerm, h]

/-- The level of a position: `q + 1`. -/
def lvl (q : Fin n) : ℝ := (q.val : ℝ) + 1

lemma one_le_lvl (q : Fin n) : 1 ≤ lvl q := by
  unfold lvl; have : (0 : ℝ) ≤ q.val := Nat.cast_nonneg _; linarith

lemma lvl_injective : Function.Injective (lvl (n := n)) := fun a b h => by
  unfold lvl at h; exact Fin.ext (by exact_mod_cast (by linarith : (a.val : ℝ) = b.val))

/-- The height at the middle of crossing `s` of the strand at position `q` before it:
`+1` over, `-1` under, `0` not involved. -/
def zeta (s : ℕ) (q : Fin n) : ℝ :=
  if h : s < w.length then
    if q = loIdx (w.get ⟨s, h⟩).gen then (if (w.get ⟨s, h⟩).positive then 1 else -1)
    else if q = hiIdx (w.get ⟨s, h⟩).gen then (if (w.get ⟨s, h⟩).positive then -1 else 1)
    else 0
  else 0

/-- The `(y, z)` coordinates, at parameter `u` on half-piece `b ∈ {0, 1}` of crossing `s`, of
the strand at position `q` before the crossing. -/
noncomputable def stripYZ (s : ℕ) (q : Fin n) (b : ℕ) (u : ℝ) : ℝ × ℝ :=
  let y0 := -lvl q
  let y1 := -lvl (if h : s < w.length then crossingSwap (w.get ⟨s, h⟩) q else q)
  if b = 0 then (y0 + u * (y1 - y0) / 2, u * zeta w s q)
  else ((y0 + y1) / 2 + u * (y1 - y0) / 2, (1 - u) * zeta w s q)

lemma stripYZ_fst_le (s : ℕ) (q : Fin n) (b : ℕ) {u : ℝ} (hu : u ∈ Ico (0 : ℝ) 1) :
    (stripYZ w s q b u).1 ≤ -1 := by
  obtain ⟨hu0, hu1⟩ := hu
  unfold stripYZ
  generalize (if h : s < w.length then crossingSwap (w.get ⟨s, h⟩) q else q) = q1
  have h1 := one_le_lvl q
  have h2 := one_le_lvl q1
  split_ifs <;> simp only <;> nlinarith

section strip

variable {w} {s : ℕ} (hs : s < w.length)

/-- The signed over/under number of crossing `s`: `+1` for `σ_i`, `-1` for `σ_i⁻¹`. -/
def sgn (hs : s < w.length) : ℝ := if (w.get ⟨s, hs⟩).positive then 1 else -1

lemma sgn_sq : sgn hs * sgn hs = 1 := by unfold sgn; split_ifs <;> norm_num

lemma lvl_lo : lvl (loIdx (w.get ⟨s, hs⟩).gen) = ((w.get ⟨s, hs⟩).gen.val : ℝ) + 1 := by
  simp [lvl, loIdx]

lemma lvl_hi : lvl (hiIdx (w.get ⟨s, hs⟩).gen) = ((w.get ⟨s, hs⟩).gen.val : ℝ) + 2 := by
  simp [lvl, hiIdx]; ring

lemma stripYZ_lo (b : ℕ) (u : ℝ) :
    stripYZ w s (loIdx (w.get ⟨s, hs⟩).gen) b u =
      if b = 0 then (-((w.get ⟨s, hs⟩).gen.val + 1 : ℝ) - u / 2, u * sgn hs)
      else (-((w.get ⟨s, hs⟩).gen.val + 1 : ℝ) - 1 / 2 - u / 2, (1 - u) * sgn hs) := by
  have hz : zeta w s (loIdx (w.get ⟨s, hs⟩).gen) = sgn hs := by simp [zeta, hs, sgn]
  have hsw : crossingSwap (w.get ⟨s, hs⟩) (loIdx (w.get ⟨s, hs⟩).gen) =
      hiIdx (w.get ⟨s, hs⟩).gen := by simp [crossingSwap]
  unfold stripYZ
  simp only [hs, dite_true, hsw, hz, lvl_lo, lvl_hi]
  split_ifs <;> (ext <;> simp only <;> ring)

lemma stripYZ_hi (b : ℕ) (u : ℝ) :
    stripYZ w s (hiIdx (w.get ⟨s, hs⟩).gen) b u =
      if b = 0 then (-((w.get ⟨s, hs⟩).gen.val + 2 : ℝ) + u / 2, -(u * sgn hs))
      else (-((w.get ⟨s, hs⟩).gen.val + 1 : ℝ) - 1 / 2 + u / 2, -((1 - u) * sgn hs)) := by
  have hne := loIdx_ne_hiIdx (w.get ⟨s, hs⟩).gen
  have hz : zeta w s (hiIdx (w.get ⟨s, hs⟩).gen) = -sgn hs := by
    simp only [zeta, hs, dite_true, if_neg (Ne.symm hne), if_true, sgn]; split_ifs <;> norm_num
  have hsw : crossingSwap (w.get ⟨s, hs⟩) (hiIdx (w.get ⟨s, hs⟩).gen) =
      loIdx (w.get ⟨s, hs⟩).gen := by simp [crossingSwap]
  unfold stripYZ
  simp only [hs, dite_true, hsw, hz, lvl_lo, lvl_hi]
  split_ifs <;> (ext <;> simp only <;> ring)

lemma stripYZ_other (b : ℕ) (u : ℝ) {q : Fin n} (h1 : q ≠ loIdx (w.get ⟨s, hs⟩).gen)
    (h2 : q ≠ hiIdx (w.get ⟨s, hs⟩).gen) : stripYZ w s q b u = (-lvl q, 0) := by
  have hz : zeta w s q = 0 := by unfold zeta; rw [dif_pos hs, if_neg h1, if_neg h2]
  have hsw : crossingSwap (w.get ⟨s, hs⟩) q = q := by
    simp only [crossingSwap]; exact Equiv.swap_apply_of_ne_of_ne h1 h2
  unfold stripYZ
  simp only [hs, dite_true, hsw, hz]
  split_ifs <;> (ext <;> simp only <;> ring)

lemma lvl_far {q : Fin n} (h1 : q ≠ loIdx (w.get ⟨s, hs⟩).gen)
    (h2 : q ≠ hiIdx (w.get ⟨s, hs⟩).gen) :
    lvl q ≤ ((w.get ⟨s, hs⟩).gen.val : ℝ) ∨ ((w.get ⟨s, hs⟩).gen.val : ℝ) + 3 ≤ lvl q := by
  have e1 : q.val ≠ (w.get ⟨s, hs⟩).gen.val := fun e => h1 (Fin.ext (by simp [loIdx, e]))
  have e2 : q.val ≠ (w.get ⟨s, hs⟩).gen.val + 1 := fun e => h2 (Fin.ext (by simp [hiIdx, e]))
  unfold lvl
  rcases Nat.lt_or_gt_of_ne e1 with h | h
  · left; have : (q.val : ℝ) + 1 ≤ (w.get ⟨s, hs⟩).gen.val := by exact_mod_cast h
    linarith
  · right
    have : ((w.get ⟨s, hs⟩).gen.val : ℝ) + 2 ≤ q.val := by
      exact_mod_cast (by omega : (w.get ⟨s, hs⟩).gen.val + 2 ≤ q.val)
    linarith

include hs in
/-- **Distinct strands are at distinct `(y, z)` at every parameter.** -/
theorem stripYZ_injective {b : ℕ} (hb : b < 2) {u : ℝ} (hu : u ∈ Ico (0 : ℝ) 1)
    {q q' : Fin n} (h : stripYZ w s q b u = stripYZ w s q' b u) : q = q' := by
  obtain ⟨hu0, hu1⟩ := hu
  have hsq := sgn_sq hs
  set lo := loIdx (w.get ⟨s, hs⟩).gen with hlo
  set hi := hiIdx (w.get ⟨s, hs⟩).gen with hhi
  set i : ℝ := ((w.get ⟨s, hs⟩).gen.val : ℝ)
  have hne : lo ≠ hi := loIdx_ne_hiIdx _
  have cls : ∀ q : Fin n, q = lo ∨ q = hi ∨ (q ≠ lo ∧ q ≠ hi) := by
    intro q; by_cases a : q = lo <;> by_cases b : q = hi <;> tauto
  by_contra hqq
  rcases cls q with rfl | rfl | ⟨h1, h2⟩ <;> rcases cls q' with rfl | rfl | ⟨h1', h2'⟩
  all_goals first | exact hqq rfl | skip
  · rw [stripYZ_lo hs, stripYZ_hi hs] at h
    interval_cases b <;> simp only [if_true, one_ne_zero, if_false, Prod.mk.injEq] at h <;>
      obtain ⟨hy, hz⟩ := h <;>
      first
      | nlinarith
      | (have h0 : (1 - u) * sgn hs = 0 := by linarith
         have h3 := congrArg (· * sgn hs) h0
         simp only [mul_assoc, hsq, zero_mul, mul_one] at h3
         linarith)
  · rw [stripYZ_lo hs, stripYZ_other hs b u h1' h2'] at h
    rcases lvl_far hs h1' h2' with hh | hh <;>
      interval_cases b <;> simp only [if_true, one_ne_zero, if_false, Prod.mk.injEq] at h <;>
      obtain ⟨hy, hz⟩ := h <;> linarith
  · rw [stripYZ_hi hs, stripYZ_lo hs] at h
    interval_cases b <;> simp only [if_true, one_ne_zero, if_false, Prod.mk.injEq] at h <;>
      obtain ⟨hy, hz⟩ := h <;>
      first
      | nlinarith
      | (have h0 : (1 - u) * sgn hs = 0 := by linarith
         have h3 := congrArg (· * sgn hs) h0
         simp only [mul_assoc, hsq, zero_mul, mul_one] at h3
         linarith)
  · rw [stripYZ_hi hs, stripYZ_other hs b u h1' h2'] at h
    rcases lvl_far hs h1' h2' with hh | hh <;>
      interval_cases b <;> simp only [if_true, one_ne_zero, if_false, Prod.mk.injEq] at h <;>
      obtain ⟨hy, hz⟩ := h <;> linarith
  · rw [stripYZ_other hs b u h1 h2, stripYZ_lo hs] at h
    rcases lvl_far hs h1 h2 with hh | hh <;>
      interval_cases b <;> simp only [if_true, one_ne_zero, if_false, Prod.mk.injEq] at h <;>
      obtain ⟨hy, hz⟩ := h <;> linarith
  · rw [stripYZ_other hs b u h1 h2, stripYZ_hi hs] at h
    rcases lvl_far hs h1 h2 with hh | hh <;>
      interval_cases b <;> simp only [if_true, one_ne_zero, if_false, Prod.mk.injEq] at h <;>
      obtain ⟨hy, hz⟩ := h <;> linarith
  · rw [stripYZ_other hs b u h1 h2, stripYZ_other hs b u h1' h2'] at h
    exact hqq (lvl_injective (by simpa using h))

end strip

/-! ## 3. The pieces of a pass -/

lemma closureRect_not_strip {m a : ℝ} (hm : 0 ≤ m) (ha : 0 < a) {j : ℕ} (hj : j < 5) {u : ℝ}
    (hu : u ∈ Ico (0 : ℝ) 1) :
    ¬ (0 ≤ (closureRect m a j u).1 ∧ (closureRect m a j u).1 < m ∧
      (closureRect m a j u).2 < 0) := by
  obtain ⟨hu0, hu1⟩ := hu
  have h1 : 0 ≤ a * u := mul_nonneg ha.le hu0
  have h2 : a * u < a := by nlinarith
  have h3 : 0 ≤ (m + 2 * a) * u := mul_nonneg (by linarith) hu0
  have h4 : (m + 2 * a) * u < m + 2 * a := by nlinarith
  rintro ⟨hx0, hx1, hy⟩
  interval_cases j <;> simp only [closureRect] at hx0 hx1 hy <;> linarith

lemma nat_add_frac_inj {k k' : ℕ} {u u' : ℝ} (hu : u ∈ Ico (0 : ℝ) 1)
    (hu' : u' ∈ Ico (0 : ℝ) 1) (h : (k : ℝ) + u = k' + u') : k = k' ∧ u = u' := by
  obtain ⟨hu0, hu1⟩ := hu
  obtain ⟨hu0', hu1'⟩ := hu'
  have hk : k = k' := by
    have a1 : (k : ℝ) < k' + 1 := by linarith
    have a2 : (k' : ℝ) < k + 1 := by linarith
    have b1 : k < k' + 1 := by exact_mod_cast a1
    have b2 : k' < k + 1 := by exact_mod_cast a2
    omega
  subst hk
  exact ⟨rfl, by linarith⟩

/-- Number of pieces in one pass: `2m` in the strip and `5` on the closing arc. -/
def passLen : ℕ := 2 * w.length + 5

/-- **The point at parameter `u` on piece `k` of the pass of the strand starting at `p`.**
Pieces `k < 2m` are the two halves of each crossing slot; pieces `2m, …, 2m + 4` are the
closing arc at the level of the end position. -/
noncomputable def pt (p : Fin n) (k : ℕ) (u : ℝ) : Fin 3 → ℝ :=
  if k < 2 * w.length then
    ![((k : ℝ) + u) / 2, (stripYZ w (k / 2) (prefixPerm w (k / 2) p) (k % 2) u).1,
      (stripYZ w (k / 2) (prefixPerm w (k / 2) p) (k % 2) u).2]
  else
    ![(closureRect (w.length : ℝ) (lvl (endPerm w p)) (k - 2 * w.length) u).1,
      (closureRect (w.length : ℝ) (lvl (endPerm w p)) (k - 2 * w.length) u).2, 0]

/-- **The pieces of all passes are jointly injective.** -/
theorem pt_injective {p p' : Fin n} {k k' : ℕ} (hk : k < passLen w) (hk' : k' < passLen w)
    {u u' : ℝ} (hu : u ∈ Ico (0 : ℝ) 1) (hu' : u' ∈ Ico (0 : ℝ) 1)
    (h : pt w p k u = pt w p' k' u') : p = p' ∧ k = k' ∧ u = u' := by
  have h0 := congrFun h 0
  have h1 := congrFun h 1
  have h2 := congrFun h 2
  have hm : (0 : ℝ) ≤ w.length := Nat.cast_nonneg _
  unfold passLen at hk hk'
  unfold pt at h0 h1 h2
  split_ifs at h0 h1 h2 with hA hB hB
  · simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons] at h0 h1 h2
    obtain ⟨rfl, rfl⟩ := nat_add_frac_inj (k := k) (k' := k') hu hu' (by linarith)
    refine ⟨?_, rfl, rfl⟩
    have hs : k / 2 < w.length := by omega
    have := stripYZ_injective hs (Nat.mod_lt _ (by norm_num)) hu (Prod.ext h1 h2)
    exact (prefixPerm w (k / 2)).injective this
  · exfalso
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons] at h0 h1 h2
    refine closureRect_not_strip (m := (w.length : ℝ)) (a := lvl (endPerm w p'))
      (j := k' - 2 * w.length) hm (by linarith [one_le_lvl (endPerm w p')]) (by omega) hu'
      ⟨?_, ?_, ?_⟩
    · rw [← h0]; have := hu.1; positivity
    · rw [← h0]
      have : (k : ℝ) + 1 ≤ 2 * w.length := by exact_mod_cast (by omega : k + 1 ≤ 2 * w.length)
      linarith [hu.2]
    · rw [← h1]; linarith [stripYZ_fst_le w (k / 2) (prefixPerm w (k / 2) p) (k % 2) hu]
  · exfalso
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons] at h0 h1 h2
    refine closureRect_not_strip (m := (w.length : ℝ)) (a := lvl (endPerm w p))
      (j := k - 2 * w.length) hm (by linarith [one_le_lvl (endPerm w p)]) (by omega) hu
      ⟨?_, ?_, ?_⟩
    · rw [h0]; have := hu'.1; positivity
    · rw [h0]
      have : (k' : ℝ) + 1 ≤ 2 * w.length := by exact_mod_cast (by omega : k' + 1 ≤ 2 * w.length)
      linarith [hu'.2]
    · rw [h1]; linarith [stripYZ_fst_le w (k' / 2) (prefixPerm w (k' / 2) p') (k' % 2) hu']
  · simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons] at h0 h1
    obtain ⟨ha, hj, rfl⟩ := closureRect_injective hm
      (by linarith [one_le_lvl (endPerm w p)]) (by linarith [one_le_lvl (endPerm w p')])
      (by omega : k - 2 * w.length < 5) (by omega : k' - 2 * w.length < 5) hu hu'
      (Prod.ext h0 h1)
    exact ⟨(endPerm w).injective (lvl_injective ha), by omega, rfl⟩

/-! ## 4. Consecutive pieces join up -/

lemma pt_strip {p : Fin n} {k : ℕ} (hk : k < 2 * w.length) (u : ℝ) :
    pt w p k u = ![((k : ℝ) + u) / 2, (stripYZ w (k / 2) (prefixPerm w (k / 2) p) (k % 2) u).1,
      (stripYZ w (k / 2) (prefixPerm w (k / 2) p) (k % 2) u).2] := by
  simp [pt, hk]

lemma pt_arc {p : Fin n} {k : ℕ} (hk : ¬ k < 2 * w.length) (u : ℝ) :
    pt w p k u = ![(closureRect (w.length : ℝ) (lvl (endPerm w p)) (k - 2 * w.length) u).1,
      (closureRect (w.length : ℝ) (lvl (endPerm w p)) (k - 2 * w.length) u).2, 0] := by
  simp [pt, hk]

lemma closureRect_affine (m a : ℝ) (j : ℕ) (u : ℝ) :
    closureRect m a j u = (1 - u) • closureRect m a j 0 + u • closureRect m a j 1 := by
  rcases j with _ | _ | _ | _ | j <;> simp only [closureRect] <;> ext <;> simp <;> ring

lemma stripYZ_affine (s : ℕ) (q : Fin n) (b : ℕ) (u : ℝ) :
    stripYZ w s q b u = (1 - u) • stripYZ w s q b 0 + u • stripYZ w s q b 1 := by
  unfold stripYZ; split_ifs <;> ext <;> simp <;> ring

/-- Each piece is affine in its parameter. -/
lemma pt_affine (p : Fin n) (k : ℕ) (u : ℝ) :
    pt w p k u = (1 - u) • pt w p k 0 + u • pt w p k 1 := by
  by_cases hk : k < 2 * w.length
  · rw [pt_strip w hk, pt_strip w hk, pt_strip w hk, stripYZ_affine w _ _ _ u]
    ext i; fin_cases i <;> simp <;> ring
  · rw [pt_arc w hk, pt_arc w hk, pt_arc w hk, closureRect_affine _ _ _ u]
    ext i; fin_cases i <;> simp

lemma stripYZ_zero (s : ℕ) (q : Fin n) (b : ℕ) : stripYZ w s q 0 0 = (-lvl q, 0) := by
  simp [stripYZ]

lemma lvl_swap_eq {s : ℕ} (hs : s < w.length) (p : Fin n) :
    lvl (if h : s < w.length then crossingSwap (w.get ⟨s, h⟩) (prefixPerm w s p)
      else prefixPerm w s p) = lvl (prefixPerm w (s + 1) p) := by
  rw [dif_pos hs, prefixPerm_succ w hs]

lemma stripYZ_one_one {s : ℕ} (hs : s < w.length) (p : Fin n) :
    stripYZ w s (prefixPerm w s p) 1 1 = (-lvl (prefixPerm w (s + 1) p), 0) := by
  unfold stripYZ
  rw [dif_pos hs, ← prefixPerm_succ w hs]
  simp only [one_ne_zero, if_false, sub_self, zero_mul, Prod.mk.injEq, and_true]
  ring

lemma pt_one_succ (p : Fin n) {k : ℕ} (hk : k + 1 < passLen w) :
    pt w p k 1 = pt w p (k + 1) 0 := by
  unfold passLen at hk
  by_cases hA : k < 2 * w.length
  · have hs : k / 2 < w.length := by omega
    rcases Nat.even_or_odd k with ⟨t, ht⟩ | ⟨t, ht⟩
    · -- first half of slot `t`: end at the middle vertex
      have hk1 : k + 1 < 2 * w.length := by omega
      have e1 : k / 2 = t := by omega
      have e2 : (k + 1) / 2 = t := by omega
      have e3 : k % 2 = 0 := by omega
      have e4 : (k + 1) % 2 = 1 := by omega
      rw [pt_strip w hA, pt_strip w hk1, e1, e2, e3, e4]
      ext i; fin_cases i <;> simp [stripYZ] <;> push_cast <;> ring
    · -- second half of slot `t`: end at the next slot boundary
      have e1 : k / 2 = t := by omega
      have e3 : k % 2 = 1 := by omega
      have ht' : t < w.length := by omega
      have hkr : ((k : ℝ) + 1) / 2 = (t : ℝ) + 1 := by
        rw [ht]; push_cast; ring
      rw [pt_strip w hA, e1, e3, stripYZ_one_one w ht' p, hkr]
      by_cases hk1 : k + 1 < 2 * w.length
      · have e2 : (k + 1) / 2 = t + 1 := by omega
        have e4 : (k + 1) % 2 = 0 := by omega
        rw [pt_strip w hk1, e2, e4, stripYZ_zero w _ _ 0]
        have hkr' : ((k + 1 : ℕ) : ℝ) / 2 = (t : ℝ) + 1 := by
          rw [ht]; push_cast; ring
        ext i; fin_cases i <;> simp <;> linarith [hkr']
      · have e2 : k + 1 - 2 * w.length = 0 := by omega
        have e5 : t + 1 = w.length := by omega
        rw [pt_arc w hk1, e2]
        have e6 : (t : ℝ) + 1 = w.length := by exact_mod_cast e5
        have e7 : endPerm w = prefixPerm w (t + 1) := by rw [endPerm, e5]
        ext i; fin_cases i <;> simp [closureRect, e7, e6]
  · have hk1 : ¬ k + 1 < 2 * w.length := by omega
    rw [pt_arc w hA, pt_arc w hk1]
    have e : k + 1 - 2 * w.length = (k - 2 * w.length) + 1 := by omega
    rw [e]
    have hj : k - 2 * w.length < 4 := by omega
    generalize k - 2 * w.length = j at hj
    interval_cases j <;> ext i <;> fin_cases i <;> simp [closureRect] <;> ring

lemma pt_one_last (p : Fin n) : pt w p (passLen w - 1) 1 = pt w (endPerm w p) 0 0 := by
  have hA : ¬ passLen w - 1 < 2 * w.length := by unfold passLen; omega
  have e : passLen w - 1 - 2 * w.length = 4 := by unfold passLen; omega
  rw [pt_arc w hA, e]
  by_cases h0 : 0 < 2 * w.length
  · rw [pt_strip w h0]
    ext i; fin_cases i <;> simp [closureRect, stripYZ, prefixPerm]
  · have hm : w.length = 0 := by omega
    rw [pt_arc w h0]
    have : endPerm w = 1 := by simp [endPerm, hm, prefixPerm]
    ext i; fin_cases i <;> simp [closureRect, hm, this]

/-! ## 5. The components and the link -/

/-- The cycle length of the strand starting at `r`. -/
noncomputable def period (r : Fin n) : ℕ := Function.minimalPeriod (endPerm w) r

lemma period_pos (r : Fin n) : 0 < period w r := by
  unfold period
  apply Function.IsPeriodicPt.minimalPeriod_pos (orderOf_pos (endPerm w))
  show ((endPerm w)^[orderOf (endPerm w)]) r = r
  rw [Equiv.Perm.iterate_eq_pow, pow_orderOf_eq_one]; rfl

/-- The vertices of the component through `r`: the passes of `r, π r, π² r, …`. -/
noncomputable def compVerts (r : Fin n) (i : ℕ) : Fin 3 → ℝ :=
  pt w ((endPerm w ^ (i / passLen w)) r) (i % passLen w) 0

lemma five_le_passLen : 5 ≤ passLen w := by unfold passLen; omega

/-- **The component through `r`**, as a polygon. -/
noncomputable def closureComp (r : Fin n) : Polygon ℝ (Fin 3 → ℝ) where
  n := period w r * passLen w - 1
  two_le := by
    have := period_pos w r; have := five_le_passLen w
    have : 5 ≤ period w r * passLen w := by nlinarith
    omega
  v i := compVerts w r i

lemma closureComp_N (r : Fin n) :
    (closureComp w r).n + 1 = period w r * passLen w := by
  have := period_pos w r; have := five_le_passLen w
  have : 5 ≤ period w r * passLen w := by nlinarith
  show period w r * passLen w - 1 + 1 = _
  omega

lemma divmod_last {d K i : ℕ} (hK : 0 < K) (hd : 0 < d) (h : i + 1 = d * K) :
    i / K = d - 1 ∧ i % K = K - 1 := by
  rw [Nat.div_mod_unique hK]
  have : K * (d - 1) = d * K - K := by rw [Nat.mul_sub_one, Nat.mul_comm]
  have : K ≤ d * K := Nat.le_mul_of_pos_left K hd
  omega

lemma divmod_succ {K i : ℕ} (hK : 0 < K) (hk : i % K + 1 < K) :
    (i + 1) / K = i / K ∧ (i + 1) % K = i % K + 1 := by
  rw [Nat.div_mod_unique hK]
  have := Nat.mod_add_div i K
  omega

lemma divmod_wrap {K i : ℕ} (hK : 0 < K) (hk : i % K + 1 = K) :
    (i + 1) / K = i / K + 1 ∧ (i + 1) % K = 0 := by
  rw [Nat.div_mod_unique hK]
  have := Nat.mod_add_div i K
  rw [Nat.mul_add, Nat.mul_one]
  omega

/-- **The pieces of a component are pieces of passes.** -/
theorem closureComp_seg (r : Fin n) (i : Fin ((closureComp w r).n + 1)) (u : ℝ) :
    (closureComp w r).seg i u =
      pt w ((endPerm w ^ (i.val / passLen w)) r) (i.val % passLen w) u := by
  have hN := closureComp_N w r
  have hK : 0 < passLen w := by have := five_le_passLen w; omega
  have hi := i.isLt
  have hd := period_pos w r
  rw [pt_affine w _ _ u, Polygon.seg]
  congr 2
  rw [show (closureComp w r).v ((closureComp w r).next i) =
    compVerts w r ((closureComp w r).next i).val from rfl, Polygon.next_val]
  have hmod := Nat.mod_lt i.val hK
  split_ifs with hlast
  · -- the last vertex closes up to the first
    obtain ⟨hdv, hm⟩ := divmod_last hK hd (show i.val + 1 = period w r * passLen w by omega)
    rw [hdv, hm, pt_one_last]
    simp only [compVerts, Nat.zero_div, pow_zero, Nat.zero_mod]
    congr 1
    rw [← Equiv.Perm.mul_apply, ← pow_succ', Nat.sub_add_cancel hd]
    have := Function.iterate_minimalPeriod (f := endPerm w) (x := r)
    rw [Equiv.Perm.iterate_eq_pow] at this
    exact this.symm
  · by_cases hk : i.val % passLen w + 1 < passLen w
    · obtain ⟨e1, e2⟩ := divmod_succ hK hk
      simp only [compVerts, e1, e2]
      exact (pt_one_succ w _ hk).symm
    · obtain ⟨e1, e2⟩ := divmod_wrap hK (by omega : i.val % passLen w + 1 = passLen w)
      have hm : i.val % passLen w = passLen w - 1 := by omega
      simp only [compVerts, e1, e2, hm]
      rw [pt_one_last, pow_succ', Equiv.Perm.mul_apply]

lemma pow_eq_of_period {r : Fin n} {a b : ℕ} (ha : a < period w r) (hb : b < period w r)
    (h : (endPerm w ^ a) r = (endPerm w ^ b) r) : a = b := by
  have := Function.iterate_injOn_Iio_minimalPeriod (f := endPerm w) (x := r) ha hb
  simp only [Equiv.Perm.iterate_eq_pow] at this
  exact this h

lemma div_lt_period (r : Fin n) (i : Fin ((closureComp w r).n + 1)) :
    i.val / passLen w < period w r := by
  have hN := closureComp_N w r
  have := i.isLt
  rw [Nat.div_lt_iff_lt_mul (by have := five_le_passLen w; omega)]; omega

/-- **Each component is simple.** -/
theorem closureComp_pieceInjective (r : Fin n) : (closureComp w r).PieceInjective := by
  intro i j u u' hu hu' h
  rw [closureComp_seg, closureComp_seg] at h
  obtain ⟨hp, hk, rfl⟩ := pt_injective w (Nat.mod_lt _ (by have := five_le_passLen w; omega))
    (Nat.mod_lt _ (by have := five_le_passLen w; omega)) hu hu' h
  have hd := pow_eq_of_period w (div_lt_period w r i) (div_lt_period w r j) hp
  refine ⟨Fin.ext ?_, rfl⟩
  rw [← Nat.div_add_mod i.val (passLen w), ← Nat.div_add_mod j.val (passLen w), hd, hk]

open Classical in
/-- Orbit representatives: the least position of each cycle of the strand permutation. -/
noncomputable def reps : Finset (Fin n) :=
  Finset.univ.filter fun r => ∀ s, (endPerm w).SameCycle r s → r ≤ s

/-- The representative of component `a`. -/
noncomputable def repOf (a : Fin (reps w).card) : Fin n := (reps w).orderEmbOfFin rfl a

lemma repOf_mem (a : Fin (reps w).card) : repOf w a ∈ reps w :=
  Finset.orderEmbOfFin_mem _ _ _

/-- **The geometric closure of a braid word**, a polygonal link in `ℝ³`. Its components are
the cycles of the strand permutation `endPerm w`, one for each representative in `reps w`. -/
noncomputable def closureLink : PolygonalLink ℝ (Fin 3 → ℝ) :=
  PolygonalLink.ofPieceInjective (reps w).card (fun a => closureComp w (repOf w a))
    (by
      intro a b i j u u' hu hu' h
      rw [closureComp_seg, closureComp_seg] at h
      obtain ⟨hp, -, -⟩ := pt_injective w
        (Nat.mod_lt _ (by have := five_le_passLen w; omega))
        (Nat.mod_lt _ (by have := five_le_passLen w; omega)) hu hu' h
      have hsc : (endPerm w).SameCycle (repOf w a) (repOf w b) := by
        have h0 : (endPerm w).SameCycle ((endPerm w ^ (i.val / passLen w)) (repOf w a))
            ((endPerm w ^ (j.val / passLen w)) (repOf w b)) := by rw [hp]
        rwa [Equiv.Perm.sameCycle_pow_left, Equiv.Perm.sameCycle_pow_right] at h0
      have ha := repOf_mem w a
      have hb := repOf_mem w b
      simp only [reps, Finset.mem_filter, Finset.mem_univ, true_and] at ha hb
      have : repOf w a = repOf w b := le_antisymm (ha _ hsc) (hb _ hsc.symm)
      exact ((reps w).orderEmbOfFin rfl).injective this)
    (fun a => closureComp_pieceInjective w _)

@[simp] lemma closureLink_k : (closureLink w).k = (reps w).card := rfl

@[simp] lemma closureLink_comp (a : Fin (reps w).card) :
    (closureLink w).comp a = closureComp w (repOf w a) := rfl

end GeomBraid

end QOU.MathlibExt.PL
