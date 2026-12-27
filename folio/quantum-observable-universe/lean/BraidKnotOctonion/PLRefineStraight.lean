/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.PLRefine
import BraidKnotOctonion.PLImageStraight

/-!
# A refinement along which a map keeps every edge straight (issue #8902, step 3d)

Step 3d of `docs/audits/2026-12-27-pl-isotopy-to-delta-plan.md`. Walk round a polygon with a
refinement word: cut the closing edge at its bend points, re-index so the next edge closes, cut it,
and so on. If each piece cut off, and the piece left at the end, is mapped straight by `g`, then **every
edge of the refined polygon is mapped straight**, which is the edge condition of
`PolygonalLink.imageStraight`.

The bookkeeping: the edges already processed form a final block of the non-closing indices, which a
re-indexing shifts down by one and an insertion extends by one.

## What is a THEOREM here

* `Polygon.segStraight_refine` — under `StraightValid` and enough re-indexings, every edge of
  `refine w P` is mapped straight;
* `Polygon.image_refine_edge` — the same, in the form `((refine w P).image g).edge i = g '' _`.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open Set

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- `g` maps the segment `[a, b]` onto the segment between the images of its ends. -/
def SegStraight (g : E → F) (a b : E) : Prop := g '' segment ℝ a b = segment ℝ (g a) (g b)

namespace Polygon

variable (g : E → F)

/-- **A word that keeps the map straight**: before each re-indexing and at the end the closing edge
is mapped straight, and each inserted point cuts off a piece that is mapped straight. -/
def StraightValid : List (Option E) → Polygon ℝ E → Prop
  | [], P => SegStraight g (P.v (Fin.last P.n)) (P.v 0)
  | none :: w, P => SegStraight g (P.v (Fin.last P.n)) (P.v 0) ∧ StraightValid w P.rotate
  | some c :: w, P => SegStraight g (P.v (Fin.last P.n)) c ∧ StraightValid w (P.subdivideLast c)

/-- The number of re-indexings in a word. -/
def rotCount : List (Option E) → ℕ
  | [] => 0
  | none :: w => rotCount w + 1
  | some _ :: w => rotCount w

/-- The processed block: every non-closing edge of index at least `p` is mapped straight. -/
def StraightFrom (P : Polygon ℝ E) (p : ℕ) : Prop :=
  ∀ i : Fin (P.n + 1), p ≤ i.val → i ≠ Fin.last P.n → SegStraight g (P.v i) (P.v (P.next i))

theorem straightFrom_rotate {P : Polygon ℝ E} {p : ℕ} (h : StraightFrom g P p)
    (hc : SegStraight g (P.v (Fin.last P.n)) (P.v 0)) : StraightFrom g P.rotate (p - 1) := by
  intro i hi hil
  have hn := P.two_le
  have hil' : i.val < P.n := by
    have : i.val ≠ P.n := fun he => hil (Fin.ext he)
    have := i.isLt; simp only [rotate_n] at this; omega
  -- `rotate.v i = P.v (i + 1)` and `rotate.v (next i) = P.v (i + 2)`
  have hnext : P.next i = ⟨i.val + 1, by omega⟩ := by
    have := P.next_castSucc_lt ⟨i.val, hil'⟩
    simpa [Fin.ext_iff] using this
  show SegStraight g (P.v (P.next i)) (P.v (P.next (P.next i)))
  by_cases hl : P.next i = Fin.last P.n
  · rw [hl, P.next_last]; exact hc
  · exact h _ (by rw [hnext]; simp only; omega) hl

theorem straightFrom_subdivideLast {P : Polygon ℝ E} {p : ℕ} (h : StraightFrom g P p) {c : E}
    (hc : SegStraight g (P.v (Fin.last P.n)) c) : StraightFrom g (P.subdivideLast c) p := by
  intro j hj hjl
  have hn : (P.subdivideLast c).n = P.n + 1 := rfl
  obtain ⟨i, rfl⟩ : ∃ i : Fin (P.n + 1), i.castSucc = j := by
    refine Fin.exists_castSucc_eq.mpr ?_
    intro he; exact hjl (by rw [he]; rfl)
  by_cases hi : i = Fin.last P.n
  · subst hi
    rw [subdivideLast_next_castSucc_last, subdivideLast_v_castSucc, subdivideLast_v_last]
    exact hc
  · rw [subdivideLast_next_castSucc P c hi, subdivideLast_v_castSucc, subdivideLast_v_castSucc]
    exact h i (by simpa using hj) hi

theorem straightFrom_refine : ∀ (w : List (Option E)) (P : Polygon ℝ E) (p : ℕ),
    StraightFrom g P p → StraightValid g w P →
      StraightFrom g (refine w P) (p - rotCount w) ∧
        SegStraight g ((refine w P).v (Fin.last _)) ((refine w P).v 0)
  | [], _, p, h, hv => ⟨by simpa [rotCount] using h, hv⟩
  | none :: w, P, p, h, hv => by
    have := straightFrom_refine w P.rotate (p - 1) (straightFrom_rotate g h hv.1) hv.2
    simp only [refine, rotCount]
    rw [show p - (rotCount w + 1) = p - 1 - rotCount w by omega]
    exact this
  | some _ :: w, _, p, h, hv => by
    simpa [refine, rotCount] using
      straightFrom_refine w _ p (straightFrom_subdivideLast g h hv.1) hv.2

/-- **Every edge of the refined polygon is mapped straight**, given a straight-valid word with at
least `P.n` re-indexings. -/
theorem segStraight_refine (w : List (Option E)) (P : Polygon ℝ E) (hv : StraightValid g w P)
    (hrot : P.n ≤ rotCount w) (i : Fin ((refine w P).n + 1)) :
    SegStraight g ((refine w P).v i) ((refine w P).v ((refine w P).next i)) := by
  have h0 : StraightFrom g P P.n := fun i hi hil => by
    exfalso; have := i.isLt; exact hil (Fin.ext (by simp; omega))
  obtain ⟨hall, hcl⟩ := straightFrom_refine g w P P.n h0 hv
  by_cases hl : i = Fin.last _
  · subst hl; rw [next_last]; exact hcl
  · exact hall i (by omega) hl

/-- The edge condition of `PolygonalLink.imageStraight` for a refined polygon. -/
theorem image_refine_edge (w : List (Option E)) (P : Polygon ℝ E) (hv : StraightValid g w P)
    (hrot : P.n ≤ rotCount w) (i : Fin ((refine w P).n + 1)) :
    ((refine w P).image g).edge i = g '' (refine w P).edge i :=
  (segStraight_refine g w P hv hrot i).symm

end Polygon

end QOU.MathlibExt.PL
