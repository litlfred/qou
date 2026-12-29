import Mathlib.Algebra.Module.Pi
import Mathlib.Analysis.Convex.Hull
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import QOU.Core.PolygonMoves.Check

/-!
# The checks on integers and the triangles in space

The checks of `QOU.Core.PolygonMoves.Check` say what they should about the triangles and the edges in the space `Fin 3 → R`, for every ordered
commutative ring `R`: an edge that is separated from a triangle is disjoint from it (`disjoint_of_separates`), and an edge that leaves the
triangle at `a` meets it only in `a` (`not_mem_of_leaves`).
-/

set_option autoImplicit false

namespace QOU.Core.PolygonMoves

variable {R : Type*} [CommRing R]

/-- The point in space. -/
def pt (R : Type*) [CommRing R] (a : Pt) : Fin 3 → R := ![(a.1 : R), (a.2.1 : R), (a.2.2 : R)]

/-- The linear function with the coefficients `n`. -/
def form (R : Type*) [CommRing R] (n : Pt) (x : Fin 3 → R) : R := (n.1 : R) * x 0 + (n.2.1 : R) * x 1 + (n.2.2 : R) * x 2

theorem form_add (n : Pt) (x y : Fin 3 → R) : form R n (x + y) = form R n x + form R n y := by
  simp only [form, Pi.add_apply]; ring

theorem form_smul (n : Pt) (r : R) (x : Fin 3 → R) : form R n (r • x) = r * form R n x := by
  simp only [form, Pi.smul_apply, smul_eq_mul]; ring

theorem form_pt (n a : Pt) : form R n (pt R a) = (dot n a : ℤ) := by
  show (n.1 : R) * (a.1 : R) + (n.2.1 : R) * (a.2.1 : R) + (n.2.2 : R) * (a.2.2 : R) = _
  rw [dot]; push_cast; ring

/-- The union of the edges in a list. -/
def carrier (R : Type*) [CommRing R] [PartialOrder R] (S : List Edge) : Set (Fin 3 → R) :=
  {x | ∃ s ∈ S, x ∈ segment R (pt R s.1) (pt R s.2)}

variable [LinearOrder R] [IsStrictOrderedRing R]

theorem mem_segment_iff {x a b : Fin 3 → R} : x ∈ segment R a b ↔ ∃ t : R, 0 ≤ t ∧ t ≤ 1 ∧ a + t • (b - a) = x := by
  constructor
  · rintro ⟨s, t, hs, ht, h, rfl⟩
    refine ⟨t, ht, by linarith, ?_⟩
    ext i; simp only [Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]
    linear_combination -(a i) * h
  · rintro ⟨t, h0, h1, rfl⟩
    refine ⟨1 - t, t, by linarith, h0, by ring, ?_⟩
    ext i; simp only [Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]; ring

theorem form_le_of_mem_hull {n a b c : Pt} {m : R} (ha : form R n (pt R a) ≤ m) (hb : form R n (pt R b) ≤ m)
    (hc : form R n (pt R c) ≤ m) {x : Fin 3 → R} (hx : x ∈ convexHull R {pt R a, pt R b, pt R c}) : form R n x ≤ m := by
  have hs : convexHull R {pt R a, pt R b, pt R c} ⊆ {x | form R n x ≤ m} := by
    refine convexHull_min ?_ (convex_halfSpace_le ⟨form_add n, form_smul n⟩ m)
    rintro y (rfl | rfl | rfl)
    exacts [ha, hb, hc]
  exact hs hx

/-- **A separated edge is disjoint from the triangle.** -/
theorem disjoint_of_separates {n a b c p q : Pt} (h : Separates n a b c p q) :
    Disjoint (segment R (pt R p) (pt R q)) (convexHull R {pt R a, pt R b, pt R c}) := by
  obtain ⟨⟨h1, h2, h3⟩, h4, h5, h6⟩ := h
  rw [Set.disjoint_left]
  rintro x hx hT
  -- the larger of the values at the vertices
  let m : ℤ := max (dot n a) (max (dot n b) (dot n c))
  have hm : form R n x ≤ (m : ℤ) := form_le_of_mem_hull (by rw [form_pt]; exact Int.cast_le.2 (le_max_left _ _))
    (by rw [form_pt]; exact Int.cast_le.2 ((le_max_left _ _).trans (le_max_right _ _)))
    (by rw [form_pt]; exact Int.cast_le.2 ((le_max_right _ _).trans (le_max_right _ _))) hT
  have hp : (m : R) < (dot n p : ℤ) := Int.cast_lt.2 (max_lt h1 (max_lt h2 h3))
  have hq : (m : R) < (dot n q : ℤ) := Int.cast_lt.2 (max_lt h4 (max_lt h5 h6))
  obtain ⟨s, t, hs, ht, hst, rfl⟩ := hx
  rw [form_add, form_smul, form_smul, form_pt, form_pt] at hm
  have e : s * ((dot n p : ℤ) - (m : R)) + t * ((dot n q : ℤ) - (m : R)) ≤ 0 := by
    linear_combination hm - (m : R) * hst
  have h7 := mul_nonneg hs (sub_pos.2 hp).le
  have h8 := mul_nonneg ht (sub_pos.2 hq).le
  have h9 : s = 0 := by
    by_contra h0
    exact absurd (mul_pos (lt_of_le_of_ne hs (Ne.symm h0)) (sub_pos.2 hp)) (not_lt.2 (by linarith))
  have h10 : t = 0 := by
    by_contra h0
    exact absurd (mul_pos (lt_of_le_of_ne ht (Ne.symm h0)) (sub_pos.2 hq)) (not_lt.2 (by linarith))
  rw [h9, h10, add_zero] at hst
  exact zero_ne_one hst

/-- **An edge that leaves the triangle at `a`** meets it only in `a`. -/
theorem not_mem_of_leaves {n a b c p : Pt} (h : Leaves n a b c p) {t : R} (ht : 0 < t) :
    pt R a + t • (pt R p - pt R a) ∉ convexHull R {pt R a, pt R b, pt R c} := by
  intro hT
  obtain ⟨h1, h2, h3⟩ := h
  have hm : form R n (pt R a + t • (pt R p - pt R a)) ≤ (dot n a : ℤ) := form_le_of_mem_hull (form_pt n a).le
    (by rw [form_pt]; exact Int.cast_le.2 h2) (by rw [form_pt]; exact Int.cast_le.2 h3) hT
  rw [form_add, form_smul, sub_eq_add_neg, ← neg_one_smul R (pt R a), form_add, form_smul, form_pt, form_pt] at hm
  have h4 : (0 : R) < (dot n p : ℤ) - (dot n a : ℤ) := sub_pos.2 (Int.cast_lt.2 h1)
  have := mul_pos ht h4
  linarith

/-- Two sides of a triangle with a normal vector `≠ 0` have only the trivial relation. -/
theorem eq_zero_of_normal {a b c : Pt} (h : normal a b c ≠ (0, 0, 0)) {s t : R}
    (hst : s • (pt R b - pt R a) + t • (pt R c - pt R a) = 0) : s = 0 ∧ t = 0 := by
  have h0 := congrFun hst 0
  have h1 := congrFun hst 1
  have h2 := congrFun hst 2
  replace h0 : s * ((b.1 : R) - a.1) + t * ((c.1 : R) - a.1) = 0 := h0
  replace h1 : s * ((b.2.1 : R) - a.2.1) + t * ((c.2.1 : R) - a.2.1) = 0 := h1
  replace h2 : s * ((b.2.2 : R) - a.2.2) + t * ((c.2.2 : R) - a.2.2) = 0 := h2
  have key : ∀ z : ℤ, z ≠ 0 → s * (z : R) = 0 → t * (z : R) = 0 → s = 0 ∧ t = 0 := fun z hz h h' =>
    ⟨(mul_eq_zero.1 h).resolve_right (Int.cast_ne_zero.2 hz), (mul_eq_zero.1 h').resolve_right (Int.cast_ne_zero.2 hz)⟩
  by_cases e0 : (normal a b c).1 = 0
  · by_cases e1 : (normal a b c).2.1 = 0
    · refine key (normal a b c).2.2 (fun e2 => h (Prod.ext e0 (Prod.ext e1 e2))) ?_ ?_ <;>
        simp only [normal, cross, diff] <;> push_cast
      · linear_combination ((c.2.1 : R) - a.2.1) * h0 - ((c.1 : R) - a.1) * h1
      · linear_combination ((b.1 : R) - a.1) * h1 - ((b.2.1 : R) - a.2.1) * h0
    · refine key _ e1 ?_ ?_ <;> simp only [normal, cross, diff] <;> push_cast
      · linear_combination ((c.1 : R) - a.1) * h2 - ((c.2.2 : R) - a.2.2) * h0
      · linear_combination ((b.2.2 : R) - a.2.2) * h0 - ((b.1 : R) - a.1) * h2
  · refine key _ e0 ?_ ?_ <;> simp only [normal, cross, diff] <;> push_cast
    · linear_combination ((c.2.2 : R) - a.2.2) * h1 - ((c.2.1 : R) - a.2.1) * h2
    · linear_combination ((b.2.1 : R) - a.2.1) * h2 - ((b.2.2 : R) - a.2.2) * h1

end QOU.Core.PolygonMoves
