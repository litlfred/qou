/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.LinkingNumber

set_option autoImplicit false

/-!
# An explicit polygonal Hopf link, with cone linking number one

Two triangles with integer vertices, over any linearly ordered commutative ring `𝕜`:

* `hopfP = (0,0,0), (4,0,0), (0,4,0)`, in the plane `x₂ = 0`;
* `hopfQ = (1,1,-2), (1,1,2), (-3,-1,1)`. Its first edge pierces the interior of `hopfP` at
  `(1,1,0)`; its second edge stays in `x₂ > 0`; its third edge meets the plane `x₂ = 0` at
  `(-5/3,-1/3,0)`, outside `hopfP`.

With the cone point `hopfO = (2,1,3)` we prove

* `hopf_lkCone : lkCone hopfO hopfP hopfQ = 1`, by evaluating the nine segment–triangle crossings
  `iota` exactly (every orientation `det4` is an explicit integer; no floating point);
* `hopf_genPos6`: the general-position hypothesis of `lkCone_indep` holds for the pair of cone
  points `hopfO`, `hopfO' = (1,2,-3)` (all `15 × 9` orientations nonzero), so
  `hopf_lkCone' : lkCone hopfO' hopfP hopfQ = 1` follows from `lkCone_indep`;
* `hopfP_isSimple`, `hopfQ_isSimple`, `hopf_disjoint`, assembled into `hopfLink`, a
  two-component `PolygonalLink`.

## What is not here

`unlink₂` (two parallel triangles) has no cone point in general position: its vertices give
coplanar quadruples whatever `o` is, and with `o = (2,1,3)` the raw count is `-1`, not `0`. So
`hopfLink` is not yet shown to be distinct from `unlink₂`: that needs the cone count extended to
links in special position (the general-position removal), after which `hopf_lkCone = 1` against
the unlink's `0` separates them.
-/

namespace QOU.MathlibExt.PL

open Polygon

private lemma finRotate_three_add (k : Fin 3) : finRotate 3 k = k + 1 := by fin_cases k <;> decide
@[simp] private lemma finRotate_three_zero : finRotate 3 0 = 1 := by decide
@[simp] private lemma finRotate_three_one : finRotate 3 1 = 2 := by decide
@[simp] private lemma finRotate_three_two : finRotate 3 2 = 0 := by decide
@[simp] private lemma finRotate_three_zero' : finRotate (2 + 1) 0 = 1 := by decide
@[simp] private lemma finRotate_three_one' : finRotate (2 + 1) 1 = 2 := by decide
@[simp] private lemma finRotate_three_two' : finRotate (2 + 1) 2 = 0 := by decide

variable (𝕜 : Type*) [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

/-- The first component: a triangle in the plane `x₂ = 0`. -/
def hopfP : Polygon 𝕜 (Fin 3 → 𝕜) where
  n := 2
  two_le := le_rfl
  v := ![![0, 0, 0], ![4, 0, 0], ![0, 4, 0]]

/-- The second component: a triangle threading `hopfP` once. -/
def hopfQ : Polygon 𝕜 (Fin 3 → 𝕜) where
  n := 2
  two_le := le_rfl
  v := ![![1, 1, -2], ![1, 1, 2], ![-3, -1, 1]]

/-- The cone point. -/
def hopfO : Fin 3 → 𝕜 := ![2, 1, 3]

/-- A second cone point, on the other side of the plane of `hopfP`. -/
def hopfO' : Fin 3 → 𝕜 := ![1, 2, -3]

@[simp] lemma vec3_two {𝕜 : Type*} (a b c : 𝕜) : (![a, b, c] : Fin 3 → 𝕜) 2 = c := rfl
@[simp] lemma vec3_two' {𝕜 : Type*} (a b c : Fin 3 → 𝕜) :
    (![a, b, c] : Fin 3 → Fin 3 → 𝕜) 2 = c := rfl

lemma lkCone_hopf_unfold : lkCone (hopfO 𝕜) (hopfP 𝕜) (hopfQ 𝕜) =
    ∑ j : Fin 3, ∑ i : Fin 3, iota ((hopfQ 𝕜).v j) ((hopfQ 𝕜).v (finRotate 3 j)) (hopfO 𝕜)
      ((hopfP 𝕜).v i) ((hopfP 𝕜).v (finRotate 3 i)) := rfl

/-- **The Hopf link has cone linking number one.** Exact evaluation of the nine crossings. -/
theorem hopf_lkCone : lkCone (hopfO 𝕜) (hopfP 𝕜) (hopfQ 𝕜) = 1 := by
  rw [lkCone_hopf_unfold]
  simp only [Fin.sum_univ_three]
  have r0 : finRotate 3 0 = 1 := by decide
  have r1 : finRotate 3 1 = 2 := by decide
  have r2 : finRotate 3 2 = 0 := by decide
  simp only [r0, r1, r2, hopfP, hopfQ, hopfO, iota, det4, posB, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val_two]
  norm_num [sI]

set_option backward.isDefEq.respectTransparency false in
/-- **General position for the two cone points.** For every edge `pq` of `Q` and every edge `ab`
of `P`, no four of `p, q, o, o', a, b` are coplanar (`GenPos6`): the 15 orientations are
explicit nonzero rationals. In particular `o` alone is generic for the cone over `P`. -/
theorem hopf_genPos6 : ∀ (i j : Fin 3),
    GenPos6 ((hopfQ 𝕜).v j) ((hopfQ 𝕜).v ((hopfQ 𝕜).next j)) (hopfO 𝕜)
      (hopfO' 𝕜) ((hopfP 𝕜).v i) ((hopfP 𝕜).v ((hopfP 𝕜).next i)) := by
  have r0 : finRotate 3 0 = 1 := by decide
  have r1 : finRotate 3 1 = 2 := by decide
  have r2 : finRotate 3 2 = 0 := by decide
  have r0' : finRotate (2 + 1) 0 = 1 := by decide
  have r1' : finRotate (2 + 1) 1 = 2 := by decide
  have r2' : finRotate (2 + 1) 2 = 0 := by decide
  intro i j
  fin_cases i <;> fin_cases j <;>
    simp only [GenPos6, Polygon.next, hopfP, hopfQ, hopfO, hopfO', det4, Fin.zero_eta, Fin.mk_one,
      Fin.reduceFinMk, r0, r1, r2, r0', r1', r2', finRotate_apply, Matrix.cons_val_zero, Matrix.cons_val_one, vec3_two, vec3_two'] <;>
    norm_num

/-- The count from the second cone point, by cone-point independence. -/
theorem hopf_lkCone' : lkCone (hopfO' 𝕜) (hopfP 𝕜) (hopfQ 𝕜) = 1 := by
  rw [← lkCone_indep (hopfO 𝕜) (hopfO' 𝕜) (hopfP 𝕜) (hopfQ 𝕜) (hopf_genPos6 𝕜),
    hopf_lkCone]

/-! ## The Hopf link as a polygonal link -/

variable {𝕜} in
/-- The coordinates of a point of a segment. -/
private lemma coord_of_mem_segment {p q x : Fin 3 → 𝕜} (hx : x ∈ segment 𝕜 p q) :
    ∃ t : 𝕜, 0 ≤ t ∧ t ≤ 1 ∧ ∀ i, x i = (1 - t) * p i + t * q i := by
  obtain ⟨a, b, ha, hb, hab, rfl⟩ := hx
  refine ⟨b, hb, by linarith, fun i => ?_⟩
  obtain rfl : a = 1 - b := by linarith
  simp

private lemma hopfP_next_v0 : (hopfP 𝕜).v ((hopfP 𝕜).next ⟨0, by change _ < 2 + 1; omega⟩) = ![4, 0, 0] := by
  have : (hopfP 𝕜).next ⟨0, by change _ < 2 + 1; omega⟩ = ⟨1, by change _ < 2 + 1; omega⟩ := by first | rfl | decide | (ext; rfl) | (ext; simp [Polygon.next, hopfP])
  rw [this]; rfl
private lemma hopfP_next_v1 : (hopfP 𝕜).v ((hopfP 𝕜).next ⟨1, by change _ < 2 + 1; omega⟩) = ![0, 4, 0] := by
  have : (hopfP 𝕜).next ⟨1, by change _ < 2 + 1; omega⟩ = ⟨2, by change _ < 2 + 1; omega⟩ := by first | rfl | decide | (ext; rfl) | (ext; simp [Polygon.next, hopfP])
  rw [this]; rfl
private lemma hopfP_next_v2 : (hopfP 𝕜).v ((hopfP 𝕜).next ⟨2, by change _ < 2 + 1; omega⟩) = ![0, 0, 0] := by
  have : (hopfP 𝕜).next ⟨2, by change _ < 2 + 1; omega⟩ = ⟨0, by change _ < 2 + 1; omega⟩ := by first | rfl | decide | (ext; rfl) | (ext; simp [Polygon.next, hopfP])
  rw [this]; rfl
private lemma hopfP_next_vlast : (hopfP 𝕜).v ((hopfP 𝕜).next ⟨(hopfP 𝕜).n, Nat.lt_succ_self _⟩) = ![0, 0, 0] := by
  have : (hopfP 𝕜).next ⟨(hopfP 𝕜).n, Nat.lt_succ_self _⟩ = ⟨0, by change _ < 2 + 1; omega⟩ := by
    first | rfl | decide | (ext; rfl) | (ext; simp [Polygon.next, hopfP])
  rw [this]; rfl

private lemma hopfQ_next_v0 : (hopfQ 𝕜).v ((hopfQ 𝕜).next ⟨0, by change _ < 2 + 1; omega⟩) = ![1, 1, 2] := by
  have : (hopfQ 𝕜).next ⟨0, by change _ < 2 + 1; omega⟩ = ⟨1, by change _ < 2 + 1; omega⟩ := by first | rfl | decide | (ext; rfl) | (ext; simp [Polygon.next, hopfQ])
  rw [this]; rfl
private lemma hopfQ_next_v1 : (hopfQ 𝕜).v ((hopfQ 𝕜).next ⟨1, by change _ < 2 + 1; omega⟩) = ![-3, -1, 1] := by
  have : (hopfQ 𝕜).next ⟨1, by change _ < 2 + 1; omega⟩ = ⟨2, by change _ < 2 + 1; omega⟩ := by first | rfl | decide | (ext; rfl) | (ext; simp [Polygon.next, hopfQ])
  rw [this]; rfl
private lemma hopfQ_next_v2 : (hopfQ 𝕜).v ((hopfQ 𝕜).next ⟨2, by change _ < 2 + 1; omega⟩) = ![1, 1, -2] := by
  have : (hopfQ 𝕜).next ⟨2, by change _ < 2 + 1; omega⟩ = ⟨0, by change _ < 2 + 1; omega⟩ := by first | rfl | decide | (ext; rfl) | (ext; simp [Polygon.next, hopfQ])
  rw [this]; rfl
private lemma hopfQ_next_vlast : (hopfQ 𝕜).v ((hopfQ 𝕜).next ⟨(hopfQ 𝕜).n, Nat.lt_succ_self _⟩) = ![1, 1, -2] := by
  have : (hopfQ 𝕜).next ⟨(hopfQ 𝕜).n, Nat.lt_succ_self _⟩ = ⟨0, by change _ < 2 + 1; omega⟩ := by
    first | rfl | decide | (ext; rfl) | (ext; simp [Polygon.next, hopfQ])
  rw [this]; rfl

theorem hopfP_isSimple : (hopfP 𝕜).IsSimple := by
  refine ⟨?_, fun i j hij => ?_⟩
  · intro i j hij
    fin_cases i <;> fin_cases j <;>
      first
      | rfl
      | (exfalso
         have h0 := congrFun hij 0
         have h1 := congrFun hij 1
         have h2 := congrFun hij 2
         revert h0 h1 h2; simp [hopfP])
  · ext x
    simp only [Set.mem_inter_iff]
    fin_cases i <;> fin_cases j <;> simp only [ne_eq, not_true_eq_false] at hij <;>
      simp only [Polygon.edge, hopfP_next_v0, hopfP_next_v1, hopfP_next_v2, hopfP_next_vlast] <;>
      simp [hopfP] <;>
      (constructor
       · rintro ⟨h1, h2⟩
         try simp only [finRotate_three_add] at h1 h2
         obtain ⟨t, ht0, ht1, hx⟩ := coord_of_mem_segment h1
         obtain ⟨s, hs0, hs1, hy⟩ := coord_of_mem_segment h2
         have a0 := hx 0; have a1 := hx 1; have a2 := hx 2
         have b0 := hy 0; have b1 := hy 1; have b2 := hy 2
         simp [finRotate_apply_zero, Fin.isValue] at a0 a1 a2 b0 b1 b2
         funext k; fin_cases k <;> simp <;> linarith
       · rintro rfl
         first
         | exact ⟨left_mem_segment 𝕜 _ _, right_mem_segment 𝕜 _ _⟩
         | exact ⟨right_mem_segment 𝕜 _ _, left_mem_segment 𝕜 _ _⟩)

theorem hopfQ_isSimple : (hopfQ 𝕜).IsSimple := by
  refine ⟨?_, fun i j hij => ?_⟩
  · intro i j hij
    fin_cases i <;> fin_cases j <;>
      first
      | rfl
      | (exfalso
         have h0 := congrFun hij 0
         have h1 := congrFun hij 1
         have h2 := congrFun hij 2
         revert h0 h1 h2; simp [hopfQ] <;> norm_num)
  · ext x
    simp only [Set.mem_inter_iff]
    fin_cases i <;> fin_cases j <;> simp only [ne_eq, not_true_eq_false] at hij <;>
      simp only [Polygon.edge, hopfQ_next_v0, hopfQ_next_v1, hopfQ_next_v2, hopfQ_next_vlast] <;>
      simp [hopfQ] <;>
      (constructor
       · rintro ⟨h1, h2⟩
         try simp only [finRotate_three_add] at h1 h2
         obtain ⟨t, ht0, ht1, hx⟩ := coord_of_mem_segment h1
         obtain ⟨s, hs0, hs1, hy⟩ := coord_of_mem_segment h2
         have a0 := hx 0; have a1 := hx 1; have a2 := hx 2
         have b0 := hy 0; have b1 := hy 1; have b2 := hy 2
         simp [finRotate_apply_zero, Fin.isValue] at a0 a1 a2 b0 b1 b2
         funext k; fin_cases k <;> simp <;> linarith
       · rintro rfl
         first
         | exact ⟨left_mem_segment 𝕜 _ _, right_mem_segment 𝕜 _ _⟩
         | exact ⟨right_mem_segment 𝕜 _ _, left_mem_segment 𝕜 _ _⟩)

theorem hopf_disjoint : Disjoint (hopfP 𝕜).carrier (hopfQ 𝕜).carrier := by
  rw [Set.disjoint_left]
  intro x hP hQ
  simp only [Polygon.carrier, Set.mem_iUnion] at hP hQ
  obtain ⟨i, hi⟩ := hP
  obtain ⟨j, hj⟩ := hQ
  obtain ⟨t, ht0, ht1, hx⟩ := coord_of_mem_segment hi
  obtain ⟨s, hs0, hs1, hy⟩ := coord_of_mem_segment hj
  have a0 := hx 0; have a1 := hx 1; have a2 := hx 2
  have b0 := hy 0; have b1 := hy 1; have b2 := hy 2
  fin_cases i <;> fin_cases j <;>
    simp only [hopfP_next_v0, hopfP_next_v1, hopfP_next_v2, hopfP_next_vlast, hopfQ_next_v0,
      hopfQ_next_v1, hopfQ_next_v2, hopfQ_next_vlast] at a0 a1 a2 b0 b1 b2 <;>
    simp [hopfP, hopfQ] at a0 a1 a2 b0 b1 b2 <;> linarith

/-- **The polygonal Hopf link**: components `hopfP` and `hopfQ`. -/
def hopfLink : PolygonalLink 𝕜 (Fin 3 → 𝕜) where
  k := 2
  comp := ![hopfP 𝕜, hopfQ 𝕜]
  simple := by
    intro i
    fin_cases i
    · exact hopfP_isSimple 𝕜
    · exact hopfQ_isSimple 𝕜
  disjoint := by
    intro i j hij
    fin_cases i <;> fin_cases j
    · exact absurd rfl hij
    · exact hopf_disjoint 𝕜
    · exact (hopf_disjoint 𝕜).symm
    · exact absurd rfl hij

/-- The cone count of `hopfLink`'s two components. -/
theorem hopfLink_lkCone : 
    lkCone (hopfO 𝕜) ((hopfLink 𝕜).comp (0 : Fin 2)) ((hopfLink 𝕜).comp (1 : Fin 2)) = 1 :=
  hopf_lkCone 𝕜

end QOU.MathlibExt.PL
