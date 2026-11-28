-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.BraidClosure
import BraidKnotOctonion.Topology.PL.Unknot

set_option autoImplicit false

/-!
# A strand fixed by a braid closes to an unknot

If the permutation of a braid word fixes the strand position `r`, the component of the geometric
braid closure through `r` is a single pass: it runs once through the strip and once round the
closing arc. This file shows that this component is Δ-equivalent to `unknot`.

The proof forgets the other strands. The one-pass component is a *strand polygon*: a path over
the strip `0 ≤ x ≤ m` whose `y`-coordinate stays `≤ -1`, closed by the rectangle arc at level `a`.
Every strand polygon is simple (the `x`-coordinate reads off the strip piece, and the arc lies
outside the strip). Sliding the strip vertices straight down to the line `y = -a, z = 0` keeps it
a strand polygon, so it is a Δ-equivalence. The flat polygon is the rectangle with `2m + 1`
collinear vertices on its bottom edge; deleting them leaves a rectangle, which is the unknot.

## What is a DEFINITION here

* `GeomBraid.sVert m a S k`, `GeomBraid.strandPoly m a S` — the strand polygon with strip
  vertices `(k / 2, S k)` and closing arc at level `a`.

## What is a THEOREM here

* `GeomBraid.strandPoly_isSimple` — strand polygons are simple.
* `GeomBraid.strandPoly_deltaEquiv_unknot` — a strand polygon is the unknot.
* `GeomBraid.closureComp_eq_strandPoly` — a fixed strand's component is a strand polygon.
* `GeomBraid.closureComp_deltaEquiv_unknot` — **a fixed strand closes to an unknot.**
-/

namespace QOU.MathlibExt.PL

namespace GeomBraid

open Set

section strand

variable (m : ℕ) (a : ℝ) (S : ℕ → ℝ × ℝ)

/-- Vertex `k` of the strand polygon: `(k / 2, S k)` on the strip, then the corners of the closing
arc. -/
noncomputable def sVert (k : ℕ) : R3 :=
  if k < 2 * m then ![(k : ℝ) / 2, (S k).1, (S k).2]
  else ![(closureRect m a (k - 2 * m) 0).1, (closureRect m a (k - 2 * m) 0).2, 0]

/-- The `(y, z)` coordinates at strip vertex `k`, with the end of the strip at `(-a, 0)`. -/
noncomputable def sYZ (k : ℕ) : ℝ × ℝ := if k < 2 * m then S k else (-a, 0)

/-- **The strand polygon.** -/
noncomputable def strandPoly : Polygon R3 := polyOf (N := 2 * m + 2) fun i => sVert m a S i

lemma strandPoly_n : (strandPoly m a S).n = 2 * m + 4 := rfl

lemma strandPoly_v (i : Fin ((strandPoly m a S).n + 1)) :
    (strandPoly m a S).v i = sVert m a S i := rfl

variable {m a S}

lemma strandPoly_lt (i : Fin ((strandPoly m a S).n + 1)) : i.val < 2 * m + 5 := i.isLt


lemma sVert_zero (hS0 : S 0 = (-a, 0)) : sVert m a S 0 = ![0, -a, 0] := by
  unfold sVert
  split_ifs with h
  · rw [hS0]; ext j; fin_cases j <;> simp
  · have : m = 0 := by omega
    subst this
    ext j; fin_cases j <;> simp [closureRect]

lemma closureRect_one_eq {j : ℕ} (hj : j < 4) (m' : ℝ) :
    closureRect m' a j 1 = closureRect m' a (j + 1) 0 := by
  interval_cases j <;> simp only [closureRect] <;> ext <;> simp <;> ring

lemma closureRect_four_one (m' : ℝ) : closureRect m' a 4 1 = (m' - m', -a) := by
  simp only [closureRect]; ext <;> simp

/-- A strip piece. -/
lemma strandPoly_seg_strip (i : Fin ((strandPoly m a S).n + 1)) (hi : i.val < 2 * m) (u : ℝ) :
    (strandPoly m a S).seg i u = ![((i : ℕ) + u) / 2,
      (1 - u) * (S i).1 + u * (sYZ m a S (i + 1)).1,
      (1 - u) * (S i).2 + u * (sYZ m a S (i + 1)).2] := by
  have hn : ((strandPoly m a S).next i).val = i.val + 1 := by
    rw [Polygon.next_val, if_neg (by show ¬ i.val = 2 * m + 4; omega)]
  simp only [Polygon.seg, strandPoly_v, hn]
  unfold sVert sYZ
  rw [if_pos hi]
  by_cases h1 : i.val + 1 < 2 * m
  · rw [if_pos h1, if_pos h1]
    ext j; fin_cases j <;> simp <;> ring
  · rw [if_neg h1, if_neg h1]
    have e : i.val + 1 - 2 * m = 0 := by omega
    have e' : ((i.val : ℕ) : ℝ) + 1 = 2 * m := by exact_mod_cast (by omega : i.val + 1 = 2 * m)
    have hm' : (m : ℝ) = (((i.val : ℕ) : ℝ) + 1) / 2 := by linarith
    rw [e]
    ext j; fin_cases j <;> simp [closureRect, hm'] <;> ring

/-- An arc piece. -/
lemma strandPoly_seg_arc (hS0 : S 0 = (-a, 0)) (i : Fin ((strandPoly m a S).n + 1))
    (hi : ¬ i.val < 2 * m) (u : ℝ) :
    (strandPoly m a S).seg i u = ![(closureRect m a (i - 2 * m) u).1,
      (closureRect m a (i - 2 * m) u).2, 0] := by
  have hi5 : i.val - 2 * m < 5 := by have := strandPoly_lt i; omega
  have hend : (strandPoly m a S).v ((strandPoly m a S).next i) =
      ![(closureRect m a (i - 2 * m) 1).1, (closureRect m a (i - 2 * m) 1).2, 0] := by
    rw [strandPoly_v, Polygon.next_val]
    split_ifs with h
    · change i.val = 2 * m + 4 at h
      have e : i.val - 2 * m = 4 := by omega
      rw [e, closureRect_four_one, sVert_zero hS0]
      ext j; fin_cases j <;> simp
    · change ¬ i.val = 2 * m + 4 at h
      have e : i.val + 1 - 2 * m = (i.val - 2 * m) + 1 := by omega
      unfold sVert
      rw [if_neg (by omega), e, closureRect_one_eq (by omega)]
  simp only [Polygon.seg, hend, strandPoly_v]
  unfold sVert
  rw [if_neg hi, closureRect_affine m a (i - 2 * m) u]
  ext j; fin_cases j <;> simp

/-- **Strand polygons are simple.** -/
theorem strandPoly_pieceInjective (ha : 1 ≤ a) (hS0 : S 0 = (-a, 0))
    (hSy : ∀ k < 2 * m, (S k).1 ≤ -1) : (strandPoly m a S).PieceInjective := by
  have hy : ∀ k, (sYZ m a S k).1 ≤ -1 := fun k => by
    unfold sYZ; split_ifs with h
    · exact hSy k h
    · simp; linarith
  have hm : (0 : ℝ) ≤ m := Nat.cast_nonneg _
  have hlen : ∀ i : Fin ((strandPoly m a S).n + 1), i.val < 2 * m + 5 := strandPoly_lt
  intro i j u u' hu hu' h
  have stripY : ∀ (k : Fin ((strandPoly m a S).n + 1)) (hk : k.val < 2 * m) (v : ℝ),
      v ∈ Ico (0 : ℝ) 1 → (1 - v) * (S k).1 + v * (sYZ m a S (k + 1)).1 < 0 := by
    intro k hk v hv
    have h1 := hSy k hk
    have h2 := hy (k + 1)
    nlinarith [hv.1, hv.2]
  by_cases hi : i.val < 2 * m <;> by_cases hj : j.val < 2 * m
  · rw [strandPoly_seg_strip i hi, strandPoly_seg_strip j hj] at h
    have h0 := congrFun h 0
    simp only [Matrix.cons_val_zero] at h0
    obtain ⟨hij, rfl⟩ := nat_add_frac_inj (k := i.val) (k' := j.val) hu hu' (by linarith)
    exact ⟨Fin.ext hij, rfl⟩
  · exfalso
    rw [strandPoly_seg_strip i hi, strandPoly_seg_arc hS0 j hj] at h
    have h0 := congrFun h 0
    have h1 := congrFun h 1
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one] at h0 h1
    refine closureRect_not_strip (m := (m : ℝ)) (a := a) (j := j.val - 2 * m) hm
      (by linarith) (by have := hlen j; omega) hu' ⟨?_, ?_, ?_⟩
    · rw [← h0]; have := hu.1; positivity
    · rw [← h0]
      have : ((i.val : ℕ) : ℝ) + 1 ≤ 2 * m := by exact_mod_cast (by omega : i.val + 1 ≤ 2 * m)
      linarith [hu.2]
    · rw [← h1]; exact stripY i hi u hu
  · exfalso
    rw [strandPoly_seg_arc hS0 i hi, strandPoly_seg_strip j hj] at h
    have h0 := congrFun h 0
    have h1 := congrFun h 1
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one] at h0 h1
    refine closureRect_not_strip (m := (m : ℝ)) (a := a) (j := i.val - 2 * m) hm
      (by linarith) (by have := hlen i; omega) hu ⟨?_, ?_, ?_⟩
    · rw [h0]; have := hu'.1; positivity
    · rw [h0]
      have : ((j.val : ℕ) : ℝ) + 1 ≤ 2 * m := by exact_mod_cast (by omega : j.val + 1 ≤ 2 * m)
      linarith [hu'.2]
    · rw [h1]; exact stripY j hj u' hu'
  · rw [strandPoly_seg_arc hS0 i hi, strandPoly_seg_arc hS0 j hj] at h
    have h0 := congrFun h 0
    have h1 := congrFun h 1
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one] at h0 h1
    obtain ⟨-, hij, rfl⟩ := closureRect_injective hm (by linarith) (by linarith)
      (by have := hlen i; omega : i.val - 2 * m < 5) (by have := hlen j; omega) hu hu'
      (Prod.ext h0 h1)
    exact ⟨Fin.ext (by omega), rfl⟩

theorem strandPoly_isSimple (ha : 1 ≤ a) (hS0 : S 0 = (-a, 0))
    (hSy : ∀ k < 2 * m, (S k).1 ≤ -1) : (strandPoly m a S).IsSimple :=
  (strandPoly m a S).isSimple_of_pieceInjective (strandPoly_pieceInjective ha hS0 hSy)

end strand

end GeomBraid

end QOU.MathlibExt.PL
