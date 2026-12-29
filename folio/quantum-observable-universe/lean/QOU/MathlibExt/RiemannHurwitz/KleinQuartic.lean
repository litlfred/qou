import QOU.MathlibExt.RiemannHurwitz.KleinCurve

/-!
# Klein's quartic is a quartic `𝒞_t`

`IsKlein.exists_quartic`: over an algebraically closed field of characteristic zero, Klein's curve
`u³ v + v³ + u = 0` is a quartic `x⁴ + y⁴ + z⁴ + t (x² y² + y² z² + z² x²) = 0`, with
`t = 3 (w + w² + w⁴) = (3/2)(-1 ± √-7)` for a primitive 7th root of unity `w`.

## Why

The coordinates are given by a circulant matrix with entries `a = 1 + w + w³ + w⁴`, `b = w² + w³`
and `1`. The equation is then an identity modulo `1 + w + ⋯ + w⁶`, and the matrix is invertible.

-- Ref: [reyes-carocca-2022] Reyes-Carocca, §4, Theorem 2 (Klein's curve is not listed apart there,
   because it is a member of the family).
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial

namespace RiemannRoch.KleinFourQuartic

section klein

open IntermediateField

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E]

/-- **The change of coordinates.** With `w` a primitive seventh root of unity, `a = 1 + w + w³ + w⁴` and `b = w² + w³`, the
substitution `x = a v + b u + s`, `y = a u + b s + v`, `z = a s + b v + u` carries the quartic `𝒞_t`,
`t = 3 (w + w² + w⁴) = (3/2)(-1 ± √-7)`, to a multiple of Klein's quartic `u³ v + v³ s + s³ u`. -/
theorem klein_identity_hom {R : Type*} [CommRing R] {w : R} (hw : 1 + w + w ^ 2 + w ^ 3 + w ^ 4 + w ^ 5 + w ^ 6 = 0) (u v s : R)
    {x y z : R} (hx : x = (1 + w + w ^ 3 + w ^ 4) * v + (w ^ 2 + w ^ 3) * u + s)
    (hy : y = (1 + w + w ^ 3 + w ^ 4) * u + (w ^ 2 + w ^ 3) * s + v)
    (hz : z = (1 + w + w ^ 3 + w ^ 4) * s + (w ^ 2 + w ^ 3) * v + u) :
    x ^ 4 + y ^ 4 + z ^ 4 + 3 * (w + w ^ 2 + w ^ 4) * (x ^ 2 * y ^ 2 + y ^ 2 * z ^ 2 + z ^ 2 * x ^ 2) =
      16 * (6 * w ^ 5 + 10 * w ^ 4 + 5 * w ^ 3 + 5 * w ^ 2 + 10 * w + 6) * (u ^ 3 * v + v ^ 3 * s + s ^ 3 * u) := by
  subst hx hy hz
  linear_combination (3*s^4*w^12 + 9*s^4*w^11 + 10*s^4*w^10 + 15*s^4*w^9 + 26*s^4*w^8 + 17*s^4*w^7 + 13*s^4*w^6 + 25*s^4*w^5 + 12*s^4*w^4 +
      2*s^4*w^3 + 8*s^4*w^2 + 5*s^4*w + 2*s^4 + 6*s^3*u*w^13 + 18*s^3*u*w^12 + 18*s^3*u*w^11 + 30*s^3*u*w^10 + 72*s^3*u*w^9 +
      66*s^3*u*w^8 + 52*s^3*u*w^7 + 124*s^3*u*w^6 + 118*s^3*u*w^5 - 4*s^3*u*w^4 + 16*s^3*u*w^3 + 90*s^3*u*w^2 - 50*s^3*u*w -
      92*s^3*u + 6*s^3*v*w^11 + 24*s^3*v*w^10 + 40*s^3*v*w^9 + 54*s^3*v*w^8 + 80*s^3*v*w^7 + 82*s^3*v*w^6 + 60*s^3*v*w^5 +
      56*s^3*v*w^4 + 46*s^3*v*w^3 + 18*s^3*v*w^2 + 6*s^3*v*w + 4*s^3*v + 3*s^2*u^2*w^14 + 9*s^2*u^2*w^13 + 12*s^2*u^2*w^12 +
      27*s^2*u^2*w^11 + 54*s^2*u^2*w^10 + 66*s^2*u^2*w^9 + 102*s^2*u^2*w^8 + 144*s^2*u^2*w^7 + 117*s^2*u^2*w^6 +
      105*s^2*u^2*w^5 + 105*s^2*u^2*w^4 + 42*s^2*u^2*w^3 + 12*s^2*u^2*w^2 + 15*s^2*u^2*w + 6*s^2*u^2 + 6*s^2*u*v*w^13 +
      30*s^2*u*v*w^12 + 60*s^2*u*v*w^11 + 90*s^2*u*v*w^10 + 156*s^2*u*v*w^9 + 204*s^2*u*v*w^8 + 180*s^2*u*v*w^7 +
      198*s^2*u*v*w^6 + 210*s^2*u*v*w^5 + 120*s^2*u*v*w^4 + 78*s^2*u*v*w^3 + 72*s^2*u*v*w^2 + 24*s^2*u*v*w + 3*s^2*v^2*w^14 +
      9*s^2*v^2*w^13 + 12*s^2*v^2*w^12 + 27*s^2*v^2*w^11 + 54*s^2*v^2*w^10 + 66*s^2*v^2*w^9 + 102*s^2*v^2*w^8 +
      144*s^2*v^2*w^7 + 117*s^2*v^2*w^6 + 105*s^2*v^2*w^5 + 105*s^2*v^2*w^4 + 42*s^2*v^2*w^3 + 12*s^2*v^2*w^2 + 15*s^2*v^2*w +
      6*s^2*v^2 + 6*s*u^3*w^11 + 24*s*u^3*w^10 + 40*s*u^3*w^9 + 54*s*u^3*w^8 + 80*s*u^3*w^7 + 82*s*u^3*w^6 + 60*s*u^3*w^5 +
      56*s*u^3*w^4 + 46*s*u^3*w^3 + 18*s*u^3*w^2 + 6*s*u^3*w + 4*s*u^3 + 6*s*u^2*v*w^13 + 30*s*u^2*v*w^12 + 60*s*u^2*v*w^11 +
      90*s*u^2*v*w^10 + 156*s*u^2*v*w^9 + 204*s*u^2*v*w^8 + 180*s*u^2*v*w^7 + 198*s*u^2*v*w^6 + 210*s*u^2*v*w^5 +
      120*s*u^2*v*w^4 + 78*s*u^2*v*w^3 + 72*s*u^2*v*w^2 + 24*s*u^2*v*w + 6*s*u*v^2*w^13 + 30*s*u*v^2*w^12 + 60*s*u*v^2*w^11 +
      90*s*u*v^2*w^10 + 156*s*u*v^2*w^9 + 204*s*u*v^2*w^8 + 180*s*u*v^2*w^7 + 198*s*u*v^2*w^6 + 210*s*u*v^2*w^5 +
      120*s*u*v^2*w^4 + 78*s*u*v^2*w^3 + 72*s*u*v^2*w^2 + 24*s*u*v^2*w + 6*s*v^3*w^13 + 18*s*v^3*w^12 + 18*s*v^3*w^11 +
      30*s*v^3*w^10 + 72*s*v^3*w^9 + 66*s*v^3*w^8 + 52*s*v^3*w^7 + 124*s*v^3*w^6 + 118*s*v^3*w^5 - 4*s*v^3*w^4 + 16*s*v^3*w^3
      + 90*s*v^3*w^2 - 50*s*v^3*w - 92*s*v^3 + 3*u^4*w^12 + 9*u^4*w^11 + 10*u^4*w^10 + 15*u^4*w^9 + 26*u^4*w^8 + 17*u^4*w^7 +
      13*u^4*w^6 + 25*u^4*w^5 + 12*u^4*w^4 + 2*u^4*w^3 + 8*u^4*w^2 + 5*u^4*w + 2*u^4 + 6*u^3*v*w^13 + 18*u^3*v*w^12 +
      18*u^3*v*w^11 + 30*u^3*v*w^10 + 72*u^3*v*w^9 + 66*u^3*v*w^8 + 52*u^3*v*w^7 + 124*u^3*v*w^6 + 118*u^3*v*w^5 - 4*u^3*v*w^4
      + 16*u^3*v*w^3 + 90*u^3*v*w^2 - 50*u^3*v*w - 92*u^3*v + 3*u^2*v^2*w^14 + 9*u^2*v^2*w^13 + 12*u^2*v^2*w^12 +
      27*u^2*v^2*w^11 + 54*u^2*v^2*w^10 + 66*u^2*v^2*w^9 + 102*u^2*v^2*w^8 + 144*u^2*v^2*w^7 + 117*u^2*v^2*w^6 +
      105*u^2*v^2*w^5 + 105*u^2*v^2*w^4 + 42*u^2*v^2*w^3 + 12*u^2*v^2*w^2 + 15*u^2*v^2*w + 6*u^2*v^2 + 6*u*v^3*w^11 +
      24*u*v^3*w^10 + 40*u*v^3*w^9 + 54*u*v^3*w^8 + 80*u*v^3*w^7 + 82*u*v^3*w^6 + 60*u*v^3*w^5 + 56*u*v^3*w^4 + 46*u*v^3*w^3 +
      18*u*v^3*w^2 + 6*u*v^3*w + 4*u*v^3 + 3*v^4*w^12 + 9*v^4*w^11 + 10*v^4*w^10 + 15*v^4*w^9 + 26*v^4*w^8 + 17*v^4*w^7 +
      13*v^4*w^6 + 25*v^4*w^5 + 12*v^4*w^4 + 2*v^4*w^3 + 8*v^4*w^2 + 5*v^4*w + 2*v^4) * hw

/-- The change of coordinates in the affine chart `s = 1`. -/
theorem klein_identity {R : Type*} [CommRing R] {w u v : R}
    (hw : 1 + w + w ^ 2 + w ^ 3 + w ^ 4 + w ^ 5 + w ^ 6 = 0)
    (h : u ^ 3 * v + v ^ 3 + u = 0) {x y z : R}
    (hx : x = (1 + w + w ^ 3 + w ^ 4) * v + (w ^ 2 + w ^ 3) * u + 1)
    (hy : y = (1 + w + w ^ 3 + w ^ 4) * u + (w ^ 2 + w ^ 3) + v)
    (hz : z = (1 + w + w ^ 3 + w ^ 4) + (w ^ 2 + w ^ 3) * v + u) :
    x ^ 4 + y ^ 4 + z ^ 4 + 3 * (w + w ^ 2 + w ^ 4) *
      (x ^ 2 * y ^ 2 + y ^ 2 * z ^ 2 + z ^ 2 * x ^ 2) = 0 := by
  rw [klein_identity_hom hw u v 1 hx (by rw [hy, mul_one]) (by rw [hz, mul_one])]
  linear_combination 16 * (6 * w ^ 5 + 10 * w ^ 4 + 5 * w ^ 3 + 5 * w ^ 2 + 10 * w + 6) * h

variable [IsAlgClosed k] [CharZero k]

set_option maxHeartbeats 1000000 in
/-- **Klein's quartic is a member of the family `𝒞_t`.** -/
theorem _root_.RiemannRoch.IsKlein.exists_quartic {u v : E} (h : IsKlein k u v) :
    ∃ (t : k) (x y : E), Transcendental k x ∧ adjoin k {x, y} = ⊤ ∧
      x ^ 4 + y ^ 4 + 1 + algebraMap k E t * (x ^ 2 * y ^ 2 + y ^ 2 + x ^ 2) = 0 ∧
      t ≠ -1 ∧ t ≠ 2 ∧ t ≠ -2 ∧ t ≠ 0 ∧ t ≠ 3 ∧
      ∃ w : k, 1 + w + w ^ 2 + w ^ 3 + w ^ 4 + w ^ 5 + w ^ 6 = 0 ∧ t = 3 * (w + w ^ 2 + w ^ 4) := by
  obtain ⟨w, hw⟩ := exists_primitiveRoot (k := k) (n := 7) (by norm_num)
  have hw0 : 1 + w + w ^ 2 + w ^ 3 + w ^ 4 + w ^ 5 + w ^ 6 = 0 := by
    have := hw.geom_sum_eq_zero (by norm_num)
    simp only [Finset.sum_range_succ, Finset.sum_range_zero] at this
    linear_combination this
  set t : k := 3 * (w + w ^ 2 + w ^ 4) with ht
  set W := algebraMap k E w with hWdef
  have hW : 1 + W + W ^ 2 + W ^ 3 + W ^ 4 + W ^ 5 + W ^ 6 = 0 := by
    have := congrArg (algebraMap k E) hw0
    simpa using this
  haveI : CharZero E := charZero_of_injective_algebraMap (algebraMap k E).injective
  set x := (1 + W + W ^ 3 + W ^ 4) * v + (W ^ 2 + W ^ 3) * u + 1 with hx
  set y := (1 + W + W ^ 3 + W ^ 4) * u + (W ^ 2 + W ^ 3) + v with hy
  set z := (1 + W + W ^ 3 + W ^ 4) + (W ^ 2 + W ^ 3) * v + u with hz
  have hq := klein_identity hW h.eq hx hy hz
  have hz0 : z ≠ 0 := fun h0 => by
    let p : k[X] := -(C (1 + w + w ^ 3 + w ^ 4) + C (w ^ 2 + w ^ 3) * X) ^ 3 * X + X ^ 3 -
      (C (1 + w + w ^ 3 + w ^ 4) + C (w ^ 2 + w ^ 3) * X)
    refine h.trans ⟨p, fun hp => ?_, ?_⟩
    · have h1 := congrArg (eval 0) hp
      simp only [p, eval_sub, eval_add, eval_mul, eval_neg, eval_pow, eval_C, eval_X, eval_zero]
          at h1
      have h2 : (1 : k) = 0 := by linear_combination (-(-w^5 - w^3 - w^2 - w - 1)) * h1 + (w^3 +
          2) * hw0
      exact one_ne_zero h2
    · have hu : u = -((1 + W + W ^ 3 + W ^ 4) + (W ^ 2 + W ^ 3) * v) := by linear_combination h0
      have h1 := h.eq
      rw [hu] at h1
      simp only [p, map_sub, map_add, map_mul, map_neg, map_pow, aeval_C, aeval_X, map_one]
      linear_combination h1
  set K := adjoin k {x / z, y / z} with hK
  have mx : x / z ∈ K := subset_adjoin _ _ (by simp)
  have my : y / z ∈ K := subset_adjoin _ _ (by simp)
  have mW : W ∈ K := K.algebraMap_mem w
  have ma : 1 + W + W ^ 3 + W ^ 4 ∈ K :=
    add_mem (add_mem (add_mem (one_mem K) mW) (pow_mem mW 3)) (pow_mem mW 4)
  have mb : W ^ 2 + W ^ 3 ∈ K := add_mem (pow_mem mW 2) (pow_mem mW 3)
  set a := 1 + W + W ^ 3 + W ^ 4 with ha
  set b := W ^ 2 + W ^ 3 with hb
  have hd : a ^ 3 + b ^ 3 + 1 - 3 * a * b ≠ 0 := fun h0 => by
    have h2 : (1 : E) = 0 := by
      rw [ha, hb] at h0
      linear_combination (3*W^5/14 + W^4/28 + W^3/14 + 5*W^2/28 - W/28 + 2/7) * h0 + (-3*W^11/14
          - 13*W^10/28 - W^9/7 - 3*W^8/4 - 53*W^7/28 + W^6/28 + 11*W^5/28 - 55*W^4/28 + W^3/7 +
          15*W^2/28 - 17*W/14 + 3/7) * hW
    exact one_ne_zero h2
  -- the inverse of the circulant matrix
  have e1 : (a ^ 2 - b) * (x / z) + (1 - a * b) * (y / z) + (b ^ 2 - a) =
      (a ^ 3 + b ^ 3 + 1 - 3 * a * b) * (v / z) := by
    have P : (a ^ 2 - b) * x + (1 - a * b) * y + (b ^ 2 - a) * z =
        (a ^ 3 + b ^ 3 + 1 - 3 * a * b) * v := by rw [hx, hy, hz]; ring
    simp only [div_eq_mul_inv]
    linear_combination z⁻¹ * P - (b ^ 2 - a) * mul_inv_cancel₀ hz0
  have e2 : (b ^ 2 - a) * (x / z) + (a ^ 2 - b) * (y / z) + (1 - a * b) =
      (a ^ 3 + b ^ 3 + 1 - 3 * a * b) * (u / z) := by
    have P : (b ^ 2 - a) * x + (a ^ 2 - b) * y + (1 - a * b) * z =
        (a ^ 3 + b ^ 3 + 1 - 3 * a * b) * u := by rw [hx, hy, hz]; ring
    simp only [div_eq_mul_inv]
    linear_combination z⁻¹ * P - (1 - a * b) * mul_inv_cancel₀ hz0
  have e3 : (1 - a * b) * (x / z) + (b ^ 2 - a) * (y / z) + (a ^ 2 - b) =
      (a ^ 3 + b ^ 3 + 1 - 3 * a * b) * (1 / z) := by
    have P : (1 - a * b) * x + (b ^ 2 - a) * y + (a ^ 2 - b) * z =
        a ^ 3 + b ^ 3 + 1 - 3 * a * b := by rw [hx, hy, hz]; ring
    simp only [div_eq_mul_inv, one_mul]
    linear_combination z⁻¹ * P - (a ^ 2 - b) * mul_inv_cancel₀ hz0
  have m1 : a ^ 2 - b ∈ K := sub_mem (pow_mem ma 2) mb
  have m2 : b ^ 2 - a ∈ K := sub_mem (pow_mem mb 2) ma
  have m3 : 1 - a * b ∈ K := sub_mem (one_mem K) (mul_mem ma mb)
  have md : a ^ 3 + b ^ 3 + 1 - 3 * a * b ∈ K :=
    sub_mem (add_mem (add_mem (pow_mem ma 3) (pow_mem mb 3)) (one_mem K))
      (mul_mem (mul_mem (ofNat_mem K 3) ma) mb)
  have hdiv : ∀ {c f : E}, c ∈ K → c = (a ^ 3 + b ^ 3 + 1 - 3 * a * b) * f → f ∈ K := by
    intro c f hc hf
    have : f = c / (a ^ 3 + b ^ 3 + 1 - 3 * a * b) := by
      rw [eq_div_iff hd, hf, mul_comm]
    rw [this]; exact div_mem hc md
  have n1 : v / z ∈ K :=
    hdiv (add_mem (add_mem (mul_mem m1 mx) (mul_mem m3 my)) m2) e1
  have n2 : u / z ∈ K :=
    hdiv (add_mem (add_mem (mul_mem m2 mx) (mul_mem m1 my)) m3) e2
  have n3 : 1 / z ∈ K :=
    hdiv (add_mem (add_mem (mul_mem m3 mx) (mul_mem m2 my)) m1) e3
  have hv : v ∈ K := by
    have : v = v / z / (1 / z) := by rw [one_div, div_div, mul_inv_cancel₀ hz0, div_one]
    rw [this]; exact div_mem n1 n3
  have hu : u ∈ K := by
    have : u = u / z / (1 / z) := by rw [one_div, div_div, mul_inv_cancel₀ hz0, div_one]
    rw [this]; exact div_mem n2 n3
  have htop : K = ⊤ := by
    rw [eq_top_iff, ← h.gen, adjoin_le_iff]
    rintro f (rfl | rfl)
    · exact hu
    · exact hv
  have htE : algebraMap k E t = 3 * (W + W ^ 2 + W ^ 4) := by
    rw [ht, map_mul, map_add, map_add, map_pow, map_pow, map_ofNat]
  have hrel : (x / z) ^ 4 + (y / z) ^ 4 + 1 + algebraMap k E t *
      ((x / z) ^ 2 * (y / z) ^ 2 + (y / z) ^ 2 + (x / z) ^ 2) = 0 := by
    rw [htE]
    clear_value x y z
    simp only [div_eq_mul_inv]
    have e := mul_inv_cancel₀ hz0
    linear_combination z⁻¹ ^ 4 * hq - ((z * z⁻¹ + 1) * ((z * z⁻¹) ^ 2 + 1)
      + 3 * (W + W ^ 2 + W ^ 4) * (x ^ 2 + y ^ 2) * z⁻¹ ^ 2 * (z * z⁻¹ + 1)) * e
  have hne : ∀ c s r : k, (3 * (w + w ^ 2 + w ^ 4) - c) * s + (1 + w + w ^ 2 + w ^ 3 + w ^ 4 +
      w ^ 5 + w ^ 6) * r = 1 → t ≠ c := fun c s r hc h1 => by
    rw [hw0, zero_mul, add_zero, ← ht, h1, sub_self, zero_mul] at hc
    exact zero_ne_one hc
  refine ⟨t, x / z, y / z, fun hal => ?_, htop, hrel, ?_, ?_, ?_, ?_, ?_, w, hw0, ht⟩
  · -- an algebraic `x / z` would make `y / z`, and so everything, algebraic
    haveI : Algebra.IsAlgebraic k k⟮x / z⟯ := isAlgebraic_adjoin_simple hal.isIntegral
    have hy' : IsAlgebraic k⟮x / z⟯ (y / z) := by
      set X' : k⟮x / z⟯ := ⟨x / z, mem_adjoin_simple_self k _⟩
      refine ⟨X ^ 4 + C (algebraMap k k⟮x / z⟯ t * (X' ^ 2 + 1)) * X ^ 2 +
        C (X' ^ 4 + 1 + algebraMap k k⟮x / z⟯ t * X' ^ 2), fun h0 => ?_, ?_⟩
      · have := congrArg (coeff · 4) h0
        simp only [coeff_add, coeff_C_mul, coeff_X_pow, coeff_C, coeff_zero] at this
        norm_num at this
      · simp only [map_add, map_mul, map_pow, aeval_X, aeval_C, map_one,
          ← IsScalarTower.algebraMap_apply k k⟮x / z⟯ E]
        change (y / z) ^ 4 + algebraMap k E t * ((x / z) ^ 2 + 1) * (y / z) ^ 2 +
          ((x / z) ^ 4 + 1 + algebraMap k E t * (x / z) ^ 2) = 0
        linear_combination hrel
    have hy2 : IsAlgebraic k (y / z) := hy'.restrictScalars k
    haveI : Algebra.IsAlgebraic k K := isAlgebraic_adjoin fun f hf => by
      rcases hf with rfl | rfl
      · exact hal.isIntegral
      · exact hy2.isIntegral
    exact h.trans ((Algebra.IsAlgebraic.isAlgebraic (R := k) (⟨v, hv⟩ : K)).algebraMap)
  · exact hne _ (-3 * w ^ 4 / 16 - 3 * w ^ 2 / 16 - 3 * w / 16 - 1 / 8)
      (9 * w ^ 2 / 16 - 9 * w / 16 + 9 / 8) (by ring)
  · exact hne _ (-3 * w ^ 4 / 28 - 3 * w ^ 2 / 28 - 3 * w / 28 - 5 / 28)
      (9 * w ^ 2 / 28 - 9 * w / 28 + 9 / 14) (by ring)
  · exact hne _ (-3 * w ^ 4 / 16 - 3 * w ^ 2 / 16 - 3 * w / 16 - 1 / 16)
      (9 * w ^ 2 / 16 - 9 * w / 16 + 9 / 8) (by ring)
  · exact hne _ (-w ^ 4 / 6 - w ^ 2 / 6 - w / 6 - 1 / 6) (w ^ 2 / 2 - w / 2 + 1) (by ring)
  · exact hne _ (-w ^ 4 / 12 - w ^ 2 / 12 - w / 12 - 1 / 6) (w ^ 2 / 4 - w / 4 + 1 / 2) (by ring)

end klein

end RiemannRoch.KleinFourQuartic
