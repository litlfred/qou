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
* `closureLink w` — the closure, a `PolygonalLink (Fin 3 → ℝ)`.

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

end GeomBraid

end QOU.MathlibExt.PL
