import Mathlib.Algebra.Order.Field.Basic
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

end Ring

section Ordered

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The norm of `p (1 - p)` for the edge parameter of index `k`, as a function of `q`. -/
def edgeNorm (q : K) (k : Fin 3) : K :=
  match k with
  | 0 => (q ^ 2 + 1) / (q ^ 2 * (1 + q))
  | 1 => q * (1 + q) ^ 2 / (q ^ 2 + 1) ^ 2
  | 2 => q * (q ^ 2 + 1) / (1 + q)

theorem edgeNorm_pos {q : K} (hq : 0 < q) (k : Fin 3) : 0 < edgeNorm q k := by
  fin_cases k <;> simp only [edgeNorm] <;> positivity

/-- The three norms multiply to one. -/
theorem edgeNorm_mul {q : K} (hq : 0 < q) :
    edgeNorm q 0 * edgeNorm q 1 * edgeNorm q 2 = 1 := by
  have h1 : (1 + q) ≠ 0 := by positivity
  have h2 : q ^ 2 + 1 ≠ 0 := by positivity
  simp only [edgeNorm]
  field_simp

/-- Each of the three norms is one only at `q = 1`. -/
theorem eq_one_of_edgeNorm_eq_one {q : K} (hq : 0 < q) (k : Fin 3)
    (h : edgeNorm q k = 1) : q = 1 := by
  have h1 : 0 < 1 + q := by positivity
  have h2 : 0 < q ^ 2 + 1 := by positivity
  have h3 : 0 < q ^ 2 + q + 1 := by positivity
  fin_cases k
  · simp only [edgeNorm] at h
    rw [div_eq_one_iff_eq (by positivity)] at h
    have : (q - 1) * (q ^ 2 + q + 1) = 0 := by linear_combination -h
    exact sub_eq_zero.mp ((mul_eq_zero.mp this).resolve_right h3.ne')
  · simp only [edgeNorm] at h
    rw [div_eq_one_iff_eq (by positivity)] at h
    have : (q - 1) ^ 2 * (q ^ 2 + q + 1) = 0 := by linear_combination -h
    exact sub_eq_zero.mp (pow_eq_zero_iff (two_ne_zero) |>.mp
      ((mul_eq_zero.mp this).resolve_right h3.ne'))
  · simp only [edgeNorm] at h
    rw [div_eq_one_iff_eq (by positivity)] at h
    have : (q - 1) * (q ^ 2 + q + 1) = 0 := by linear_combination h
    exact sub_eq_zero.mp ((mul_eq_zero.mp this).resolve_right h3.ne')

/-- A product of two of the norms is one only at `q = 1`. -/
theorem eq_one_of_edgeNorm_mul_eq_one {q : K} (hq : 0 < q) (j k : Fin 3)
    (h : edgeNorm q j * edgeNorm q k = 1) : q = 1 := by
  have hm := edgeNorm_mul hq
  have sq : ∀ i, edgeNorm q i * edgeNorm q i = 1 → q = 1 := fun i hi =>
    eq_one_of_edgeNorm_eq_one hq i (by nlinarith [edgeNorm_pos hq i])
  fin_cases j <;> fin_cases k <;> simp only [Fin.mk_zero, Fin.mk_one, Fin.reduceFinMk] at h
  · exact sq 0 h
  · exact eq_one_of_edgeNorm_eq_one hq 2 (by linear_combination hm - edgeNorm q 2 * h)
  · exact eq_one_of_edgeNorm_eq_one hq 1 (by linear_combination hm - edgeNorm q 1 * h)
  · exact eq_one_of_edgeNorm_eq_one hq 2 (by linear_combination hm - edgeNorm q 2 * h)
  · exact sq 1 h
  · exact eq_one_of_edgeNorm_eq_one hq 0 (by linear_combination hm - edgeNorm q 0 * h)
  · exact eq_one_of_edgeNorm_eq_one hq 1 (by linear_combination hm - edgeNorm q 1 * h)
  · exact eq_one_of_edgeNorm_eq_one hq 0 (by linear_combination hm - edgeNorm q 0 * h)
  · exact sq 2 h

/-- The mirror image exchanges the first and the third norm. -/
theorem edgeNorm_inv {q : K} (hq : 0 < q) (k : Fin 3) :
    edgeNorm q⁻¹ k = edgeNorm q (Fin.rev k) := by
  have h1 : (1 + q) ≠ 0 := by positivity
  have h2 : q ^ 2 + 1 ≠ 0 := by positivity
  have h3 : q ≠ 0 := hq.ne'
  have h4 : 1 + q⁻¹ ≠ 0 := by positivity
  have h5 : q⁻¹ ^ 2 + 1 ≠ 0 := by positivity
  fin_cases k <;> simp [edgeNorm, Fin.rev] <;> field_simp <;> ring

variable {S : Type*} [CommRing S] [Algebra K S]

/-- The norm of `p (1 - p)` is the value `edgeNorm q k`. -/
theorem QShapePair.edgeNorm_eq {q : K} (hq : 0 < q) {z w p r : S}
    (h : QShapePair (algebraMap K S q) (algebraMap K S q⁻¹) z w) (k : Fin 3)
    (hp : EdgeParam z k p) (hr : EdgeParam w k r) :
    p * (1 - p) * (r * (1 - r)) = algebraMap K S (edgeNorm q k) := by
  have key : ∀ {a b : K} {x : S}, a ≠ 0 →
      algebraMap K S a * x = algebraMap K S b → x = algebraMap K S (b / a) := by
    intro a b x ha hx
    calc x = algebraMap K S (a⁻¹ * a) * x := by rw [inv_mul_cancel₀ ha, map_one, one_mul]
      _ = algebraMap K S (b / a) := by rw [map_mul, mul_assoc, hx, ← map_mul, div_eq_inv_mul]
  have h1 : (0 : K) < 1 + q := by positivity
  have h2 : (0 : K) < q ^ 2 + 1 := by positivity
  fin_cases k
  · exact key (by positivity) (by simpa using h.edgeNorm_zero hp hr)
  · exact key (by positivity) (by simpa using h.edgeNorm_one hp hr)
  · exact key (by positivity) (by simpa using h.edgeNorm_two hp hr)

/-- **Two q-tetrahedra close up in the figure-eight complement only at `q = 1`.**
Let `q > 0`, and take two q-tetrahedra, each of either hand (parameter `q` or `q⁻¹`) and each
placed with any of its three edge parameters in the first position. If the parameters
`p₀, p₁` satisfy the edge equation `p₀ p₁ (1 - p₀)(1 - p₁) = 1` of the figure-eight knot, and
so do their conjugates `r₀, r₁`, then `q = 1`. -/
theorem eq_one_of_edge_equation [Nontrivial S] {q q₀ q₁ : K} (hq : 0 < q)
    (h₀ : q₀ = q ∨ q₀ = q⁻¹) (h₁ : q₁ = q ∨ q₁ = q⁻¹)
    {z₀ w₀ z₁ w₁ p₀ r₀ p₁ r₁ : S} {j k : Fin 3}
    (s₀ : QShapePair (algebraMap K S q₀) (algebraMap K S q₀⁻¹) z₀ w₀)
    (s₁ : QShapePair (algebraMap K S q₁) (algebraMap K S q₁⁻¹) z₁ w₁)
    (hp₀ : EdgeParam z₀ j p₀) (hr₀ : EdgeParam w₀ j r₀)
    (hp₁ : EdgeParam z₁ k p₁) (hr₁ : EdgeParam w₁ k r₁)
    (e : p₀ * p₁ * (1 - p₀) * (1 - p₁) = 1) (e' : r₀ * r₁ * (1 - r₀) * (1 - r₁) = 1) :
    q = 1 := by
  have hand : ∀ {t : K}, t = q ∨ t = q⁻¹ → ∀ i, ∃ i', edgeNorm t i = edgeNorm q i' := by
    rintro t (rfl | rfl) i
    · exact ⟨i, rfl⟩
    · exact ⟨Fin.rev i, edgeNorm_inv hq i⟩
  have pos : ∀ {t : K}, t = q ∨ t = q⁻¹ → 0 < t := by
    rintro t (rfl | rfl)
    · exact hq
    · exact inv_pos.mpr hq
  have n₀ := s₀.edgeNorm_eq (pos h₀) j hp₀ hr₀
  have n₁ := s₁.edgeNorm_eq (pos h₁) k hp₁ hr₁
  have m : algebraMap K S (edgeNorm q₀ j * edgeNorm q₁ k) = algebraMap K S 1 := by
    rw [map_mul, ← n₀, ← n₁, map_one]
    calc _ = (p₀ * p₁ * (1 - p₀) * (1 - p₁)) * (r₀ * r₁ * (1 - r₀) * (1 - r₁)) := by ring
      _ = 1 := by rw [e, e', one_mul]
  obtain ⟨j', hj⟩ := hand h₀ j
  obtain ⟨k', hk⟩ := hand h₁ k
  have := (algebraMap K S).injective m
  rw [hj, hk] at this
  exact eq_one_of_edgeNorm_mul_eq_one hq j' k' this

end Ordered

end QOU.Core.QTetrahedronShape
