/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.LinkingNumber
import BraidKnotOctonion.Topology.PL.GeneralPosition

set_option autoImplicit false

/-!
# Moving one vertex does not change the cone count

Replacing the vertex `y = P.v i` of a polygon by a point `z` replaces the two edges `[u, y]`,
`[y, w]` by `[u, z]`, `[z, w]`. This is the composite of two Δ-moves, over the triangles
`y z w` and `u y z`, so the cone count is unchanged when both triangles miss the other polygon
(`lkCone_setV_left`, `lkCone_setV_right`). The proof does not go through rotations: it uses
the per-triangle zero sums `triSum_left` and `triSum_right` directly at the two edges at `i`.

`genPos6_of_generalPosition` turns general position of a configuration (`GeneralPosition`) into
the six-point hypothesis `GenPos6` for any six distinct indices.
-/

namespace QOU.MathlibExt.PL

open Finset Polygon

local notation "E3" => Fin 3 → ℝ

namespace Polygon

variable (P : Polygon ℝ E3)

/-- The polygon with vertex `i` replaced by `z`. -/
def setV (i : Fin (P.n + 1)) (z : E3) : Polygon ℝ E3 where
  n := P.n
  two_le := P.two_le
  v := Function.update P.v i z

/-- The cyclic predecessor of a vertex index. -/
def prev (i : Fin (P.n + 1)) : Fin (P.n + 1) := (finRotate (P.n + 1)).symm i

lemma next_prev (i : Fin (P.n + 1)) : P.next (P.prev i) = i :=
  (finRotate (P.n + 1)).apply_symm_apply i

lemma next_eq_iff {k i : Fin (P.n + 1)} : P.next k = i ↔ k = P.prev i := by
  constructor
  · rintro rfl; exact ((finRotate (P.n + 1)).symm_apply_apply k).symm
  · rintro rfl; exact P.next_prev i

lemma prev_ne (i : Fin (P.n + 1)) : P.prev i ≠ i := fun h =>
  P.next_ne (P.prev i) (by rw [P.next_prev, h])

end Polygon

/-- Replacing one vertex changes the edge sum in the two edges at it. -/
lemma edgeSum_setV (P : Polygon ℝ E3) (i : Fin (P.n + 1)) (z : E3) (F : E3 → E3 → ℤ) :
    edgeSum (P.setV i z) F = edgeSum P F - F (P.v (P.prev i)) (P.v i) -
      F (P.v i) (P.v (P.next i)) + F (P.v (P.prev i)) z + F z (P.v (P.next i)) := by
  have hpi := P.prev_ne i
  have hni := P.next_ne i
  have hd : edgeSum (P.setV i z) F - edgeSum P F =
      ∑ k, (F (Function.update P.v i z k) (Function.update P.v i z (P.next k)) -
        F (P.v k) (P.v (P.next k))) := by
    unfold edgeSum; rw [Finset.sum_sub_distrib]; rfl
  rw [Fintype.sum_eq_add (P.prev i) i hpi] at hd
  · simp only [Function.update_of_ne hpi, P.next_prev, Function.update_self,
      Function.update_of_ne hni] at hd
    (try rw [P.next_prev, Function.update_self] at hd)
    linarith
  · rintro k ⟨hk1, hk2⟩
    have : P.next k ≠ i := fun h => hk1 ((P.next_eq_iff).1 h)
    rw [Function.update_of_ne hk2, Function.update_of_ne this, sub_self]

/-- **The left triangle sum.** If every edge of `Q` misses the triangle `a c b`, the cone
counts of the path `a c b` and the edge `a b` agree, summed over the edges of `Q`. -/
lemma triSum_left (o a c b : E3) (Q : Polygon ℝ E3)
    (hgen : ∀ j, GenPos6 (Q.v j) (Q.v (Q.next j)) o a c b)
    (hdisj : ∀ j, Disjoint (segment ℝ (Q.v j) (Q.v (Q.next j))) (convexHull ℝ {a, c, b})) :
    ∑ j, (iota (Q.v j) (Q.v (Q.next j)) o a c + iota (Q.v j) (Q.v (Q.next j)) o c b -
      iota (Q.v j) (Q.v (Q.next j)) o a b) = 0 := by
  have key : ∀ j, iota (Q.v j) (Q.v (Q.next j)) o a c + iota (Q.v j) (Q.v (Q.next j)) o c b -
      iota (Q.v j) (Q.v (Q.next j)) o a b =
      sI (posB (det4 o a c b)) * (inside (Q.v (Q.next j)) o a c b - inside (Q.v j) o a c b) := by
    intro j
    have h := tetra_identity (hgen j)
    have h2 := congrArg (sI (posB (det4 o a c b)) * ·) h
    simp only [← mul_assoc, sI_mul_self, one_mul] at h2
    rw [iota_eq_zero_of_disjoint (hdisj j)] at h2
    linear_combination (-1 : ℤ) * h2
  rw [Finset.sum_congr rfl (fun j _ => key j), ← Finset.mul_sum,
    telescope Q (fun j => inside (Q.v j) o a c b), mul_zero]

/-- **The right triangle sum.** If every edge of `P` misses the triangle `x z y`, the counts of
the path `x z y` and the edge `x y` against the cone over `P` agree. -/
lemma triSum_right (o x z y : E3) (P : Polygon ℝ E3)
    (hgen : ∀ i, GenPos6 x z y o (P.v i) (P.v (P.next i)))
    (hdisj : ∀ i, Disjoint (segment ℝ (P.v i) (P.v (P.next i))) (convexHull ℝ {x, z, y})) :
    ∑ i, (iota x z o (P.v i) (P.v (P.next i)) + iota z y o (P.v i) (P.v (P.next i)) -
      iota x y o (P.v i) (P.v (P.next i))) = 0 := by
  have key : ∀ i, iota x z o (P.v i) (P.v (P.next i)) + iota z y o (P.v i) (P.v (P.next i)) -
      iota x y o (P.v i) (P.v (P.next i)) =
      iota o (P.v i) x z y - iota o (P.v (P.next i)) x z y := by
    intro i
    obtain ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14⟩ := hgen i
    have hs := iotaBoundary_symm (hgen i)
    rw [iota_swap (p := x) (q := y) h6 h8 (by rw [det4_swap23]; simpa using h7),
      iota_swap (p := o) (q := P.v (P.next i)) (a := x) (b := z) (c := y)
        (by rw [det4_p2301 x z o]; exact h4) (by rw [det4_p2301 z y o]; exact h11)
        (by rw [det4_p2310 x y o]; simpa using h7),
      iota_eq_zero_of_disjoint (hdisj i)] at hs
    linarith
  rw [Finset.sum_congr rfl (fun i _ => key i)]
  have := telescope P (fun i => iota o (P.v i) x z y)
  rw [← neg_eq_zero, ← Finset.sum_neg_distrib]; simpa using this

/-- **Moving a vertex of `P`** to `z` does not change the cone count, when the two triangles
`y z w` and `u y z` (with `u, y, w` the vertices `i - 1, i, i + 1`) miss `Q`. -/
theorem lkCone_setV_left (o z : E3) (P Q : Polygon ℝ E3) (i : Fin (P.n + 1))
    (h1 : ∀ j, GenPos6 (Q.v j) (Q.v (Q.next j)) o (P.v i) z (P.v (P.next i)))
    (d1 : ∀ j, Disjoint (segment ℝ (Q.v j) (Q.v (Q.next j)))
      (convexHull ℝ {P.v i, z, P.v (P.next i)}))
    (h2 : ∀ j, GenPos6 (Q.v j) (Q.v (Q.next j)) o (P.v (P.prev i)) (P.v i) z)
    (d2 : ∀ j, Disjoint (segment ℝ (Q.v j) (Q.v (Q.next j)))
      (convexHull ℝ {P.v (P.prev i), P.v i, z})) :
    lkCone o (P.setV i z) Q = lkCone o P Q := by
  have hL : lkCone o (P.setV i z) Q =
      ∑ j, edgeSum (P.setV i z) (fun x y => iota (Q.v j) (Q.v (Q.next j)) o x y) := rfl
  have hR : lkCone o P Q = ∑ j, edgeSum P (fun x y => iota (Q.v j) (Q.v (Q.next j)) o x y) := rfl
  have t1 := triSum_left o (P.v i) z (P.v (P.next i)) Q h1 d1
  have t2 := triSum_left o (P.v (P.prev i)) (P.v i) z Q h2 d2
  rw [hL, hR, ← sub_eq_zero, ← Finset.sum_sub_distrib]
  simp_rw [edgeSum_setV]
  rw [← sub_eq_zero.mpr (t1.trans t2.symm), ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun j _ => ?_
  ring

/-- **Moving a vertex of `Q`** to `z` does not change the cone count, when the two triangles
`y z w` and `u y z` miss `P`. -/
theorem lkCone_setV_right (o z : E3) (P Q : Polygon ℝ E3) (j : Fin (Q.n + 1))
    (h1 : ∀ i, GenPos6 (Q.v j) z (Q.v (Q.next j)) o (P.v i) (P.v (P.next i)))
    (d1 : ∀ i, Disjoint (segment ℝ (P.v i) (P.v (P.next i)))
      (convexHull ℝ {Q.v j, z, Q.v (Q.next j)}))
    (h2 : ∀ i, GenPos6 (Q.v (Q.prev j)) (Q.v j) z o (P.v i) (P.v (P.next i)))
    (d2 : ∀ i, Disjoint (segment ℝ (P.v i) (P.v (P.next i)))
      (convexHull ℝ {Q.v (Q.prev j), Q.v j, z})) :
    lkCone o P (Q.setV j z) = lkCone o P Q := by
  have hL : lkCone o P (Q.setV j z) =
      edgeSum (Q.setV j z) (fun x y => ∑ i, iota x y o (P.v i) (P.v (P.next i))) := rfl
  have hR : lkCone o P Q =
      edgeSum Q (fun x y => ∑ i, iota x y o (P.v i) (P.v (P.next i))) := rfl
  have t1 := triSum_right o (Q.v j) z (Q.v (Q.next j)) P h1 d1
  have t2 := triSum_right o (Q.v (Q.prev j)) (Q.v j) z P h2 d2
  simp only [Finset.sum_sub_distrib, Finset.sum_add_distrib] at t1 t2
  rw [hL, hR, edgeSum_setV]
  linarith

/-- **General position gives the six-point hypothesis** for any six distinct indices. -/
lemma genPos6_of_generalPosition {ι : Type*} {x : ι → E3} (hx : GeneralPosition x)
    {i0 i1 i2 i3 i4 i5 : ι} (h : [i0, i1, i2, i3, i4, i5].Nodup) :
    GenPos6 (x i0) (x i1) (x i2) (x i3) (x i4) (x i5) := by
  simp only [List.nodup_cons, List.mem_cons, List.not_mem_nil, or_false, not_or,
    List.nodup_nil, and_true, not_false_eq_true] at h
  obtain ⟨⟨a1, a2, a3, a4, a5⟩, ⟨b2, b3, b4, b5⟩, ⟨c3, c4, c5⟩, ⟨d4, d5⟩, e5⟩ := h
  refine ⟨hx _ _ _ _ ?_, hx _ _ _ _ ?_, hx _ _ _ _ ?_, hx _ _ _ _ ?_, hx _ _ _ _ ?_,
    hx _ _ _ _ ?_, hx _ _ _ _ ?_, hx _ _ _ _ ?_, hx _ _ _ _ ?_, hx _ _ _ _ ?_,
    hx _ _ _ _ ?_, hx _ _ _ _ ?_, hx _ _ _ _ ?_, hx _ _ _ _ ?_, hx _ _ _ _ ?_⟩ <;>
    exact ⟨by assumption, by assumption, by assumption, by assumption, by assumption,
      by assumption⟩

end QOU.MathlibExt.PL
