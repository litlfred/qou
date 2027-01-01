import Mathlib.Algebra.Ring.Units
import Mathlib.Algebra.Group.TypeTags.Basic
import Mathlib.Tactic

/-!
# Five-term relations behind the open trace of `σ₀ⁿ σ₁⁻¹`

`R` is a commutative ring and every argument is a unit `z` whose complement `1 - z` is also a unit. `IsDilog L`: `L`
satisfies the five-term, inversion and reflection relations, like the class `6[z]` in the pre-Bloch group or the
Bloch-Wigner function. `core` is the identity that the trace needs, from nine five-term relations. The list of relations
was found by a computer search; the proof below checks it.
-/

set_option autoImplicit false

namespace BraidKnotOctonion.OpenBraidTrace

variable {R G : Type*} [CommRing R] [AddCommGroup G]

/-- A dilogarithm function on the units `z` with `1 - z` a unit. -/
structure IsDilog (L : Rˣ → G) : Prop where
  five : ∀ x y x1 y1 m : Rˣ, 1 - (x : R) = x1 → 1 - (y : R) = y1 → 1 - ((y / x : Rˣ) : R) = m →
    L x - L y + L (y / x) - L (y / x * (x1 / y1)) + L (x1 / y1) = 0
  inv : ∀ z w : Rˣ, 1 - (z : R) = w → L z⁻¹ = -L z
  co : ∀ z w : Rˣ, 1 - (z : R) = w → L w = -L z

/-- Equality of two signed monomials in units. -/
macro "mono" : tactic => `(tactic| (
  simp only [div_eq_mul_inv, mul_inv_rev, inv_inv, inv_one, one_mul, mul_one, neg_mul, mul_neg, inv_neg, neg_neg, neg_sq, neg_inj]
  <;> first
  | rfl
  | (apply Additive.ofMul.injective
     simp only [ofMul_mul, ofMul_inv, ofMul_pow, ofMul_one]
     module)))

variable {L : Rˣ → G}

theorem orb_inv (hL : IsDilog L) {z w X : Rˣ} (r : 1 - (z : R) = w) (h : X = z⁻¹) : L X = -L z := by
  rw [h, hL.inv z w r]

theorem orb_co (hL : IsDilog L) {z w X : Rˣ} (r : 1 - (z : R) = w) (h : X = w) : L X = -L z := by rw [h, hL.co z w r]

theorem co1 {z w : Rˣ} (r : 1 - (z : R) = w) : 1 - (w : R) = z := by rw [← r]; ring

theorem orb_coinv (hL : IsDilog L) {z w X : Rˣ} (r : 1 - (z : R) = w) (h : X = w⁻¹) : L X = L z := by
  rw [orb_inv hL (co1 r) h, orb_co hL r rfl, neg_neg]

theorem inv1 {z w : Rˣ} (r : 1 - (z : R) = w) : 1 - ((z⁻¹ : Rˣ) : R) = (-(w / z) : Rˣ) := by
  rw [Units.val_neg, div_eq_mul_inv, Units.val_mul, ← r]; linear_combination -z.mul_inv

theorem orb_q (hL : IsDilog L) {z w X : Rˣ} (r : 1 - (z : R) = w) (h : X = -(w / z)) : L X = L z := by
  rw [orb_co hL (inv1 r) h, orb_inv hL r rfl, neg_neg]

theorem orb_qinv (hL : IsDilog L) {z w X : Rˣ} (r : 1 - (z : R) = w) (h : X = -(z / w)) : L X = -L z := by
  rw [orb_q hL (co1 r) h, orb_co hL r rfl]

theorem co_id {z w X Y : Rˣ} (r : 1 - (z : R) = w) (h : X = z) (h' : Y = w) : 1 - (X : R) = Y := by rw [h, h', r]

theorem co_inv {z w X Y : Rˣ} (r : 1 - (z : R) = w) (h : X = z⁻¹) (h' : Y = -(w / z)) : 1 - (X : R) = Y := by
  rw [h, h', inv1 r]

theorem co_co {z w X Y : Rˣ} (r : 1 - (z : R) = w) (h : X = w) (h' : Y = z) : 1 - (X : R) = Y := by rw [h, h', co1 r]

theorem co_coinv {z w X Y : Rˣ} (r : 1 - (z : R) = w) (h : X = w⁻¹) (h' : Y = -(z / w)) : 1 - (X : R) = Y :=
  co_inv (co1 r) h h'

theorem co_q {z w X Y : Rˣ} (r : 1 - (z : R) = w) (h : X = -(w / z)) (h' : Y = z⁻¹) : 1 - (X : R) = Y := by
  rw [h, h', ← inv1 r]; ring

theorem co_qinv {z w X Y : Rˣ} (r : 1 - (z : R) = w) (h : X = -(z / w)) (h' : Y = w⁻¹) : 1 - (X : R) = Y :=
  co_q (co1 r) h h'

theorem five (hL : IsDilog L) {x y x1 y1 m3 m31 m4 m5 : Rˣ} (hx : 1 - (x : R) = x1) (hy : 1 - (y : R) = y1)
    (h3 : 1 - (m3 : R) = m31) (e3 : m3 = y / x) (e5 : m5 = x1 / y1) (e4 : m4 = y / x * (x1 / y1)) :
    L x - L y + L m3 - L m4 + L m5 = 0 := by
  rw [e3] at h3
  rw [e3, e4, e5]
  exact hL.five x y x1 y1 m31 hx hy h3

set_option maxHeartbeats 2000000 in
/-- The identity of the trace class, from nine five-term relations. Each `r` is one orbit `1 - z = w`. -/
theorem core (hL : IsDilog L) {S g t e f p P t1 : Rˣ}
    (r2 : 1 - (((-((S) / (t ^ 2 * e * f ^ 2))) : Rˣ) : R) = ((((e)) : Rˣ) : R))
    (r3 : 1 - ((((S) / (t * e * f * t1)) : Rˣ) : R) = ((((S * g * t) / (p)) : Rˣ) : R))
    (r6 : 1 - (((-((S) / (t ^ 2 * e * f))) : Rˣ) : R) = (((-((g))) : Rˣ) : R))
    (r7 : 1 - (((-((1) / (g * t * e * f * t1))) : Rˣ) : R) = ((((S * t) / (g * p)) : Rˣ) : R))
    (r9 : 1 - (((-((1) / (S * g * e * f * t1))) : Rˣ) : R) = (((-((t) / (g * p))) : Rˣ) : R))
    (r13 : 1 - ((((p) / (S * e * f * t1)) : Rˣ) : R) = (((-((p) / (t))) : Rˣ) : R))
    (r19 : 1 - ((((1) / (e * f)) : Rˣ) : R) = ((((1) / (g)) : Rˣ) : R))
    (r21 : 1 - (((-((S) / (t ^ 2 * f))) : Rˣ) : R) = (((-((e) / (g))) : Rˣ) : R))
    (r23 : 1 - ((((1) / (f)) : Rˣ) : R) = ((((g * e)) : Rˣ) : R))
    (r34 : 1 - (((-((1) / (g * t))) : Rˣ) : R) = ((((S * t1) / (p)) : Rˣ) : R))
    (r35 : 1 - ((((g * t1)) : Rˣ) : R) = (((-((g * t) / (S))) : Rˣ) : R))
    (r37 : 1 - (((-((S * g * t1))) : Rˣ) : R) = (((-((t))) : Rˣ) : R))
    (r39 : 1 - (((-((g * P) / (S))) : Rˣ) : R) = (((-((p) / (S ^ 2))) : Rˣ) : R))
    (r40 : 1 - (((-((t) / (P))) : Rˣ) : R) = ((((S * p) / (t * P)) : Rˣ) : R))
    (r41 : 1 - ((((P)) : Rˣ) : R) = ((((p)) : Rˣ) : R))
    (r42 : 1 - (((-((S * t ^ 2) / (p ^ 2))) : Rˣ) : R) = ((((P) / (e * f * p * t1)) : Rˣ) : R))
    (r43 : 1 - (((-((S * t) / (p))) : Rˣ) : R) = (((-((S) / (g * t ^ 2 * e * f * t1))) : Rˣ) : R))
    (r44 : 1 - (((-((S ^ 2 * t1) / (p))) : Rˣ) : R) = ((((S) / (t)) : Rˣ) : R))
    (r47 : 1 - ((((t1)) : Rˣ) : R) = ((((t)) : Rˣ) : R))
    (r54 : 1 - (((-((1) / (e * f * t1))) : Rˣ) : R) = (((-((g * t) / (p))) : Rˣ) : R))
    (r61 : 1 - (((-((g * t * t1) / (p))) : Rˣ) : R) = (((-((t) / (S))) : Rˣ) : R))
    (r62 : 1 - (((-((g * t * P) / (p))) : Rˣ) : R) = (((-((S * t ^ 2) / (p))) : Rˣ) : R))
    (r63 : 1 - (((-((g * t * P * t1) / (p))) : Rˣ) : R) = ((((t ^ 2) / (S)) : Rˣ) : R)) :
    (-2 : ℤ) • L ((P)) + (-2 : ℤ) • L (-((t) / (P))) + (2 : ℤ) • L (-((g * P) / (S))) + (2 : ℤ) • L (-((g * t * P) / (p))) + (2 : ℤ) • L ((1) / (f)) + (2 : ℤ) • L (-((S) / (t ^ 2 * f))) + (-2 : ℤ) • L (-((S) / (t ^ 2 * e * f ^ 2))) = 0 := by
  have k0 := five hL (x := (-((t ^ 2 * e * f ^ 2) / (S)))) (y := (-((t ^ 2 * e * f) / (S)))) (x1 := ((t ^ 2 * e ^ 2 * f ^ 2) / (S))) (y1 := (-((g * t ^ 2 * e * f) / (S))))
    (m3 := ((1) / (f))) (m31 := ((g * e))) (m4 := (-((e) / (g)))) (m5 := (-((e * f) / (g))))
    (co_inv r2 (by mono) (by mono))
    (co_inv r6 (by mono) (by mono))
    (co_id r23 (by mono) (by mono))
    (by mono) (by mono) (by mono)
  have l00 : L (-((t ^ 2 * e * f ^ 2) / (S))) = -L (-((S) / (t ^ 2 * e * f ^ 2))) :=
    orb_inv hL r2 (by mono)
  have l01 : L (-((t ^ 2 * e * f) / (S))) = -L (-((S) / (t ^ 2 * e * f))) :=
    orb_inv hL r6 (by mono)
  have l03 : L (-((e) / (g))) = -L (-((S) / (t ^ 2 * f))) :=
    orb_co hL r21 (by mono)
  have l04 : L (-((e * f) / (g))) = L ((1) / (e * f)) :=
    orb_q hL r19 (by mono)
  rw [l00, l01, l03, l04] at k0
  have k1 := five hL (x := (-((g * t ^ 2 * e * f * t1) / (p)))) (y := (-((g * t ^ 2 * e * f) / (S)))) (x1 := ((t * e * f * t1) / (S))) (y1 := (-((t ^ 2 * e * f) / (S))))
    (m3 := ((p) / (S * t1))) (m31 := ((p) / (S * g * t * t1))) (m4 := (-((p) / (S * t)))) (m5 := (-((t1) / (t))))
    (co_q r3 (by mono) (by mono))
    (co_q r6 (by mono) (by mono))
    (co_coinv r34 (by mono) (by mono))
    (by mono) (by mono) (by mono)
  have l10 : L (-((g * t ^ 2 * e * f * t1) / (p))) = L ((S) / (t * e * f * t1)) :=
    orb_q hL r3 (by mono)
  have l11 : L (-((g * t ^ 2 * e * f) / (S))) = L (-((S) / (t ^ 2 * e * f))) :=
    orb_q hL r6 (by mono)
  have l12 : L ((p) / (S * t1)) = L (-((1) / (g * t))) :=
    orb_coinv hL r34 (by mono)
  have l13 : L (-((p) / (S * t))) = -L (-((S * t) / (p))) :=
    orb_inv hL r43 (by mono)
  have l14 : L (-((t1) / (t))) = -L ((t1)) :=
    orb_qinv hL r47 (by mono)
  rw [l10, l11, l12, l13, l14] at k1
  have k2 := five hL (x := (-((g * t ^ 2 * e * f * t1) / (p)))) (y := (-((S * g * e * f * t1)))) (x1 := ((t * e * f * t1) / (S))) (y1 := (-((S * t * e * f * t1) / (p))))
    (m3 := ((S * p) / (t ^ 2))) (m31 := (-((P) / (t)))) (m4 := (-((p ^ 2) / (S * t ^ 2)))) (m5 := (-((p) / (S ^ 2))))
    (co_q r3 (by mono) (by mono))
    (co_inv r9 (by mono) (by mono))
    (co_q r40 (by mono) (by mono))
    (by mono) (by mono) (by mono)
  have l20 : L (-((g * t ^ 2 * e * f * t1) / (p))) = L ((S) / (t * e * f * t1)) :=
    orb_q hL r3 (by mono)
  have l21 : L (-((S * g * e * f * t1))) = -L (-((1) / (S * g * e * f * t1))) :=
    orb_inv hL r9 (by mono)
  have l22 : L ((S * p) / (t ^ 2)) = L (-((t) / (P))) :=
    orb_q hL r40 (by mono)
  have l23 : L (-((p ^ 2) / (S * t ^ 2))) = -L (-((S * t ^ 2) / (p ^ 2))) :=
    orb_inv hL r42 (by mono)
  have l24 : L (-((p) / (S ^ 2))) = -L (-((g * P) / (S))) :=
    orb_co hL r39 (by mono)
  rw [l20, l21, l22, l23, l24] at k2
  have k3 := five hL (x := (-((g * t ^ 2 * e * f) / (S)))) (y := (-((g * t * e * f * t1)))) (x1 := (-((t ^ 2 * e * f) / (S)))) (y1 := ((S * t ^ 2 * e * f * t1) / (p)))
    (m3 := ((S * t1) / (t))) (m31 := (-((S) / (g * t)))) (m4 := (-((p) / (S * t)))) (m5 := (-((p) / (S ^ 2 * t1))))
    (co_q r6 (by mono) (by mono))
    (co_inv r7 (by mono) (by mono))
    (co_qinv r35 (by mono) (by mono))
    (by mono) (by mono) (by mono)
  have l30 : L (-((g * t ^ 2 * e * f) / (S))) = L (-((S) / (t ^ 2 * e * f))) :=
    orb_q hL r6 (by mono)
  have l31 : L (-((g * t * e * f * t1))) = -L (-((1) / (g * t * e * f * t1))) :=
    orb_inv hL r7 (by mono)
  have l32 : L ((S * t1) / (t)) = -L ((g * t1)) :=
    orb_qinv hL r35 (by mono)
  have l33 : L (-((p) / (S * t))) = -L (-((S * t) / (p))) :=
    orb_inv hL r43 (by mono)
  have l34 : L (-((p) / (S ^ 2 * t1))) = -L (-((S ^ 2 * t1) / (p))) :=
    orb_inv hL r44 (by mono)
  rw [l30, l31, l32, l33, l34] at k3
  have k4 := five hL (x := (-((g * t * e * f * t1)))) (y := ((p))) (x1 := ((S * t ^ 2 * e * f * t1) / (p))) (y1 := ((P)))
    (m3 := (-((p) / (g * t * e * f * t1)))) (m31 := (-((p) / (g * t)))) (m4 := (-((S * t) / (g * P)))) (m5 := ((S * t ^ 2 * e * f * t1) / (p * P)))
    (co_inv r7 (by mono) (by mono))
    (co_co r41 (by mono) (by mono))
    (co_qinv r54 (by mono) (by mono))
    (by mono) (by mono) (by mono)
  have l40 : L (-((g * t * e * f * t1))) = -L (-((1) / (g * t * e * f * t1))) :=
    orb_inv hL r7 (by mono)
  have l41 : L ((p)) = -L ((P)) :=
    orb_co hL r41 (by mono)
  have l42 : L (-((p) / (g * t * e * f * t1))) = -L (-((1) / (e * f * t1))) :=
    orb_qinv hL r54 (by mono)
  have l43 : L (-((S * t) / (g * P))) = L (-((g * t * P) / (p))) :=
    orb_q hL r62 (by mono)
  have l44 : L ((S * t ^ 2 * e * f * t1) / (p * P)) = -L (-((S * t ^ 2) / (p ^ 2))) :=
    orb_qinv hL r42 (by mono)
  rw [l40, l41, l42, l43, l44] at k4
  have k5 := five hL (x := (-((S * g * e * f * t1)))) (y := ((S * e * f * t1) / (t))) (x1 := (-((S * t * e * f * t1) / (p)))) (y1 := ((S * e * f * t1) / (p)))
    (m3 := (-((1) / (g * t)))) (m31 := ((S * t1) / (p))) (m4 := ((1) / (g))) (m5 := (-((t))))
    (co_inv r9 (by mono) (by mono))
    (co_q r13 (by mono) (by mono))
    (co_id r34 (by mono) (by mono))
    (by mono) (by mono) (by mono)
  have l50 : L (-((S * g * e * f * t1))) = -L (-((1) / (S * g * e * f * t1))) :=
    orb_inv hL r9 (by mono)
  have l51 : L ((S * e * f * t1) / (t)) = L ((p) / (S * e * f * t1)) :=
    orb_q hL r13 (by mono)
  have l53 : L ((1) / (g)) = -L ((1) / (e * f)) :=
    orb_co hL r19 (by mono)
  have l54 : L (-((t))) = -L (-((S * g * t1))) :=
    orb_co hL r37 (by mono)
  rw [l50, l51, l53, l54] at k5
  have k6 := five hL (x := ((S * e * f * t1) / (p))) (y := (-((e * f) / (g)))) (x1 := ((S * e * f * t1) / (t))) (y1 := ((e * f)))
    (m3 := (-((p) / (S * g * t1)))) (m31 := (-((p) / (g * t * t1)))) (m4 := (-((p) / (g * t)))) (m5 := ((S * t1) / (t)))
    (co_inv r13 (by mono) (by mono))
    (co_q r19 (by mono) (by mono))
    (co_q r61 (by mono) (by mono))
    (by mono) (by mono) (by mono)
  have l60 : L ((S * e * f * t1) / (p)) = -L ((p) / (S * e * f * t1)) :=
    orb_inv hL r13 (by mono)
  have l61 : L (-((e * f) / (g))) = L ((1) / (e * f)) :=
    orb_q hL r19 (by mono)
  have l62 : L (-((p) / (S * g * t1))) = L (-((g * t * t1) / (p))) :=
    orb_q hL r61 (by mono)
  have l63 : L (-((p) / (g * t))) = L (-((1) / (e * f * t1))) :=
    orb_coinv hL r54 (by mono)
  have l64 : L ((S * t1) / (t)) = -L ((g * t1)) :=
    orb_qinv hL r35 (by mono)
  rw [l60, l61, l62, l63, l64] at k6
  have k7 := five hL (x := (-((S * g * t1)))) (y := ((S * p) / (t * P))) (x1 := (-((t)))) (y1 := (-((t) / (P))))
    (m3 := (-((p) / (g * t * P * t1)))) (m31 := ((t * p) / (S * g * P * t1))) (m4 := (-((p) / (g * t * t1)))) (m5 := ((P)))
    (co_id r37 (by mono) (by mono))
    (co_co r40 (by mono) (by mono))
    (co_inv r63 (by mono) (by mono))
    (by mono) (by mono) (by mono)
  have l71 : L ((S * p) / (t * P)) = -L (-((t) / (P))) :=
    orb_co hL r40 (by mono)
  have l72 : L (-((p) / (g * t * P * t1))) = -L (-((g * t * P * t1) / (p))) :=
    orb_inv hL r63 (by mono)
  have l73 : L (-((p) / (g * t * t1))) = -L (-((g * t * t1) / (p))) :=
    orb_inv hL r61 (by mono)
  rw [l71, l72, l73] at k7
  have k8 := five hL (x := (-((g * P) / (S)))) (y := ((p) / (S * t * t1))) (x1 := (-((p) / (S ^ 2)))) (y1 := (-((p) / (S ^ 2 * t1))))
    (m3 := (-((p) / (g * t * P * t1)))) (m31 := ((t * p) / (S * g * P * t1))) (m4 := (-((p) / (g * t * P)))) (m5 := ((t1)))
    (co_id r39 (by mono) (by mono))
    (co_q r44 (by mono) (by mono))
    (co_inv r63 (by mono) (by mono))
    (by mono) (by mono) (by mono)
  have l81 : L ((p) / (S * t * t1)) = L (-((S ^ 2 * t1) / (p))) :=
    orb_q hL r44 (by mono)
  have l82 : L (-((p) / (g * t * P * t1))) = -L (-((g * t * P * t1) / (p))) :=
    orb_inv hL r63 (by mono)
  have l83 : L (-((p) / (g * t * P))) = -L (-((g * t * P) / (p))) :=
    orb_inv hL r62 (by mono)
  rw [l81, l82, l83] at k8
  linear_combination (norm := module) (2 : ℤ) • k0 + (1 : ℤ) • k1 + (-1 : ℤ) • k2 + (-1 : ℤ) • k3 + (-1 : ℤ) • k4 + (-1 : ℤ) • k5 + (1 : ℤ) • k6 + (-1 : ℤ) • k7 + (1 : ℤ) • k8

end BraidKnotOctonion.OpenBraidTrace
