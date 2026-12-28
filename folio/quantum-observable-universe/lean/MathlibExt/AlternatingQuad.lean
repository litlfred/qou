import MathlibExt.FlagTetrahedron
import Mathlib.Algebra.Group.Hom.Basic
import Mathlib.Tactic.Abel

/-!
# An alternating form of four points

Let `c` be a symmetric function of two points with values in an abelian group `V`, for example the
logarithms of the determinants of vectors in the plane, and let `B` be an alternating biadditive form on
`V`. For four points put
`X = c i j + c k l`, `Y = c i k + c j l`, `Z = c i l + c j k`. The number
`quad B c i j k l = B (Z − Y) (Y − X)` is the value of `B` on the logarithms of the cross ratio and of
its complement.

* `quad_eq_sum`: it is the alternating sum over the faces of `X ∧ Y + Y ∧ Z + Z ∧ X` for the three
  sides, so it has the five-term relation (`five_quad`) for arbitrary points.
* `quad_swap_first`, `quad_swap_second`: it is alternating in the four points.
* `quad_congr`: it does not change when `c i j` is replaced by `c i j + m i + m j`.
-/

set_option autoImplicit false

namespace MathlibExt.AlternatingQuad

variable {P V A : Type*} [AddCommGroup V] [AddCommGroup A] (B : V →+ V →+ A) (c : P → P → V)

/-- The form on the logarithms of the cross ratio of four points and of its complement. -/
def quad (i j k l : P) : A :=
  B (c i l + c j k - c i k - c j l) (-(c i j + c k l - c i k - c j l))

/-- The cyclic sum of the form over the sides of a triangle. -/
def side (i j k : P) : A := B (c i j) (c j k) + B (c j k) (c i k) + B (c i k) (c i j)

variable {B c}

theorem swap_eq (hB : ∀ v, B v v = 0) (u v : V) : B u v = -B v u := by
  have := hB (u + v)
  simp only [map_add, AddMonoidHom.add_apply, hB, zero_add, add_zero] at this
  exact eq_neg_of_add_eq_zero_right this

/-- **The form of four points is a sum over the faces.** -/
theorem quad_eq_sum (hB : ∀ v, B v v = 0) (i j k l : P) :
    quad B c i j k l = side B c i j k - side B c i j l + side B c i k l - side B c j k l := by
  unfold quad side
  simp only [map_add, map_sub, map_neg, AddMonoidHom.add_apply, AddMonoidHom.sub_apply, hB]
  rw [swap_eq hB (c i l) (c i j), swap_eq hB (c j k) (c i j), swap_eq hB (c i k) (c i j),
    swap_eq hB (c j l) (c i j), swap_eq hB (c i l) (c i k), swap_eq hB (c j k) (c i k),
    swap_eq hB (c i l) (c k l), swap_eq hB (c j l) (c i k), swap_eq hB (c j l) (c j k),
    swap_eq hB (c j l) (c i l), swap_eq hB (c i k) (c k l), swap_eq hB (c j l) (c k l),
    swap_eq hB (c j k) (c k l)]
  abel

/-- **The five-term relation**, for arbitrary points. -/
theorem five_quad (hB : ∀ v, B v v = 0) (i j k l m : P) :
    FlagTetrahedron.Five (quad B c) i j k l m := by
  simp only [FlagTetrahedron.Five, quad_eq_sum hB]
  abel

variable (hc : ∀ a b, c a b = c b a)
include hc

theorem quad_swap_first (hB : ∀ v, B v v = 0) (i j k l : P) :
    quad B c j i k l = -quad B c i j k l := by
  unfold quad
  rw [hc j i]
  have e1 : c j l + c i k - c j k - c i l = -(c i l + c j k - c i k - c j l) := by abel
  have e2 : -(c i j + c k l - c j k - c i l) =
      -(c i j + c k l - c i k - c j l) + (c i l + c j k - c i k - c j l) := by abel
  rw [e1, e2, map_neg, AddMonoidHom.neg_apply, map_add, hB, add_zero]

theorem quad_swap_second (hB : ∀ v, B v v = 0) (i j k l : P) :
    quad B c i k j l = -quad B c i j k l := by
  unfold quad
  rw [hc k j]
  have e1 : c i l + c j k - c i j - c k l =
      (c i l + c j k - c i k - c j l) + -(c i j + c k l - c i k - c j l) := by abel
  have e2 : -(c i k + c j l - c i j - c k l) = -(-(c i j + c k l - c i k - c j l)) := by abel
  rw [e1, e2, map_neg, map_add, AddMonoidHom.add_apply, hB, add_zero]

theorem quad_swap_third (hB : ∀ v, B v v = 0) (i j k l : P) :
    quad B c i j l k = -quad B c i j k l := by
  unfold quad
  rw [hc l k]
  have e1 : c i k + c j l - c i l - c j k = -(c i l + c j k - c i k - c j l) := by abel
  have e2 : -(c i j + c k l - c i l - c j k) =
      -(c i j + c k l - c i k - c j l) + (c i l + c j k - c i k - c j l) := by abel
  rw [e1, e2, map_neg, AddMonoidHom.neg_apply, map_add, hB, add_zero]

omit hc in
/-- **Independence of the scale.** -/
theorem quad_congr {Q : Type*} {c' : Q → Q → V} {i j k l : P} {i' j' k' l' : Q} {a b d e : V}
    (h01 : c' i' j' = c i j + a + b) (h02 : c' i' k' = c i k + a + d) (h03 : c' i' l' = c i l + a + e)
    (h12 : c' j' k' = c j k + b + d) (h13 : c' j' l' = c j l + b + e)
    (h23 : c' k' l' = c k l + d + e) : quad B c' i' j' k' l' = quad B c i j k l := by
  unfold quad
  rw [h01, h02, h03, h12, h13, h23]
  congr 2 <;> abel

/-- The terms of a face are alternating. -/
theorem faceTerm_swap_first (hB : ∀ v, B v v = 0) {V' : Fin 4 → P} {E : Fin 4 → Fin 4 → P}
    {F : Fin 4 → P} (hE : ∀ a b, E a b = E b a) (a b d e : Fin 4) :
    FlagTetrahedron.faceTerm (quad B c) V' E F b a d e =
      -FlagTetrahedron.faceTerm (quad B c) V' E F a b d e := by
  unfold FlagTetrahedron.faceTerm
  rw [quad_swap_first hc hB (V' a) (V' b) (V' d), quad_swap_first hc hB (V' a) (V' b) (E b a), hE b a]
  abel

theorem faceTerm_swap_second (hB : ∀ v, B v v = 0) {V' : Fin 4 → P} {E : Fin 4 → Fin 4 → P}
    {F : Fin 4 → P} (hE : ∀ a b, E a b = E b a) (a b d e : Fin 4) :
    FlagTetrahedron.faceTerm (quad B c) V' E F a d b e =
      -FlagTetrahedron.faceTerm (quad B c) V' E F a b d e := by
  unfold FlagTetrahedron.faceTerm
  rw [quad_swap_second hc hB (V' a) (V' b) (V' d), quad_swap_first hc hB (V' b) (V' d) (E d b), hE d b]
  abel

end MathlibExt.AlternatingQuad
