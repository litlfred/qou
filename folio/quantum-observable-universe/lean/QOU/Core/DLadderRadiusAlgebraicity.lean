import Mathlib.Tactic
import QOU.Core.RingInverse

/-!
# `D`-ladder radius algebraicity: the algebraic half

Algebraic half of `QOU.Transcendental.Nuclear.DLadderRadiusAlgebraicity` (per-theorem
strangler, shard S1-nuclear). Same namespace, so every old name still resolves.

* The clean coordinate `t = q + q⁻¹` and its two exact identities, `(q−1)²/q = t − 2` and
  `(t² − 1)·q² = q⁴ + q² + 1`, over a commutative ring with `q` a unit (`q⁻¹ = Ring.inverse q`).
* `t ≥ 2` for `q > 0`, over an ordered commutative ring.
* The degree-12 algebraicity of `ρ²`: the transfer identity
  `Q_hom((t−2)²(t²−1), t²) = P_t(t)·C(t)` in `ℤ[t]`, the coordinate change
  `q¹²·P_t(q + q⁻¹) = P_q(q)·P_q(−q)`, and the transfer of roots, with every division a
  multiplication by `Ring.inverse` of a unit.

The square root `√(t² − 1)`, the function `ũ(t)`, its fold and the existence of the real root
stay in the transcendental file.
-/

namespace QOU.QBeta.DLadderRadiusAlgebraicity

open QOU.Core.RingInverse

/-! ## 1. The clean coordinate `t = q + q⁻¹` -/

section Coordinate

variable {K : Type*} [CommRing K]

/-- The bar-symmetric coordinate `t = q + q⁻¹`. Invariant under `q ↦ q⁻¹`. -/
noncomputable def tOf (q : K) : K := q + Ring.inverse q

theorem tOf_inv (q : K) (hq : IsUnit q) : tOf (Ring.inverse q) = tOf q := by
  simp only [tOf, inverse_inverse_of_isUnit hq]; ring

/-- **First exact coordinate identity:** `(q−1)²/q = t − 2`. -/
theorem sq_sub_one_div_eq_tOf_sub_two (q : K) (hq : IsUnit q) :
    (q - 1) ^ 2 * Ring.inverse q = tOf q - 2 := by
  simp only [tOf]
  have e1 := Ring.mul_inverse_cancel q hq
  linear_combination (q - 2) * e1

/-- `t·q = q² + 1`: the denominator of the second coordinate identity. -/
theorem tOf_mul (q : K) (hq : IsUnit q) : tOf q * q = q ^ 2 + 1 := by
  simp only [tOf]
  have e1 := Ring.mul_inverse_cancel q hq
  linear_combination e1

/-- **Second exact coordinate identity, algebraic form:** `(t² − 1)·q² = q⁴ + q² + 1`.
This is the identity behind `√(q⁴+q²+1)/(q²+1) = √(t²−1)/t`; over a ring there is no `√`,
so the content is exactly this polynomial relation. -/
theorem tOf_sq_sub_one_mul (q : K) (hq : IsUnit q) :
    (tOf q ^ 2 - 1) * q ^ 2 = q ^ 4 + q ^ 2 + 1 := by
  simp only [tOf]
  have e1 := Ring.mul_inverse_cancel q hq
  linear_combination (q * Ring.inverse q + 1 + 2 * q ^ 2) * e1

end Coordinate

section OrderedCoordinate

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {q : K}

/-- `t = q + q⁻¹ ≥ 2` for `q > 0` (AM–GM, via `(q−1)²/q ≥ 0`). -/
theorem two_le_tOf (hq : 0 < q) (hu : IsUnit q) : 2 ≤ tOf q := by
  have h := sq_sub_one_div_eq_tOf_sub_two q hu
  have hnn : 0 ≤ (q - 1) ^ 2 * Ring.inverse q :=
    mul_nonneg (sq_nonneg _) (inverse_pos_of_pos hq hu).le
  rw [h] at hnn
  linarith

theorem tOf_pos (hq : 0 < q) (hu : IsUnit q) : 0 < tOf q :=
  lt_of_lt_of_le two_pos (two_le_tOf hq hu)

end OrderedCoordinate

/-! ## 3. The degree-12 algebraicity of `ρ²` -/

section Polynomials

variable {R : Type*} [CommRing R]

/-- `P_q(q) = q¹² + 2q¹¹ − 4q¹⁰ − 8q⁹ + 6q⁸ + 16q⁷ − 10q⁶ − 16q⁵ + 6q⁴ + 8q³ − 4q² − 2q + 1`
— the irreducible degree-12 factor of the `Δ_net` numerator whose real root `> 1` is `q*`. -/
def Pq (q : R) : R :=
  q ^ 12 + 2 * q ^ 11 - 4 * q ^ 10 - 8 * q ^ 9 + 6 * q ^ 8 + 16 * q ^ 7 - 10 * q ^ 6
    - 16 * q ^ 5 + 6 * q ^ 4 + 8 * q ^ 3 - 4 * q ^ 2 - 2 * q + 1

/-- `P_t(t) = t¹² − 24t¹⁰ + 234t⁸ − 1208t⁶ + 3529t⁴ − 5572t² + 3728` — the minimal
polynomial of `t* = q* + 1/q*`. -/
def Pt (t : R) : R :=
  t ^ 12 - 24 * t ^ 10 + 234 * t ^ 8 - 1208 * t ^ 6 + 3529 * t ^ 4 - 5572 * t ^ 2 + 3728

/-- `Q(y) = 54289y¹² − 3911138y¹¹ + … + 473344` — the degree-12 polynomial annihilating `ρ²`. -/
def Qy (y : R) : R :=
  54289 * y ^ 12 - 3911138 * y ^ 11 + 116808051 * y ^ 10 - 1868914862 * y ^ 9
    + 17045659457 * y ^ 8 - 85085244936 * y ^ 7 + 190185702360 * y ^ 6
    - 60555609576 * y ^ 5 - 2279811744 * y ^ 4 - 4840969216 * y ^ 3
    + 460646672 * y ^ 2 - 30563712 * y + 473344

/-- The homogenisation `Q_hom(Y, Z) = Z¹²·Q(Y/Z)` of `Q`. -/
def QyHom (Y Z : R) : R :=
  54289 * Y ^ 12 - 3911138 * Y ^ 11 * Z + 116808051 * Y ^ 10 * Z ^ 2
    - 1868914862 * Y ^ 9 * Z ^ 3 + 17045659457 * Y ^ 8 * Z ^ 4
    - 85085244936 * Y ^ 7 * Z ^ 5 + 190185702360 * Y ^ 6 * Z ^ 6
    - 60555609576 * Y ^ 5 * Z ^ 7 - 2279811744 * Y ^ 4 * Z ^ 8
    - 4840969216 * Y ^ 3 * Z ^ 9 + 460646672 * Y ^ 2 * Z ^ 10
    - 30563712 * Y * Z ^ 11 + 473344 * Z ^ 12

/-- The explicit degree-36 cofactor `C` in `Q_hom((t−2)²(t²−1), t²) = P_t(t)·C(t)`. -/
def Ct (t : R) : R :=
  54289 * t ^ 36 - 2605872 * t ^ 35 + 56675386 * t ^ 34 - 738227880 * t ^ 33
    + 6407805721 * t ^ 32 - 38951194432 * t ^ 31 + 168943154246 * t ^ 30
    - 517657816000 * t ^ 29 + 1052438303788 * t ^ 28 - 1069464620424 * t ^ 27
    - 932237341726 * t ^ 26 + 5484511902840 * t ^ 25 - 9086060774447 * t ^ 24
    + 4997763625840 * t ^ 23 + 8677813431854 * t ^ 22 - 21933896696944 * t ^ 21
    + 19792427620461 * t ^ 20 + 522225090472 * t ^ 19 - 23217967332164 * t ^ 18
    + 28713134901568 * t ^ 17 - 13332818779952 * t ^ 16 - 8370839419392 * t ^ 15
    + 19423198652672 * t ^ 14 - 15329252567040 * t ^ 13 + 4043963431424 * t ^ 12
    + 4496950898688 * t ^ 11 - 6483479066624 * t ^ 10 + 4135690469376 * t ^ 9
    - 1166163927040 * t ^ 8 - 471764959232 * t ^ 7 + 792177868800 * t ^ 6
    - 535360438272 * t ^ 5 + 242364252160 * t ^ 4 - 79416524800 * t ^ 3
    + 18691653632 * t ^ 2 - 2931818496 * t + 244318208

set_option maxHeartbeats 1000000 in
/-- **The transfer identity in `ℤ[t]`:** `Q_hom((t−2)²(t²−1), t²) = P_t(t)·C(t)`.
This is the whole algebraic content of "`ρ²` is a root of `Q` because `t*` is a root
of `P_t`" — an exact degree-48 factorisation, with the degree-36 cofactor `C` explicit. -/
theorem QyHom_utilde_eq_Pt_mul_Ct (t : R) :
    QyHom ((t - 2) ^ 2 * (t ^ 2 - 1)) (t ^ 2) = Pt t * Ct t := by
  simp only [QyHom, Pt, Ct]
  ring

end Polynomials

section PolynomialsUnits

variable {K : Type*} [CommRing K]

/-- `Q_hom(Y, Z) = Z¹²·Q(Y/Z)` for a unit `Z`. -/
theorem QyHom_eq_Qy_div (Y Z : K) (hZ : IsUnit Z) :
    QyHom Y Z = Qy (Y * Ring.inverse Z) * Z ^ 12 := by
  simp only [QyHom, Qy]
  have e1 := Ring.mul_inverse_cancel Z hZ
  · linear_combination (-Y*(54289*Z^11*Y^11*Ring.inverse Z^11
      - 3911138*Z^11*Y^10*Ring.inverse Z^10
      + 116808051*Z^11*Y^9*Ring.inverse Z^9 - 1868914862*Z^11*Y^8*Ring.inverse Z^8
      + 17045659457*Z^11*Y^7*Ring.inverse Z^7 - 85085244936*Z^11*Y^6*Ring.inverse Z^6
      + 190185702360*Z^11*Y^5*Ring.inverse Z^5 - 60555609576*Z^11*Y^4*Ring.inverse Z^4
      - 2279811744*Z^11*Y^3*Ring.inverse Z^3 - 4840969216*Z^11*Y^2*Ring.inverse Z^2
      + 460646672*Z^11*Y*Ring.inverse Z - 30563712*Z^11
      + 54289*Z^10*Y^11*Ring.inverse Z^10 - 3911138*Z^10*Y^10*Ring.inverse Z^9
      + 116808051*Z^10*Y^9*Ring.inverse Z^8 - 1868914862*Z^10*Y^8*Ring.inverse Z^7
      + 17045659457*Z^10*Y^7*Ring.inverse Z^6 - 85085244936*Z^10*Y^6*Ring.inverse Z^5
      + 190185702360*Z^10*Y^5*Ring.inverse Z^4 - 60555609576*Z^10*Y^4*Ring.inverse Z^3
      - 2279811744*Z^10*Y^3*Ring.inverse Z^2 - 4840969216*Z^10*Y^2*Ring.inverse Z
      + 460646672*Z^10*Y + 54289*Z^9*Y^11*Ring.inverse Z^9 - 3911138*Z^9*Y^10*Ring.inverse Z^8
      + 116808051*Z^9*Y^9*Ring.inverse Z^7 - 1868914862*Z^9*Y^8*Ring.inverse Z^6
      + 17045659457*Z^9*Y^7*Ring.inverse Z^5 - 85085244936*Z^9*Y^6*Ring.inverse Z^4
      + 190185702360*Z^9*Y^5*Ring.inverse Z^3 - 60555609576*Z^9*Y^4*Ring.inverse Z^2
      - 2279811744*Z^9*Y^3*Ring.inverse Z - 4840969216*Z^9*Y^2
      + 54289*Z^8*Y^11*Ring.inverse Z^8 - 3911138*Z^8*Y^10*Ring.inverse Z^7
      + 116808051*Z^8*Y^9*Ring.inverse Z^6 - 1868914862*Z^8*Y^8*Ring.inverse Z^5
      + 17045659457*Z^8*Y^7*Ring.inverse Z^4 - 85085244936*Z^8*Y^6*Ring.inverse Z^3
      + 190185702360*Z^8*Y^5*Ring.inverse Z^2 - 60555609576*Z^8*Y^4*Ring.inverse Z
      - 2279811744*Z^8*Y^3 + 54289*Z^7*Y^11*Ring.inverse Z^7 - 3911138*Z^7*Y^10*Ring.inverse Z^6
      + 116808051*Z^7*Y^9*Ring.inverse Z^5 - 1868914862*Z^7*Y^8*Ring.inverse Z^4
      + 17045659457*Z^7*Y^7*Ring.inverse Z^3 - 85085244936*Z^7*Y^6*Ring.inverse Z^2
      + 190185702360*Z^7*Y^5*Ring.inverse Z - 60555609576*Z^7*Y^4
      + 54289*Z^6*Y^11*Ring.inverse Z^6 - 3911138*Z^6*Y^10*Ring.inverse Z^5
      + 116808051*Z^6*Y^9*Ring.inverse Z^4 - 1868914862*Z^6*Y^8*Ring.inverse Z^3
      + 17045659457*Z^6*Y^7*Ring.inverse Z^2 - 85085244936*Z^6*Y^6*Ring.inverse Z
      + 190185702360*Z^6*Y^5
      + 54289*Z^5*Y^11*Ring.inverse Z^5 - 3911138*Z^5*Y^10*Ring.inverse Z^4
      + 116808051*Z^5*Y^9*Ring.inverse Z^3 - 1868914862*Z^5*Y^8*Ring.inverse Z^2
      + 17045659457*Z^5*Y^7*Ring.inverse Z - 85085244936*Z^5*Y^6
      + 54289*Z^4*Y^11*Ring.inverse Z^4 - 3911138*Z^4*Y^10*Ring.inverse Z^3
      + 116808051*Z^4*Y^9*Ring.inverse Z^2 - 1868914862*Z^4*Y^8*Ring.inverse Z
      + 17045659457*Z^4*Y^7 + 54289*Z^3*Y^11*Ring.inverse Z^3 - 3911138*Z^3*Y^10*Ring.inverse Z^2
      + 116808051*Z^3*Y^9*Ring.inverse Z - 1868914862*Z^3*Y^8
      + 54289*Z^2*Y^11*Ring.inverse Z^2 - 3911138*Z^2*Y^10*Ring.inverse Z + 116808051*Z^2*Y^9
      + 54289*Z*Y^11*Ring.inverse Z - 3911138*Z*Y^10 + 54289*Y^11)) * e1

/-- **`P_t` and `P_q` are the same object in the two coordinates:**
`q¹²·P_t(q + q⁻¹) = P_q(q)·P_q(−q)`. -/
theorem Pt_tOf_mul_pow_eq (q : K) (hq : IsUnit q) :
    Pt (tOf q) * q ^ 12 = Pq q * Pq (-q) := by
  simp only [Pt, Pq, tOf]
  have e1 := Ring.mul_inverse_cancel q hq
  · linear_combination ((2*q^2 + q*Ring.inverse q + 1)*(6*q^20 + 30*q^19*Ring.inverse q
      + 95*q^18*Ring.inverse q^2 - 90*q^18 + 200*q^17*Ring.inverse q^3 - 400*q^17*Ring.inverse q
      + 296*q^16*Ring.inverse q^4 - 1040*q^16*Ring.inverse q^2 + 551*q^16
      + 314*q^15*Ring.inverse q^5 - 1704*q^15*Ring.inverse q^3 + 2008*q^15*Ring.inverse q
      + 239*q^14*Ring.inverse q^6 - 1858*q^14*Ring.inverse q^4
      + 3944*q^14*Ring.inverse q^2 - 1816*q^14
      + 128*q^13*Ring.inverse q^7 - 1352*q^13*Ring.inverse q^5
      + 4508*q^13*Ring.inverse q^3 - 4728*q^13*Ring.inverse q
      + 46*q^12*Ring.inverse q^8 - 636*q^12*Ring.inverse q^6
      + 3103*q^12*Ring.inverse q^4 - 6060*q^12*Ring.inverse q^2 + 3334*q^12
      + 10*q^11*Ring.inverse q^9 - 176*q^11*Ring.inverse q^7
      + 1208*q^11*Ring.inverse q^5 - 3856*q^11*Ring.inverse q^3 + 4832*q^11*Ring.inverse q
      + q^10*Ring.inverse q^10 - 22*q^10*Ring.inverse q^8
      + 220*q^10*Ring.inverse q^6 - 1164*q^10*Ring.inverse q^4
      + 3040*q^10*Ring.inverse q^2 - 3104*q^10
      + 8*q^9*Ring.inverse q^7 - 120*q^9*Ring.inverse q^5
      + 632*q^9*Ring.inverse q^3 - 1224*q^9*Ring.inverse q
      + q^8*Ring.inverse q^8 - 20*q^8*Ring.inverse q^6
      + 168*q^8*Ring.inverse q^4 - 684*q^8*Ring.inverse q^2 + 1192*q^8
      + 6*q^7*Ring.inverse q^5 - 72*q^7*Ring.inverse q^3 + 240*q^7*Ring.inverse q
      + q^6*Ring.inverse q^6 - 18*q^6*Ring.inverse q^4 + 124*q^6*Ring.inverse q^2 - 372*q^6
      + 4*q^5*Ring.inverse q^3 - 32*q^5*Ring.inverse q
      + q^4*Ring.inverse q^4 - 16*q^4*Ring.inverse q^2 + 88*q^4 + 2*q^3*Ring.inverse q
      + q^2*Ring.inverse q^2 - 14*q^2 + 1)) * e1

/-- A root of `P_q` gives a root of `P_t` at `t = q + q⁻¹`. -/
theorem Pt_tOf_eq_zero (q : K) (hq : IsUnit q) (h : Pq q = 0) : Pt (tOf q) = 0 := by
  have hkey := Pt_tOf_mul_pow_eq q hq
  rw [h, zero_mul] at hkey
  exact (hq.pow 12).mul_left_eq_zero.mp hkey

/-- **The transfer, over a ring:** if the unit `t` is a root of `P_t`, then
`(t−2)²(t²−1)/t²` is a root of `Q`. -/
theorem Qy_div_eq_zero_of_Pt (t : K) (ht : IsUnit t) (h : Pt t = 0) :
    Qy ((t - 2) ^ 2 * (t ^ 2 - 1) * Ring.inverse (t ^ 2)) = 0 := by
  have hZ : IsUnit (t ^ 2) := ht.pow 2
  have hkey := QyHom_utilde_eq_Pt_mul_Ct t
  rw [QyHom_eq_Qy_div _ _ hZ, h, zero_mul] at hkey
  exact (hZ.pow 12).mul_left_eq_zero.mp hkey

end PolynomialsUnits

end QOU.QBeta.DLadderRadiusAlgebraicity
