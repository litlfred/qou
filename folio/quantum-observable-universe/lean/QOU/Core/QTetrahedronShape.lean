import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Tactic

set_option autoImplicit false

/-!
# The shape of the q-tetrahedron, over commutative rings

The q-tetrahedron is the ideal tetrahedron whose shape `z` and conjugate shape `w` have
product `q⁻¹` and satisfy `(1 + q)(z + w) = 2`. Everything here is algebra: `q` is a unit
of a commutative ring (its inverse is the variable `qi`), and conjugation enters only as the
second root `w`.

* `QShapePair`: the pair of conjugate shapes.
* `QShapePair.quadratic`, `QShapePair.one_sub_norm`: the quadratic of the shape and the norm
  of `1 - z`.
* `QShapePair.mirror`: replacing `q` by `q⁻¹` replaces `z` by `q z`, the inverse of the
  conjugate shape, which is the shape of the mirror image.
* `EdgeParam`: the three edge parameters `z`, `1/(1 - z)`, `(z - 1)/z`, written without
  division.
* `eq_one_of_edge_equation`: if two q-tetrahedra of either hand, in any of the 36
  placements, satisfy the edge equation of the figure-eight knot, then `q = 1`.
-/

namespace QOU.Core.QTetrahedronShape

/-- The shape `z` of the q-tetrahedron and its conjugate `w`; `qi` is the inverse of `q`. -/
structure QShapePair {R : Type*} [CommRing R] (q qi z w : R) : Prop where
  unit : q * qi = 1
  norm : z * w = qi
  trace : (1 + q) * (z + w) = 2

/-- `p` is one of the three edge parameters `z`, `1/(1 - z)`, `(z - 1)/z` of the shape `z`,
indexed by `Fin 3` in this order. -/
def EdgeParam {R : Type*} [CommRing R] (z : R) (k : Fin 3) (p : R) : Prop :=
  match k with
  | 0 => p = z
  | 1 => p * (1 - z) = 1
  | 2 => p * z = z - 1

section Ring

variable {R : Type*} [CommRing R] {q qi z w : R}

/-- Conjugation exchanges the two shapes. -/
theorem QShapePair.symm (h : QShapePair q qi z w) : QShapePair q qi w z :=
  ⟨h.unit, by rw [mul_comm]; exact h.norm, by rw [add_comm w z]; exact h.trace⟩

/-- The quadratic of the q-tetrahedron: `(1 + q) z² - 2 z + (1 + q⁻¹) = 0`. -/
theorem QShapePair.quadratic (h : QShapePair q qi z w) :
    (1 + q) * z ^ 2 - 2 * z + (1 + qi) = 0 := by
  linear_combination z * h.trace - (1 + q) * h.norm - h.unit

/-- The norm of `1 - z`: `q (1 + q) (1 - z)(1 - w) = q² + 1`. -/
theorem QShapePair.one_sub_norm (h : QShapePair q qi z w) :
    q * (1 + q) * ((1 - z) * (1 - w)) = q ^ 2 + 1 := by
  linear_combination q * (1 + q) * h.norm - q * h.trace + (1 + q) * h.unit

/-- **Mirror image.** Replacing `q` by its inverse replaces the shape `z` by `q z`. -/
theorem QShapePair.mirror (h : QShapePair q qi z w) :
    QShapePair qi q (q * z) (q * w) where
  unit := by rw [mul_comm]; exact h.unit
  norm := by linear_combination q ^ 2 * h.norm + q * h.unit
  trace := by linear_combination h.trace + (z + w) * h.unit

/-- The mirror shape `q z` is the inverse of the conjugate shape `w`. -/
theorem QShapePair.mirror_mul_conj (h : QShapePair q qi z w) : (q * z) * w = 1 := by
  linear_combination q * h.norm + h.unit

/-- The mirror image exchanges the second and third edge parameters and inverts them after
conjugation: if `p` is the parameter `1/(1 - w)` of the conjugate shape, then the third
parameter `(z' - 1)/z'` of the mirror shape `z' = q z` is the inverse of `p`. -/
theorem QShapePair.mirror_param_two (h : QShapePair q qi z w) {p r : R}
    (hp : EdgeParam w 1 p) (hr : EdgeParam (q * z) 2 r) : r * p = 1 := by
  have h1 : (q * z) * w = 1 := h.mirror_mul_conj
  change p * (1 - w) = 1 at hp
  change r * (q * z) = q * z - 1 at hr
  linear_combination (-(r * p)) * h1 + p * w * hr + p * h1 + hp

/-- The companion of `mirror_param_two`: the second parameter `1/(1 - z')` of the mirror shape
is the inverse of the third parameter `(w - 1)/w` of the conjugate shape. -/
theorem QShapePair.mirror_param_one (h : QShapePair q qi z w) {p r : R}
    (hp : EdgeParam w 2 p) (hr : EdgeParam (q * z) 1 r) : r * p = 1 := by
  have h1 : (q * z) * w = 1 := h.mirror_mul_conj
  change p * w = w - 1 at hp
  change r * (1 - q * z) = 1 at hr
  linear_combination (-(r * p)) * h1 + r * (q * z) * hp + r * h1 + hr

/-- Norm of `p (1 - p)` for the first edge parameter. -/
theorem QShapePair.edgeNorm_zero (h : QShapePair q qi z w) {p r : R}
    (hp : EdgeParam z 0 p) (hr : EdgeParam w 0 r) :
    q ^ 2 * (1 + q) * (p * (1 - p) * (r * (1 - r))) = q ^ 2 + 1 := by
  change p = z at hp
  change r = w at hr
  subst hp hr
  linear_combination q * (p * r) * h.one_sub_norm + (q ^ 2 + 1) * q * h.norm
    + (q ^ 2 + 1) * h.unit

/-- Norm of `p (1 - p)` for the second edge parameter. -/
theorem QShapePair.edgeNorm_one (h : QShapePair q qi z w) {p r : R}
    (hp : EdgeParam z 1 p) (hr : EdgeParam w 1 r) :
    (q ^ 2 + 1) ^ 2 * (p * (1 - p) * (r * (1 - r))) = q * (1 + q) ^ 2 := by
  change p * (1 - z) = 1 at hp
  change r * (1 - w) = 1 at hr
  have a : p * (1 - p) * (1 - z) ^ 2 = -z := by
    linear_combination ((1 - z) - p * (1 - z) - 1) * hp
  have b : r * (1 - r) * (1 - w) ^ 2 = -w := by
    linear_combination ((1 - w) - r * (1 - w) - 1) * hr
  have c : (p * (1 - p) * (r * (1 - r))) * ((1 - z) * (1 - w)) ^ 2 = qi := by
    calc _ = (p * (1 - p) * (1 - z) ^ 2) * (r * (1 - r) * (1 - w) ^ 2) := by ring
      _ = qi := by rw [a, b, neg_mul_neg, h.norm]
  calc (q ^ 2 + 1) ^ 2 * (p * (1 - p) * (r * (1 - r)))
      = (q * (1 + q)) ^ 2 * ((p * (1 - p) * (r * (1 - r))) * ((1 - z) * (1 - w)) ^ 2) := by
        rw [← h.one_sub_norm]; ring
    _ = q * (1 + q) ^ 2 := by rw [c]; linear_combination q * (1 + q) ^ 2 * h.unit

/-- Norm of `p (1 - p)` for the third edge parameter. -/
theorem QShapePair.edgeNorm_two (h : QShapePair q qi z w) {p r : R}
    (hp : EdgeParam z 2 p) (hr : EdgeParam w 2 r) :
    (1 + q) * (p * (1 - p) * (r * (1 - r))) = q * (q ^ 2 + 1) := by
  change p * z = z - 1 at hp
  change r * w = w - 1 at hr
  have u : q * (z * w) = 1 := by rw [h.norm, h.unit]
  have a : p * (1 - p) * z ^ 2 = z - 1 := by
    linear_combination (z - p * z - (z - 1)) * hp
  have b : r * (1 - r) * w ^ 2 = w - 1 := by
    linear_combination (w - r * w - (w - 1)) * hr
  have c : (p * (1 - p) * (r * (1 - r))) = q ^ 2 * ((1 - z) * (1 - w)) := by
    calc _ = (p * (1 - p) * (r * (1 - r))) * (q * (z * w)) ^ 2 := by rw [u]; ring
      _ = q ^ 2 * ((p * (1 - p) * z ^ 2) * (r * (1 - r) * w ^ 2)) := by ring
      _ = _ := by rw [a, b]; ring
  rw [c]
  linear_combination q * h.one_sub_norm

/-- The denominator of the norm of `p (1 - p)` for the edge parameter of index `k`. -/
def normDen (q : R) (k : Fin 3) : R :=
  match k with
  | 0 => q ^ 2 * (1 + q)
  | 1 => (q ^ 2 + 1) ^ 2
  | 2 => 1 + q

/-- The numerator of the norm of `p (1 - p)` for the edge parameter of index `k`. -/
def normNum (q : R) (k : Fin 3) : R :=
  match k with
  | 0 => q ^ 2 + 1
  | 1 => q * (1 + q) ^ 2
  | 2 => q * (q ^ 2 + 1)

/-- The norm of `p (1 - p)`, for the q-tetrahedron. -/
theorem QShapePair.normDen_mul (h : QShapePair q qi z w) (k : Fin 3) {p r : R}
    (hp : EdgeParam z k p) (hr : EdgeParam w k r) :
    normDen q k * (p * (1 - p) * (r * (1 - r))) = normNum q k := by
  fin_cases k
  · exact h.edgeNorm_zero hp hr
  · exact h.edgeNorm_one hp hr
  · exact h.edgeNorm_two hp hr

/-- The norm of `p (1 - p)`, for the mirror image: the first and third norms are exchanged. -/
theorem QShapePair.normDen_mul_mirror (h : QShapePair qi q z w) (k : Fin 3) {p r : R}
    (hp : EdgeParam z k p) (hr : EdgeParam w k r) :
    normDen q (Fin.rev k) * (p * (1 - p) * (r * (1 - r))) = normNum q (Fin.rev k) := by
  have u := h.unit
  fin_cases k
  · have e := h.edgeNorm_zero hp hr
    change (1 + q) * _ = q * (q ^ 2 + 1)
    generalize p * (1 - p) * (r * (1 - r)) = N at e ⊢
    linear_combination q ^ 3 * e + (q * (qi * q + 1)
      - N * ((qi * q) ^ 2 + qi * q + 1 + q * (qi * q + 1))) * u
  · have e := h.edgeNorm_one hp hr
    change (q ^ 2 + 1) ^ 2 * _ = q * (1 + q) ^ 2
    generalize p * (1 - p) * (r * (1 - r)) = N at e ⊢
    linear_combination q ^ 4 * e
      + (q * (q ^ 2 + 2 * q * (1 + qi * q) + 1 + qi * q + (qi * q) ^ 2)
        - N * (1 + qi * q) * (1 + (qi * q) ^ 2 + 2 * q ^ 2)) * u
  · have e := h.edgeNorm_two hp hr
    change q ^ 2 * (1 + q) * _ = q ^ 2 + 1
    generalize p * (1 - p) * (r * (1 - r)) = N at e ⊢
    linear_combination q ^ 3 * e + (1 + qi * q + (qi * q) ^ 2 + q ^ 2 - N * q ^ 2) * u

theorem map_normDen {S : Type*} [CommRing S] (f : R →+* S) (q : R) (k : Fin 3) :
    f (normDen q k) = normDen (f q) k := by
  fin_cases k <;> simp [normDen]

theorem map_normNum {S : Type*} [CommRing S] (f : R →+* S) (q : R) (k : Fin 3) :
    f (normNum q k) = normNum (f q) k := by
  fin_cases k <;> simp [normNum]

end Ring

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- A product of two of the three norms is one only at `q = 1`. Each case is `q - 1`, once or
twice, times a positive polynomial. -/
theorem eq_one_of_norms {q : R} (hq : 0 < q) (j k : Fin 3)
    (h : normDen q j * normDen q k = normNum q j * normNum q k) : q = 1 := by
  have one : ∀ c : R, 0 < c → (q - 1) * c = 0 → q = 1 := fun c hc e =>
    sub_eq_zero.mp ((mul_eq_zero.mp e).resolve_right hc.ne')
  have two : ∀ c : R, 0 < c → (q - 1) ^ 2 * c = 0 → q = 1 := fun c hc e =>
    sub_eq_zero.mp (pow_eq_zero_iff two_ne_zero |>.mp ((mul_eq_zero.mp e).resolve_right hc.ne'))
  have c00 := one ((q ^ 2 + q + 1) * (q ^ 3 + 2 * q ^ 2 + 1)) (by positivity)
  have c01 := one ((q ^ 2 + q + 1) * (q * (1 + q) * (q ^ 2 + 1))) (by positivity)
  have c02 := two ((q ^ 2 + q + 1) * q) (by positivity)
  have c11 := two ((q ^ 2 + q + 1) * ((q ^ 2 + 1) ^ 2 + q * (1 + q) ^ 2)) (by positivity)
  have c12 := one ((q ^ 2 + q + 1) * ((q ^ 2 + 1) * (1 + q))) (by positivity)
  have c22 := one ((q ^ 2 + q + 1) * (1 + 2 * q + q ^ 3)) (by positivity)
  fin_cases j <;> fin_cases k <;> simp only [normDen, normNum] at h
  · exact c00 (by linear_combination h)
  · exact c01 (by linear_combination h)
  · exact c02 (by linear_combination -h)
  · exact c01 (by linear_combination h)
  · exact c11 (by linear_combination h)
  · exact c12 (by linear_combination -h)
  · exact c02 (by linear_combination -h)
  · exact c12 (by linear_combination -h)
  · exact c22 (by linear_combination -h)

/-- **Two q-tetrahedra close up in the figure-eight complement only at `q = 1`.**
Let `q > 0` be an invertible element of an ordered commutative ring `R`, and work in a
commutative `R`-algebra `S` that contains `R`. Take two q-tetrahedra, each of either hand
(parameter `q` or its inverse `qi`) and each placed with any of its three edge parameters in the
first position. If the parameters `p₀, p₁` satisfy the edge equation
`p₀ p₁ (1 - p₀)(1 - p₁) = 1` of the figure-eight knot, and so do their conjugates `r₀, r₁`,
then `q = 1`. -/
theorem eq_one_of_edge_equation {S : Type*} [CommRing S] [Algebra R S] [FaithfulSMul R S]
    {q qi : R} (hq : 0 < q) {z₀ w₀ z₁ w₁ p₀ r₀ p₁ r₁ : S} {j k : Fin 3}
    (s₀ : QShapePair (algebraMap R S q) (algebraMap R S qi) z₀ w₀ ∨
      QShapePair (algebraMap R S qi) (algebraMap R S q) z₀ w₀)
    (s₁ : QShapePair (algebraMap R S q) (algebraMap R S qi) z₁ w₁ ∨
      QShapePair (algebraMap R S qi) (algebraMap R S q) z₁ w₁)
    (hp₀ : EdgeParam z₀ j p₀) (hr₀ : EdgeParam w₀ j r₀)
    (hp₁ : EdgeParam z₁ k p₁) (hr₁ : EdgeParam w₁ k r₁)
    (e : p₀ * p₁ * (1 - p₀) * (1 - p₁) = 1) (e' : r₀ * r₁ * (1 - r₀) * (1 - r₁) = 1) :
    q = 1 := by
  have hand : ∀ {z w p r : S} {i : Fin 3},
      (QShapePair (algebraMap R S q) (algebraMap R S qi) z w ∨
        QShapePair (algebraMap R S qi) (algebraMap R S q) z w) →
      EdgeParam z i p → EdgeParam w i r →
      ∃ i', algebraMap R S (normDen q i') * (p * (1 - p) * (r * (1 - r)))
        = algebraMap R S (normNum q i') := by
    rintro z w p r i (s | s) hp hr
    · exact ⟨i, by rw [map_normDen, map_normNum]; exact s.normDen_mul i hp hr⟩
    · exact ⟨Fin.rev i, by rw [map_normDen, map_normNum]; exact s.normDen_mul_mirror i hp hr⟩
  obtain ⟨j', n₀⟩ := hand s₀ hp₀ hr₀
  obtain ⟨k', n₁⟩ := hand s₁ hp₁ hr₁
  refine eq_one_of_norms hq j' k' (FaithfulSMul.algebraMap_injective R S ?_)
  rw [map_mul, map_mul, ← n₀, ← n₁]
  have m : (p₀ * (1 - p₀) * (r₀ * (1 - r₀))) * (p₁ * (1 - p₁) * (r₁ * (1 - r₁))) = 1 := by
    calc _ = (p₀ * p₁ * (1 - p₀) * (1 - p₁)) * (r₀ * r₁ * (1 - r₀) * (1 - r₁)) := by ring
      _ = 1 := by rw [e, e', one_mul]
  linear_combination
    -(algebraMap R S (normDen q j') * algebraMap R S (normDen q k')) * m

end Ordered

end QOU.Core.QTetrahedronShape
