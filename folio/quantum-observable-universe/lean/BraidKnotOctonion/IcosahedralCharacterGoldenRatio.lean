import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic

/-!
# Cyclotomic golden-ratio fingerprint of the `A₅` icosahedral `T₁` (`ℓ = 1`) character

Formalises the exact cyclotomic identity underlying the `SO(3)` spin-`1`
restriction assignment `irrepToRotation` (`T₁ ← ℓ = 1`) on the 5-fold
icosahedral rotation class.

Under the cyclotomic representation of angles, the 5-fold rotation angle `2π/5`
is represented by a root `ζ` of the fifth cyclotomic polynomial

    Φ₅(ζ) = 1 + ζ + ζ² + ζ³ + ζ⁴ = 0,

for which `ζ⁵ = 1` and `ζ⁻¹ = ζ⁴`. The doubled cosine on the `ζ`-class is
`ζ + ζ⁴`, and the 3-dimensional `ℓ = 1` rotation character is

    χ₁(ζ) = 1 + (ζ + ζ⁴).

In every commutative ring `R`, `Φ₅(ζ) = 0` forces `χ₁(ζ)` to satisfy the golden
polynomial `χ₁(ζ)² = χ₁(ζ) + 1` and `(2 χ₁(ζ) - 1)² = 5`. Over any ordered
commutative ring `K` equipped with a nonnegative root `s` of `s² = 5`, selecting the
principal `2π/5` conjugate (`0 ≤ 1 + 2(ζ + ζ⁴)`) pins `2 χ₁(ζ) = 1 + s`
with no free parameter. The archimedean evaluation at `Real.cos (2 * π / 5)` and
`Real.sqrt 5` lives in
`QOU.Transcendental.BraidKnotOctonion.IcosahedralCharacterGoldenRatioReal`.

-- Ref: [klein1888] Klein, Lectures on the Icosahedron
-/

namespace QOU.BraidsAndKnots

/-- Algebraic fifth-cyclotomic relation `Φ₅(ζ) = 1 + ζ + ζ² + ζ³ + ζ⁴ = 0`
characterising primitive fifth roots of unity. -/
def IsFifthCyclotomicRoot {R : Type*} [CommRing R] (ζ : R) : Prop :=
  1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 = 0

/-- Every root of `Φ₅` satisfies `ζ⁵ = 1`. -/
theorem pow_five_eq_one_of_fifthCyclotomic {R : Type*} [CommRing R] {ζ : R}
    (hζ : IsFifthCyclotomicRoot ζ) : ζ ^ 5 = 1 := by
  unfold IsFifthCyclotomicRoot at hζ
  linear_combination (ζ - 1) * hζ

/-- Doubled cyclotomic cosine `2 cos(2π/5) ↔ ζ + ζ⁴` on a 5-fold rotation. -/
def twoCosFifth {R : Type*} [CommRing R] (ζ : R) : R :=
  ζ + ζ ^ 4

/-- The `ℓ = 1` (`T₁`) 3-dimensional rotation character `1 + (ζ + ζ⁴)` on the
5-fold icosahedral conjugacy class. -/
def icosahedralEll1FivefoldChar {R : Type*} [CommRing R] (ζ : R) : R :=
  1 + twoCosFifth ζ

/-- **Cyclotomic golden quadratic**: in every commutative ring `R`, if
`Φ₅(ζ) = 0` then `χ₁(ζ) = 1 + ζ + ζ⁴` satisfies `χ₁(ζ)² = χ₁(ζ) + 1`. -/
theorem icosahedralEll1FivefoldChar_sq {R : Type*} [CommRing R] {ζ : R}
    (hζ : IsFifthCyclotomicRoot ζ) :
    icosahedralEll1FivefoldChar ζ ^ 2 = icosahedralEll1FivefoldChar ζ + 1 := by
  have h5 : ζ ^ 5 - 1 = 0 := sub_eq_zero.mpr (pow_five_eq_one_of_fifthCyclotomic hζ)
  unfold icosahedralEll1FivefoldChar twoCosFifth
  unfold IsFifthCyclotomicRoot at hζ
  linear_combination hζ + (ζ ^ 3 + 2) * h5

/-- Discriminant form `(2 χ₁(ζ) - 1)² = 5` in every commutative ring `R`. -/
theorem two_mul_icosahedralEll1FivefoldChar_sub_one_sq {R : Type*} [CommRing R] {ζ : R}
    (hζ : IsFifthCyclotomicRoot ζ) :
    (2 * icosahedralEll1FivefoldChar ζ - 1) ^ 2 = 5 := by
  have hsq := icosahedralEll1FivefoldChar_sq hζ
  linear_combination 4 * hsq

/-- **The `ℓ = 1` icosahedral character on the principal 5-fold cyclotomic root
equals the golden ratio `(1 + s) / 2`.**

For any ordered commutative ring `K`, fifth cyclotomic root `ζ : K` on the positive
branch `0 ≤ 1 + 2(ζ + ζ⁴)`, and nonnegative root `s : K` of `s² = 5`,
`2 (1 + (ζ + ζ⁴)) = 1 + s`. -/
theorem icosahedral_ell1_fivefold_char_eq_golden
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {ζ s : K} (hζ : IsFifthCyclotomicRoot ζ)
    (hpos : 0 ≤ 1 + 2 * (ζ + ζ ^ 4))
    (hs0 : 0 ≤ s) (hs5 : s ^ 2 = 5) :
    2 * icosahedralEll1FivefoldChar ζ = 1 + s := by
  have hdisc := two_mul_icosahedralEll1FivefoldChar_sub_one_sq hζ
  have hpos' : 0 ≤ 2 * icosahedralEll1FivefoldChar ζ - 1 := by
    unfold icosahedralEll1FivefoldChar twoCosFifth
    linarith
  have hsq_eq : (2 * icosahedralEll1FivefoldChar ζ - 1) ^ 2 = s ^ 2 :=
    hdisc.trans hs5.symm
  have hlin : 2 * icosahedralEll1FivefoldChar ζ - 1 = s :=
    (sq_eq_sq₀ hpos' hs0).mp hsq_eq
  linarith

end QOU.BraidsAndKnots
