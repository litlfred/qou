/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.TetraIdentity
import BraidKnotOctonion.PLPolygonalLink

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# The PL linking number, computed through a cone

Let `𝕜` be a linearly ordered commutative ring. For closed polygons `P` and `Q` in `𝕜³` and a point
`o`, the cone over `P` from `o` is the union of the triangles `o P.v i P.v (i+1)`. Its signed
intersection with `Q` is

    lk_o(P, Q) = ∑ⱼ ∑ᵢ ι(Q.v j Q.v (j+1), o P.v i P.v (i+1)).

This file proves that `lk_o(P, Q)`, under explicit general-position hypotheses,

* does not depend on the cone point `o` (`lkCone_indep`);
* is unchanged by a Δ-move of `P` whose triangle `Q` does not cross (`lkCone_delta_left`);
* is unchanged by a Δ-move of `Q` whose triangle `P` does not cross (`lkCone_delta_right`).

Each proof is a double telescoping sum. The cone-point step and the left Δ-move use the
tetrahedron identity `tetra_identity`; the right Δ-move uses the two-triangle identity
`iotaBoundary_symm`. The signed intersection with a triangle that the other polygon does not
cross (`Crosses`) is zero by `iota_ne_zero_crosses`. When positive scalars are invertible, as over
an ordered field, an edge that misses a triangle does not cross it (`not_crosses_of_disjoint`).
Over `ℤ` that fails: a segment has no points but its two ends.

## What is not here

The general-position hypotheses are explicit. Removing them (perturbing a non-generic cone
point or move, and showing the count does not change) is a separate step, not done here.
-/

namespace QOU.MathlibExt.PL

open Finset Polygon

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

/-! ## Telescoping around a polygon -/

lemma sum_next {M : Type*} [AddCommMonoid M] (P : Polygon 𝕜 (Fin 3 → 𝕜)) (g : Fin (P.n + 1) → M) :
    ∑ i, g (P.next i) = ∑ i, g i :=
  Equiv.sum_comp (finRotate (P.n + 1)) g

lemma telescope (P : Polygon 𝕜 (Fin 3 → 𝕜)) (g : Fin (P.n + 1) → ℤ) :
    ∑ i, (g (P.next i) - g i) = 0 := by
  rw [Finset.sum_sub_distrib, sum_next, sub_self]

/-! ## Elementary symmetries of `iota` -/

lemma sI_mul_self (b : Bool) : sI b * sI b = 1 := by cases b <;> rfl

lemma sI_not (b : Bool) : sI (!b) = - sI b := by cases b <;> rfl

lemma det4_swap01 (a b c d : Fin 3 → 𝕜) : det4 b a c d = - det4 a b c d := by
  simp only [det4]; ring

lemma det4_swap23 (a b c d : Fin 3 → 𝕜) : det4 a b d c = - det4 a b c d := by
  simp only [det4]; ring

lemma det4_swap12 (a b c d : Fin 3 → 𝕜) : det4 a c b d = - det4 a b c d := by
  simp only [det4]; ring

/-- Reversing the segment negates the crossing. -/
lemma iota_swap {p q a b c : Fin 3 → 𝕜}
    (h3 : det4 p q a b ≠ 0) (h4 : det4 p q b c ≠ 0) (h5 : det4 p q c a ≠ 0) :
    iota q p a b c = - iota p q a b c := by
  unfold iota
  rw [det4_swap01 p q a b, det4_swap01 p q b c, det4_swap01 p q c a,
    posB_neg h3, posB_neg h4, posB_neg h5]
  generalize posB (det4 a b c p) = x1
  generalize posB (det4 a b c q) = x2
  generalize posB (det4 p q a b) = x3
  generalize posB (det4 p q b c) = x4
  generalize posB (det4 p q c a) = x5
  cases x1 <;> cases x2 <;> cases x3 <;> cases x4 <;> cases x5 <;> decide

/-- A segment that does not cross a triangle has signed intersection `0` with it. -/
lemma iota_eq_zero {p q a b c : Fin 3 → 𝕜} (h : ¬ Crosses p q a b c) : iota p q a b c = 0 :=
  not_not.1 fun hne => h (iota_ne_zero_crosses hne)

/-- When positive scalars are invertible, a segment that misses a triangle has signed intersection
`0` with it. -/
lemma iota_eq_zero_of_disjoint (hu : ∀ x : 𝕜, 0 < x → IsUnit x) {p q a b c : Fin 3 → 𝕜}
    (h : Disjoint (segment 𝕜 p q) (convexHull 𝕜 {a, b, c})) : iota p q a b c = 0 :=
  iota_eq_zero (not_crosses_of_disjoint hu h)

/-! ## Edge sums and subdivision -/

/-- The sum of `F` over the oriented edges of a polygon. -/
def edgeSum (P : Polygon 𝕜 (Fin 3 → 𝕜))
    (F : (Fin 3 → 𝕜) → (Fin 3 → 𝕜) → ℤ) : ℤ := ∑ i, F (P.v i) (P.v (P.next i))

lemma edgeSum_subdivideLast (P : Polygon 𝕜 (Fin 3 → 𝕜)) (c : Fin 3 → 𝕜)
    (F : (Fin 3 → 𝕜) → (Fin 3 → 𝕜) → ℤ) :
    edgeSum (P.subdivideLast c) F =
      edgeSum P F - F (P.v (Fin.last _)) (P.v 0) + F (P.v (Fin.last _)) c + F c (P.v 0) := by
  have h0 : (0 : Fin ((P.subdivideLast c).n + 1)) = (0 : Fin (P.n + 1)).castSucc := rfl
  unfold edgeSum
  show ∑ i : Fin (P.n + 1 + 1), F ((P.subdivideLast c).v i)
      ((P.subdivideLast c).v ((P.subdivideLast c).next i)) = _
  conv_lhs => rw [Fin.sum_univ_castSucc (n := P.n + 1), Fin.sum_univ_castSucc (n := P.n)]
  conv_rhs => rw [Fin.sum_univ_castSucc (n := P.n)]
  rw [subdivideLast_next_last, subdivideLast_v_last, h0, subdivideLast_v_castSucc,
    subdivideLast_next_castSucc_last, subdivideLast_v_last, subdivideLast_v_castSucc, next_last]
  have : ∀ k : Fin P.n, F ((P.subdivideLast c).v k.castSucc.castSucc)
      ((P.subdivideLast c).v ((P.subdivideLast c).next k.castSucc.castSucc)) =
      F (P.v k.castSucc) (P.v (P.next k.castSucc)) := by
    intro k
    rw [subdivideLast_next_castSucc P c (Fin.castSucc_lt_last k).ne, subdivideLast_v_castSucc,
      subdivideLast_v_castSucc]
  simp only [this]
  ring

/-! ## The cone count -/

/-- The signed intersection of `Q` with the cone over `P` from `o`. -/
noncomputable def lkCone (o : Fin 3 → 𝕜) (P Q : Polygon 𝕜 (Fin 3 → 𝕜)) : ℤ :=
  ∑ j, ∑ i, iota (Q.v j) (Q.v (Q.next j)) o (P.v i) (P.v (P.next i))

/-- **The cone count does not depend on the cone point** (general position). -/
theorem lkCone_indep (o o' : Fin 3 → 𝕜) (P Q : Polygon 𝕜 (Fin 3 → 𝕜))
    (hgen : ∀ i j, GenPos6 (Q.v j) (Q.v (Q.next j)) o o' (P.v i) (P.v (P.next i))) :
    lkCone o P Q = lkCone o' P Q := by
  -- the tetrahedron identity on `o o' a b`, rearranged
  have key : ∀ i j,
      iota (Q.v j) (Q.v (Q.next j)) o' (P.v i) (P.v (P.next i)) -
        iota (Q.v j) (Q.v (Q.next j)) o (P.v i) (P.v (P.next i)) =
      (iota (Q.v j) (Q.v (Q.next j)) o o' (P.v i) -
        iota (Q.v j) (Q.v (Q.next j)) o o' (P.v (P.next i))) +
      sI (posB (det4 o o' (P.v i) (P.v (P.next i)))) *
        (inside (Q.v j) o o' (P.v i) (P.v (P.next i)) -
          inside (Q.v (Q.next j)) o o' (P.v i) (P.v (P.next i))) := by
    intro i j
    have h := tetra_identity (hgen i j)
    have h2 := congrArg (sI (posB (det4 o o' (P.v i) (P.v (P.next i)))) * ·) h
    simp only [← mul_assoc, sI_mul_self, one_mul] at h2
    rw [← h2]; ring
  have hin : ∀ i, ∑ j, sI (posB (det4 o o' (P.v i) (P.v (P.next i)))) *
      (inside (Q.v j) o o' (P.v i) (P.v (P.next i)) -
        inside (Q.v (Q.next j)) o o' (P.v i) (P.v (P.next i))) = 0 := by
    intro i
    rw [← Finset.mul_sum]
    have := telescope Q (fun j => inside (Q.v j) o o' (P.v i) (P.v (P.next i)))
    rw [show (∑ j, (inside (Q.v j) o o' (P.v i) (P.v (P.next i)) -
        inside (Q.v (Q.next j)) o o' (P.v i) (P.v (P.next i)))) = 0 by
      rw [← neg_eq_zero, ← Finset.sum_neg_distrib]; simpa using this]
    simp
  have hspoke : ∀ j, ∑ i, (iota (Q.v j) (Q.v (Q.next j)) o o' (P.v i) -
      iota (Q.v j) (Q.v (Q.next j)) o o' (P.v (P.next i))) = 0 := by
    intro j
    have := telescope P (fun i => iota (Q.v j) (Q.v (Q.next j)) o o' (P.v i))
    rw [← neg_eq_zero, ← Finset.sum_neg_distrib]; simpa using this
  have : lkCone o' P Q - lkCone o P Q = 0 := by
    unfold lkCone
    rw [← Finset.sum_sub_distrib]
    simp_rw [← Finset.sum_sub_distrib, key, Finset.sum_add_distrib]
    rw [Finset.sum_comm (f := fun j i => sI (posB (det4 o o' (P.v i) (P.v (P.next i)))) *
        (inside (Q.v j) o o' (P.v i) (P.v (P.next i)) -
          inside (Q.v (Q.next j)) o o' (P.v i) (P.v (P.next i))))]
    simp [hspoke, hin]
  linarith

/-- **A Δ-move of `P` does not change the cone count**, when `Q` does not cross its triangle
(general position). -/
theorem lkCone_delta_left (o c : Fin 3 → 𝕜) (P Q : Polygon 𝕜 (Fin 3 → 𝕜))
    (hgen : ∀ j, GenPos6 (Q.v j) (Q.v (Q.next j)) o (P.v (Fin.last _)) c (P.v 0))
    (hc : ∀ j, ¬ Crosses (Q.v j) (Q.v (Q.next j)) (P.v (Fin.last _)) c (P.v 0)) :
    lkCone o (P.subdivideLast c) Q = lkCone o P Q := by
  set a := P.v (Fin.last P.n)
  set b := P.v 0
  have hL : lkCone o (P.subdivideLast c) Q =
      ∑ j, edgeSum (P.subdivideLast c) (fun x y => iota (Q.v j) (Q.v (Q.next j)) o x y) := rfl
  have hR : lkCone o P Q = ∑ j, edgeSum P (fun x y => iota (Q.v j) (Q.v (Q.next j)) o x y) := rfl
  have key : ∀ j, - iota (Q.v j) (Q.v (Q.next j)) o a b + iota (Q.v j) (Q.v (Q.next j)) o a c +
      iota (Q.v j) (Q.v (Q.next j)) o c b =
      - (sI (posB (det4 o a c b)) *
        (inside (Q.v j) o a c b - inside (Q.v (Q.next j)) o a c b)) := by
    intro j
    have h := tetra_identity (hgen j)
    have h2 := congrArg (sI (posB (det4 o a c b)) * ·) h
    simp only [← mul_assoc, sI_mul_self, one_mul] at h2
    rw [← h2, iota_eq_zero (hc j)]; ring
  rw [hL, hR]
  simp_rw [edgeSum_subdivideLast]
  rw [← sub_eq_zero, ← Finset.sum_sub_distrib]
  have : ∀ j, edgeSum P (fun x y => iota (Q.v j) (Q.v (Q.next j)) o x y) -
      iota (Q.v j) (Q.v (Q.next j)) o a b + iota (Q.v j) (Q.v (Q.next j)) o a c +
      iota (Q.v j) (Q.v (Q.next j)) o c b -
      edgeSum P (fun x y => iota (Q.v j) (Q.v (Q.next j)) o x y) =
      sI (posB (det4 o a c b)) *
        (inside (Q.v (Q.next j)) o a c b - inside (Q.v j) o a c b) := by
    intro j; have := key j; linear_combination this
  rw [Finset.sum_congr rfl (fun j _ => this j), ← Finset.mul_sum,
    telescope Q (fun j => inside (Q.v j) o a c b), mul_zero]

/-- **A Δ-move of `Q` does not change the cone count**, when `P` does not cross its triangle
(general position). -/
theorem lkCone_delta_right (o z : Fin 3 → 𝕜) (P Q : Polygon 𝕜 (Fin 3 → 𝕜))
    (hgen : ∀ i, GenPos6 (Q.v (Fin.last _)) z (Q.v 0) o (P.v i) (P.v (P.next i)))
    (hc : ∀ i, ¬ Crosses (P.v i) (P.v (P.next i)) (Q.v (Fin.last _)) z (Q.v 0)) :
    lkCone o P (Q.subdivideLast z) = lkCone o P Q := by
  set x := Q.v (Fin.last Q.n)
  set y := Q.v 0
  have hL : lkCone o P (Q.subdivideLast z) =
      edgeSum (Q.subdivideLast z) (fun x y => ∑ i, iota x y o (P.v i) (P.v (P.next i))) := rfl
  have hR : lkCone o P Q =
      edgeSum Q (fun x y => ∑ i, iota x y o (P.v i) (P.v (P.next i))) := rfl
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
      iota_eq_zero (hc i)] at hs
    linarith
  rw [hL, hR, edgeSum_subdivideLast]
  have : (∑ i, iota x z o (P.v i) (P.v (P.next i))) + (∑ i, iota z y o (P.v i) (P.v (P.next i))) -
      (∑ i, iota x y o (P.v i) (P.v (P.next i))) = 0 := by
    rw [← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
    simp_rw [key]
    have := telescope P (fun i => iota o (P.v i) x z y)
    rw [← neg_eq_zero, ← Finset.sum_neg_distrib]; simpa using this
  linarith

/-- **The cone count is symmetric** (general position): counting `Q` against the cone over `P`
from `o` gives the same as counting `P` against the cone over `Q` from `o'`. -/
theorem lkCone_symm (o o' : Fin 3 → 𝕜) (P Q : Polygon 𝕜 (Fin 3 → 𝕜))
    (hgen : ∀ i j, GenPos6 o' (Q.v j) (Q.v (Q.next j)) o (P.v i) (P.v (P.next i))) :
    lkCone o P Q = lkCone o' Q P := by
  have key : ∀ i j, iota (Q.v j) (Q.v (Q.next j)) o (P.v i) (P.v (P.next i)) -
      iota (P.v i) (P.v (P.next i)) o' (Q.v j) (Q.v (Q.next j)) =
      (iota o (P.v i) o' (Q.v j) (Q.v (Q.next j)) -
        iota o (P.v (P.next i)) o' (Q.v j) (Q.v (Q.next j))) -
      (iota o' (Q.v j) o (P.v i) (P.v (P.next i)) -
        iota o' (Q.v (Q.next j)) o (P.v i) (P.v (P.next i))) := by
    intro i j
    obtain ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14⟩ := hgen i j
    have hs := iotaBoundary_symm (hgen i j)
    rw [iota_swap (p := o') (q := Q.v (Q.next j)) h6 h8 (by rw [det4_swap23]; simpa using h7),
      iota_swap (p := o) (q := P.v (P.next i)) (a := o') (b := Q.v j) (c := Q.v (Q.next j))
        (by rw [det4_p2301 o' (Q.v j) o]; exact h4)
        (by rw [det4_p2301 (Q.v j) (Q.v (Q.next j)) o]; exact h11)
        (by rw [det4_p2310 o' (Q.v (Q.next j)) o]; simpa using h7)] at hs
    linarith
  have hP : ∀ j, ∑ i, (iota o (P.v i) o' (Q.v j) (Q.v (Q.next j)) -
      iota o (P.v (P.next i)) o' (Q.v j) (Q.v (Q.next j))) = 0 := by
    intro j
    have := telescope P (fun i => iota o (P.v i) o' (Q.v j) (Q.v (Q.next j)))
    rw [← neg_eq_zero, ← Finset.sum_neg_distrib]; simpa using this
  have hQ : ∀ i, ∑ j, (iota o' (Q.v j) o (P.v i) (P.v (P.next i)) -
      iota o' (Q.v (Q.next j)) o (P.v i) (P.v (P.next i))) = 0 := by
    intro i
    have := telescope Q (fun j => iota o' (Q.v j) o (P.v i) (P.v (P.next i)))
    rw [← neg_eq_zero, ← Finset.sum_neg_distrib]; simpa using this
  have : lkCone o P Q - lkCone o' Q P = 0 := by
    unfold lkCone
    rw [Finset.sum_comm (f := fun j i => iota (P.v j) (P.v (P.next j)) o' (Q.v i) (Q.v (Q.next i))),
      ← Finset.sum_sub_distrib]
    simp_rw [← Finset.sum_sub_distrib, key, Finset.sum_sub_distrib]
    have h1 := Finset.sum_eq_zero (s := Finset.univ) (fun j (_ : j ∈ Finset.univ) => hP j)
    have h2 := Finset.sum_eq_zero (s := Finset.univ) (fun i (_ : i ∈ Finset.univ) => hQ i)
    simp only [Finset.sum_sub_distrib] at h1 h2
    have c1 : ∑ j, ∑ i, iota o' (Q.v j) o (P.v i) (P.v (P.next i)) =
        ∑ i, ∑ j, iota o' (Q.v j) o (P.v i) (P.v (P.next i)) := Finset.sum_comm
    have c2 : ∑ j, ∑ i, iota o' (Q.v (Q.next j)) o (P.v i) (P.v (P.next i)) =
        ∑ i, ∑ j, iota o' (Q.v (Q.next j)) o (P.v i) (P.v (P.next i)) := Finset.sum_comm
    linarith
  linarith

end QOU.MathlibExt.PL
