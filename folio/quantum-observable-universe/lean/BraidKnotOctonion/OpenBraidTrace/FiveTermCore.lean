import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic

/-!
# Five-term relations behind the open trace of `σ₀ⁿ σ₁⁻¹`

`IsDilog L`: `L` satisfies the five-term, inversion and reflection relations, like the class `6[z]` in the pre-Bloch
group or the Bloch-Wigner function. `core` is the identity that the trace needs, from nine five-term relations.
The list of relations was found by a computer search; the proof below checks it.
-/

set_option autoImplicit false

namespace BraidKnotOctonion.OpenBraidTrace

variable {F G : Type*} [Field F] [AddCommGroup G]

/-- A dilogarithm function. -/
structure IsDilog (L : F → G) : Prop where
  five : ∀ x y : F, x ≠ 0 → x ≠ 1 → y ≠ 0 → y ≠ 1 → x ≠ y →
    L x - L y + L (y / x) - L ((1 - x⁻¹) / (1 - y⁻¹)) + L ((1 - x) / (1 - y)) = 0
  inv : ∀ z : F, z ≠ 0 → z ≠ 1 → L z⁻¹ = -L z
  co : ∀ z : F, z ≠ 0 → z ≠ 1 → L (1 - z) = -L z

variable {L : F → G}

theorem ne1 {z w : F} (r : 1 - z = w) (hw : w ≠ 0) : z ≠ 1 := fun h => hw (by rw [← r, h, sub_self])

theorem orb_inv (hL : IsDilog L) {z w X : F} (r : 1 - z = w) (hz : z ≠ 0) (hw : w ≠ 0) (h : X = z⁻¹) :
    L X = -L z := by rw [h, hL.inv z hz (ne1 r hw)]
theorem orb_co (hL : IsDilog L) {z w X : F} (r : 1 - z = w) (hz : z ≠ 0) (hw : w ≠ 0) (h : X = w) :
    L X = -L z := by rw [h, ← r, hL.co z hz (ne1 r hw)]
theorem co1 {z w : F} (r : 1 - z = w) : 1 - w = z := by rw [← r]; ring
theorem orb_coinv (hL : IsDilog L) {z w X : F} (r : 1 - z = w) (hz : z ≠ 0) (hw : w ≠ 0) (h : X = w⁻¹) :
    L X = L z := by rw [orb_inv hL (co1 r) hw hz h, orb_co hL r hz hw rfl, neg_neg]
theorem inv1 {z w : F} (r : 1 - z = w) (hz : z ≠ 0) : 1 - z⁻¹ = -(w / z) := by rw [← r]; field_simp; ring
theorem orb_q (hL : IsDilog L) {z w X : F} (r : 1 - z = w) (hz : z ≠ 0) (hw : w ≠ 0) (h : X = -(w / z)) :
    L X = L z := by
  rw [orb_co hL (inv1 r hz) (inv_ne_zero hz) (neg_ne_zero.2 (div_ne_zero hw hz)) h, orb_inv hL r hz hw rfl, neg_neg]
theorem orb_qinv (hL : IsDilog L) {z w X : F} (r : 1 - z = w) (hz : z ≠ 0) (hw : w ≠ 0) (h : X = -(z / w)) :
    L X = -L z := by
  rw [orb_q hL (co1 r) hw hz h, orb_co hL r hz hw rfl]

theorem co_id {z w X Y : F} (r : 1 - z = w) (_ : z ≠ 0) (_ : w ≠ 0) (h : X = z) (h' : Y = w) : 1 - X = Y := by rw [h, h', r]
theorem co_inv {z w X Y : F} (r : 1 - z = w) (hz : z ≠ 0) (_ : w ≠ 0) (h : X = z⁻¹) (h' : Y = -(w / z)) : 1 - X = Y := by
  rw [h, h', inv1 r hz]
theorem co_co {z w X Y : F} (r : 1 - z = w) (_ : z ≠ 0) (_ : w ≠ 0) (h : X = w) (h' : Y = z) : 1 - X = Y := by rw [h, h', co1 r]
theorem co_coinv {z w X Y : F} (r : 1 - z = w) (hz : z ≠ 0) (hw : w ≠ 0) (h : X = w⁻¹) (h' : Y = -(z / w)) : 1 - X = Y :=
  co_inv (co1 r) hw hz h h'
theorem co_q {z w X Y : F} (r : 1 - z = w) (hz : z ≠ 0) (_ : w ≠ 0) (h : X = -(w / z)) (h' : Y = z⁻¹) : 1 - X = Y := by
  rw [h, h', ← inv1 r hz]; ring
theorem co_qinv {z w X Y : F} (r : 1 - z = w) (hz : z ≠ 0) (hw : w ≠ 0) (h : X = -(z / w)) (h' : Y = w⁻¹) : 1 - X = Y :=
  co_q (co1 r) hw hz h h'

theorem five (hL : IsDilog L) {x y x1 y1 m3 m31 m4 m5 : F} (hx : 1 - x = x1) (hy : 1 - y = y1) (h3 : 1 - m3 = m31)
    (e3 : y = m3 * x) (e5 : x1 = m5 * y1) (e4 : m4 = m3 * m5) (nx : x ≠ 0) (nx1 : x1 ≠ 0) (ny : y ≠ 0) (ny1 : y1 ≠ 0)
    (n3 : m31 ≠ 0) : L x - L y + L m3 - L m4 + L m5 = 0 := by
  have h := hL.five x y nx (ne1 hx nx1) ny (ne1 hy ny1) (fun h => n3 (by
    rw [← h3]; rw [← h] at e3; have : (1 - m3) * x = 0 := by linear_combination e3
    exact (mul_eq_zero.1 this).resolve_right nx))
  have a3 : y / x = m3 := by rw [e3]; field_simp
  have a5 : (1 - x) / (1 - y) = m5 := by rw [hx, hy, e5]; field_simp
  have a4 : (1 - x⁻¹) / (1 - y⁻¹) = m4 := by
    rw [inv1 hx nx, inv1 hy ny, e4, ← a3, ← a5, hx, hy]; field_simp
  rwa [a3, a4, a5] at h

macro "nz" : tactic => `(tactic| simp only [ne_eq, neg_eq_zero, div_eq_zero_iff, mul_eq_zero, pow_eq_zero_iff, OfNat.ofNat_ne_zero, one_ne_zero, not_or, not_false_eq_true, and_true, true_and, *])

set_option maxHeartbeats 2000000 in
theorem core (hL : IsDilog L) {S g t e f p P t1 : F} (hS : S ≠ 0) (hg : g ≠ 0) (ht : t ≠ 0) (he : e ≠ 0) (hf : f ≠ 0) (hp : p ≠ 0) (hP : P ≠ 0) (ht1 : t1 ≠ 0)
    (r2 : 1 - (-((S) / (t ^ 2 * e * f ^ 2))) = ((e)))
    (r3 : 1 - ((S) / (t * e * f * t1)) = ((S * g * t) / (p)))
    (r6 : 1 - (-((S) / (t ^ 2 * e * f))) = (-((g))))
    (r7 : 1 - (-((1) / (g * t * e * f * t1))) = ((S * t) / (g * p)))
    (r9 : 1 - (-((1) / (S * g * e * f * t1))) = (-((t) / (g * p))))
    (r13 : 1 - ((p) / (S * e * f * t1)) = (-((p) / (t))))
    (r19 : 1 - ((1) / (e * f)) = ((1) / (g)))
    (r21 : 1 - (-((S) / (t ^ 2 * f))) = (-((e) / (g))))
    (r23 : 1 - ((1) / (f)) = ((g * e)))
    (r34 : 1 - (-((1) / (g * t))) = ((S * t1) / (p)))
    (r35 : 1 - ((g * t1)) = (-((g * t) / (S))))
    (r37 : 1 - (-((S * g * t1))) = (-((t))))
    (r39 : 1 - (-((g * P) / (S))) = (-((p) / (S ^ 2))))
    (r40 : 1 - (-((t) / (P))) = ((S * p) / (t * P)))
    (r41 : 1 - ((P)) = ((p)))
    (r42 : 1 - (-((S * t ^ 2) / (p ^ 2))) = ((P) / (e * f * p * t1)))
    (r43 : 1 - (-((S * t) / (p))) = (-((S) / (g * t ^ 2 * e * f * t1))))
    (r44 : 1 - (-((S ^ 2 * t1) / (p))) = ((S) / (t)))
    (r47 : 1 - ((t1)) = ((t)))
    (r54 : 1 - (-((1) / (e * f * t1))) = (-((g * t) / (p))))
    (r61 : 1 - (-((g * t * t1) / (p))) = (-((t) / (S))))
    (r62 : 1 - (-((g * t * P) / (p))) = (-((S * t ^ 2) / (p))))
    (r63 : 1 - (-((g * t * P * t1) / (p))) = ((t ^ 2) / (S))) :
    (-2 : ℤ) • L ((P)) + (-2 : ℤ) • L (-((t) / (P))) + (2 : ℤ) • L (-((g * P) / (S))) + (2 : ℤ) • L (-((g * t * P) / (p))) + (2 : ℤ) • L ((1) / (f)) + (2 : ℤ) • L (-((S) / (t ^ 2 * f))) + (-2 : ℤ) • L (-((S) / (t ^ 2 * e * f ^ 2))) = 0 := by
  have k0 := five hL (x := (-((t ^ 2 * e * f ^ 2) / (S)))) (y := (-((t ^ 2 * e * f) / (S)))) (x1 := ((t ^ 2 * e ^ 2 * f ^ 2) / (S))) (y1 := (-((g * t ^ 2 * e * f) / (S))))
    (m3 := ((1) / (f))) (m31 := ((g * e))) (m4 := (-((e) / (g)))) (m5 := (-((e * f) / (g))))
    (co_inv r2 (by nz) (by nz) (by field_simp) (by field_simp))
    (co_inv r6 (by nz) (by nz) (by field_simp) (by field_simp))
    (co_id r23 (by nz) (by nz) (by field_simp) (by field_simp))
    (by field_simp) (by field_simp) (by field_simp) (by nz) (by nz) (by nz) (by nz) (by nz)
  have l00 : L (-((t ^ 2 * e * f ^ 2) / (S))) = -L (-((S) / (t ^ 2 * e * f ^ 2))) :=
    orb_inv hL r2 (by nz) (by nz) (by field_simp)
  have l01 : L (-((t ^ 2 * e * f) / (S))) = -L (-((S) / (t ^ 2 * e * f))) :=
    orb_inv hL r6 (by nz) (by nz) (by field_simp)
  have l03 : L (-((e) / (g))) = -L (-((S) / (t ^ 2 * f))) :=
    orb_co hL r21 (by nz) (by nz) (by field_simp)
  have l04 : L (-((e * f) / (g))) = L ((1) / (e * f)) :=
    orb_q hL r19 (by nz) (by nz) (by field_simp)
  rw [l00, l01, l03, l04] at k0
  have k1 := five hL (x := (-((g * t ^ 2 * e * f * t1) / (p)))) (y := (-((g * t ^ 2 * e * f) / (S)))) (x1 := ((t * e * f * t1) / (S))) (y1 := (-((t ^ 2 * e * f) / (S))))
    (m3 := ((p) / (S * t1))) (m31 := ((p) / (S * g * t * t1))) (m4 := (-((p) / (S * t)))) (m5 := (-((t1) / (t))))
    (co_q r3 (by nz) (by nz) (by field_simp) (by field_simp))
    (co_q r6 (by nz) (by nz) (by field_simp) (by field_simp))
    (co_coinv r34 (by nz) (by nz) (by field_simp) (by field_simp))
    (by field_simp) (by field_simp) (by field_simp) (by nz) (by nz) (by nz) (by nz) (by nz)
  have l10 : L (-((g * t ^ 2 * e * f * t1) / (p))) = L ((S) / (t * e * f * t1)) :=
    orb_q hL r3 (by nz) (by nz) (by field_simp)
  have l11 : L (-((g * t ^ 2 * e * f) / (S))) = L (-((S) / (t ^ 2 * e * f))) :=
    orb_q hL r6 (by nz) (by nz) (by field_simp)
  have l12 : L ((p) / (S * t1)) = L (-((1) / (g * t))) :=
    orb_coinv hL r34 (by nz) (by nz) (by field_simp)
  have l13 : L (-((p) / (S * t))) = -L (-((S * t) / (p))) :=
    orb_inv hL r43 (by nz) (by nz) (by field_simp)
  have l14 : L (-((t1) / (t))) = -L ((t1)) :=
    orb_qinv hL r47 (by nz) (by nz) (by field_simp)
  rw [l10, l11, l12, l13, l14] at k1
  have k2 := five hL (x := (-((g * t ^ 2 * e * f * t1) / (p)))) (y := (-((S * g * e * f * t1)))) (x1 := ((t * e * f * t1) / (S))) (y1 := (-((S * t * e * f * t1) / (p))))
    (m3 := ((S * p) / (t ^ 2))) (m31 := (-((P) / (t)))) (m4 := (-((p ^ 2) / (S * t ^ 2)))) (m5 := (-((p) / (S ^ 2))))
    (co_q r3 (by nz) (by nz) (by field_simp) (by field_simp))
    (co_inv r9 (by nz) (by nz) (by field_simp) (by field_simp))
    (co_q r40 (by nz) (by nz) (by field_simp) (by field_simp))
    (by field_simp) (by field_simp) (by field_simp) (by nz) (by nz) (by nz) (by nz) (by nz)
  have l20 : L (-((g * t ^ 2 * e * f * t1) / (p))) = L ((S) / (t * e * f * t1)) :=
    orb_q hL r3 (by nz) (by nz) (by field_simp)
  have l21 : L (-((S * g * e * f * t1))) = -L (-((1) / (S * g * e * f * t1))) :=
    orb_inv hL r9 (by nz) (by nz) (by field_simp)
  have l22 : L ((S * p) / (t ^ 2)) = L (-((t) / (P))) :=
    orb_q hL r40 (by nz) (by nz) (by field_simp)
  have l23 : L (-((p ^ 2) / (S * t ^ 2))) = -L (-((S * t ^ 2) / (p ^ 2))) :=
    orb_inv hL r42 (by nz) (by nz) (by field_simp)
  have l24 : L (-((p) / (S ^ 2))) = -L (-((g * P) / (S))) :=
    orb_co hL r39 (by nz) (by nz) (by field_simp)
  rw [l20, l21, l22, l23, l24] at k2
  have k3 := five hL (x := (-((g * t ^ 2 * e * f) / (S)))) (y := (-((g * t * e * f * t1)))) (x1 := (-((t ^ 2 * e * f) / (S)))) (y1 := ((S * t ^ 2 * e * f * t1) / (p)))
    (m3 := ((S * t1) / (t))) (m31 := (-((S) / (g * t)))) (m4 := (-((p) / (S * t)))) (m5 := (-((p) / (S ^ 2 * t1))))
    (co_q r6 (by nz) (by nz) (by field_simp) (by field_simp))
    (co_inv r7 (by nz) (by nz) (by field_simp) (by field_simp))
    (co_qinv r35 (by nz) (by nz) (by field_simp) (by field_simp))
    (by field_simp) (by field_simp) (by field_simp) (by nz) (by nz) (by nz) (by nz) (by nz)
  have l30 : L (-((g * t ^ 2 * e * f) / (S))) = L (-((S) / (t ^ 2 * e * f))) :=
    orb_q hL r6 (by nz) (by nz) (by field_simp)
  have l31 : L (-((g * t * e * f * t1))) = -L (-((1) / (g * t * e * f * t1))) :=
    orb_inv hL r7 (by nz) (by nz) (by field_simp)
  have l32 : L ((S * t1) / (t)) = -L ((g * t1)) :=
    orb_qinv hL r35 (by nz) (by nz) (by field_simp)
  have l33 : L (-((p) / (S * t))) = -L (-((S * t) / (p))) :=
    orb_inv hL r43 (by nz) (by nz) (by field_simp)
  have l34 : L (-((p) / (S ^ 2 * t1))) = -L (-((S ^ 2 * t1) / (p))) :=
    orb_inv hL r44 (by nz) (by nz) (by field_simp)
  rw [l30, l31, l32, l33, l34] at k3
  have k4 := five hL (x := (-((g * t * e * f * t1)))) (y := ((p))) (x1 := ((S * t ^ 2 * e * f * t1) / (p))) (y1 := ((P)))
    (m3 := (-((p) / (g * t * e * f * t1)))) (m31 := (-((p) / (g * t)))) (m4 := (-((S * t) / (g * P)))) (m5 := ((S * t ^ 2 * e * f * t1) / (p * P)))
    (co_inv r7 (by nz) (by nz) (by field_simp) (by field_simp))
    (co_co r41 (by nz) (by nz) (by field_simp) (by field_simp))
    (co_qinv r54 (by nz) (by nz) (by field_simp) (by field_simp))
    (by field_simp) (by field_simp) (by field_simp) (by nz) (by nz) (by nz) (by nz) (by nz)
  have l40 : L (-((g * t * e * f * t1))) = -L (-((1) / (g * t * e * f * t1))) :=
    orb_inv hL r7 (by nz) (by nz) (by field_simp)
  have l41 : L ((p)) = -L ((P)) :=
    orb_co hL r41 (by nz) (by nz) (by field_simp)
  have l42 : L (-((p) / (g * t * e * f * t1))) = -L (-((1) / (e * f * t1))) :=
    orb_qinv hL r54 (by nz) (by nz) (by field_simp)
  have l43 : L (-((S * t) / (g * P))) = L (-((g * t * P) / (p))) :=
    orb_q hL r62 (by nz) (by nz) (by field_simp)
  have l44 : L ((S * t ^ 2 * e * f * t1) / (p * P)) = -L (-((S * t ^ 2) / (p ^ 2))) :=
    orb_qinv hL r42 (by nz) (by nz) (by field_simp)
  rw [l40, l41, l42, l43, l44] at k4
  have k5 := five hL (x := (-((S * g * e * f * t1)))) (y := ((S * e * f * t1) / (t))) (x1 := (-((S * t * e * f * t1) / (p)))) (y1 := ((S * e * f * t1) / (p)))
    (m3 := (-((1) / (g * t)))) (m31 := ((S * t1) / (p))) (m4 := ((1) / (g))) (m5 := (-((t))))
    (co_inv r9 (by nz) (by nz) (by field_simp) (by field_simp))
    (co_q r13 (by nz) (by nz) (by field_simp) (by field_simp))
    (co_id r34 (by nz) (by nz) (by field_simp) (by field_simp))
    (by field_simp) (by field_simp) (by field_simp) (by nz) (by nz) (by nz) (by nz) (by nz)
  have l50 : L (-((S * g * e * f * t1))) = -L (-((1) / (S * g * e * f * t1))) :=
    orb_inv hL r9 (by nz) (by nz) (by field_simp)
  have l51 : L ((S * e * f * t1) / (t)) = L ((p) / (S * e * f * t1)) :=
    orb_q hL r13 (by nz) (by nz) (by field_simp)
  have l53 : L ((1) / (g)) = -L ((1) / (e * f)) :=
    orb_co hL r19 (by nz) (by nz) (by field_simp)
  have l54 : L (-((t))) = -L (-((S * g * t1))) :=
    orb_co hL r37 (by nz) (by nz) (by field_simp)
  rw [l50, l51, l53, l54] at k5
  have k6 := five hL (x := ((S * e * f * t1) / (p))) (y := (-((e * f) / (g)))) (x1 := ((S * e * f * t1) / (t))) (y1 := ((e * f)))
    (m3 := (-((p) / (S * g * t1)))) (m31 := (-((p) / (g * t * t1)))) (m4 := (-((p) / (g * t)))) (m5 := ((S * t1) / (t)))
    (co_inv r13 (by nz) (by nz) (by field_simp) (by field_simp))
    (co_q r19 (by nz) (by nz) (by field_simp) (by field_simp))
    (co_q r61 (by nz) (by nz) (by field_simp) (by field_simp))
    (by field_simp) (by field_simp) (by field_simp) (by nz) (by nz) (by nz) (by nz) (by nz)
  have l60 : L ((S * e * f * t1) / (p)) = -L ((p) / (S * e * f * t1)) :=
    orb_inv hL r13 (by nz) (by nz) (by field_simp)
  have l61 : L (-((e * f) / (g))) = L ((1) / (e * f)) :=
    orb_q hL r19 (by nz) (by nz) (by field_simp)
  have l62 : L (-((p) / (S * g * t1))) = L (-((g * t * t1) / (p))) :=
    orb_q hL r61 (by nz) (by nz) (by field_simp)
  have l63 : L (-((p) / (g * t))) = L (-((1) / (e * f * t1))) :=
    orb_coinv hL r54 (by nz) (by nz) (by field_simp)
  have l64 : L ((S * t1) / (t)) = -L ((g * t1)) :=
    orb_qinv hL r35 (by nz) (by nz) (by field_simp)
  rw [l60, l61, l62, l63, l64] at k6
  have k7 := five hL (x := (-((S * g * t1)))) (y := ((S * p) / (t * P))) (x1 := (-((t)))) (y1 := (-((t) / (P))))
    (m3 := (-((p) / (g * t * P * t1)))) (m31 := ((t * p) / (S * g * P * t1))) (m4 := (-((p) / (g * t * t1)))) (m5 := ((P)))
    (co_id r37 (by nz) (by nz) (by field_simp) (by field_simp))
    (co_co r40 (by nz) (by nz) (by field_simp) (by field_simp))
    (co_inv r63 (by nz) (by nz) (by field_simp) (by field_simp))
    (by field_simp) (by field_simp) (by field_simp) (by nz) (by nz) (by nz) (by nz) (by nz)
  have l71 : L ((S * p) / (t * P)) = -L (-((t) / (P))) :=
    orb_co hL r40 (by nz) (by nz) (by field_simp)
  have l72 : L (-((p) / (g * t * P * t1))) = -L (-((g * t * P * t1) / (p))) :=
    orb_inv hL r63 (by nz) (by nz) (by field_simp)
  have l73 : L (-((p) / (g * t * t1))) = -L (-((g * t * t1) / (p))) :=
    orb_inv hL r61 (by nz) (by nz) (by field_simp)
  rw [l71, l72, l73] at k7
  have k8 := five hL (x := (-((g * P) / (S)))) (y := ((p) / (S * t * t1))) (x1 := (-((p) / (S ^ 2)))) (y1 := (-((p) / (S ^ 2 * t1))))
    (m3 := (-((p) / (g * t * P * t1)))) (m31 := ((t * p) / (S * g * P * t1))) (m4 := (-((p) / (g * t * P)))) (m5 := ((t1)))
    (co_id r39 (by nz) (by nz) (by field_simp) (by field_simp))
    (co_q r44 (by nz) (by nz) (by field_simp) (by field_simp))
    (co_inv r63 (by nz) (by nz) (by field_simp) (by field_simp))
    (by field_simp) (by field_simp) (by field_simp) (by nz) (by nz) (by nz) (by nz) (by nz)
  have l81 : L ((p) / (S * t * t1)) = L (-((S ^ 2 * t1) / (p))) :=
    orb_q hL r44 (by nz) (by nz) (by field_simp)
  have l82 : L (-((p) / (g * t * P * t1))) = -L (-((g * t * P * t1) / (p))) :=
    orb_inv hL r63 (by nz) (by nz) (by field_simp)
  have l83 : L (-((p) / (g * t * P))) = -L (-((g * t * P) / (p))) :=
    orb_inv hL r62 (by nz) (by nz) (by field_simp)
  rw [l81, l82, l83] at k8
  linear_combination (norm := module) (2 : ℤ) • k0 + (1 : ℤ) • k1 + (-1 : ℤ) • k2 + (-1 : ℤ) • k3 + (-1 : ℤ) • k4 + (-1 : ℤ) • k5 + (1 : ℤ) • k6 + (-1 : ℤ) • k7 + (1 : ℤ) • k8

end BraidKnotOctonion.OpenBraidTrace
