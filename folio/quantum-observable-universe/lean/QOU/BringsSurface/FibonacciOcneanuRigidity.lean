import QOU.BringsSurface.FibonacciAtRootOfUnity
import Mathlib.RingTheory.Localization.FractionRing
import HeckeTemperleyLieb.TLFrobeniusPerronDimension

/-!
# Ocneanu rigidity for the Fibonacci and semion F-symbols

Etingof–Nikshych–Ostrik, *On fusion categories* (Ann. of Math. 162 (2005), arXiv
math/0203060, held at `library/arxiv-math-0203060v11/`), §2.7, Theorem `ocnrig`: *a fusion
category over a field of characteristic zero admits no nontrivial deformations; in particular
there are finitely many fusion categories with given fusion rules.* The proof is the vanishing
of the Davydov–Yetter cohomology `H³_DY(𝒞) = 0` (ENO §2.6 Theorem `van` with `i = 3`, proof in §7). This file
proves the statement, with no citation, in the two smallest cases that the QOU tower meets:
level `k = 3` (Fibonacci, `τ ⊗ τ = 1 ⊕ τ`) and level `k = 1` (the semion `s ⊗ s = 1`).

## Fibonacci: the deformation complex in degree three is acyclic

The twelve pentagon equations of `DegreeFiveForcing.FibPentagon` are restated over any
commutative ring as `PentagonEqs` (they are the same polynomials). The gauge group is the
rescaling of the trivalent vertex `τ ⊗ τ → τ` by a unit `λ`, which sends `(A, B, C, D, E)` to
`(A, λB, λ⁻¹C, D, E)`; its tangent direction at a solution is `(0, B, −C, 0, 0)`.

* **First order** (`fib_tangent_eq_gauge`, `fib_gauge_tangent`): a solution `(a, b, c, d, e)`
  of the linearised pentagon equations `PentagonTangent` at a Fibonacci solution is exactly
  `s · (0, B, −C, 0, 0)`: every first-order deformation is an infinitesimal gauge
  transformation. This is `H³_DY = 0` for the Fibonacci category, in the gauge-fixed
  coordinates of `FibPentagon`. `pentagon_expand` checks by `ring` that `PentagonTangent` is
  the `t`-coefficient of `PentagonEqs (A + t a) … (E + t e)`.
* **All orders** (`fib_ocneanu_rigid`): over `K⟦ħ⟧`, every solution of the twelve pentagon
  equations is a constant Fibonacci solution conjugated by a unit power series `u` acting as
  gauge. So the Fibonacci point is isolated in the space of F-symbols: no formal
  one-parameter family passes through it except gauge orbits.

## Semion (`k = 1`)

The single F-symbol `κ = F^{sss}_s` satisfies `κ² = 1` (pentagon on `(s,s,s,s)` for a
normalised 3-cocycle on `ℤ/2`); over `K⟦ħ⟧` with `2 ≠ 0` it is constant
(`semion_rigid_powerSeries`). `κ = −1` is the Kazhdan–Wenzl / Frobenius–Schur sign of
`TLSignTwist` (PR 11641): rigidity says it cannot be turned on continuously, only chosen.

## Frobenius–Perron dimension (`fib_fp_unique`, `qdim3_eq_qIntBal`)

ENO §8: the FP dimension of a simple object is the Perron–Frobenius eigenvalue of its fusion
matrix. For `τ` the two Galois conjugates of `[3]` have opposite signs in every ordered field,
and the positive one is the larger and exceeds `1`: that is `FPdim τ` (golden ratio); the
negative one is Yang–Lee, which is therefore not pseudo-unitary. `qdim3_eq_qIntBal` identifies
`[3]` here with the Temperley–Lieb level data of `TLFrobeniusPerronDimension`, where the general
level-`k` FP vector and `[k+1] = 1` are proved; `level_three_simple_current` is `[4] = 1` at
`k = 3`.

## What this says about the associator tower (Reading, cited)

The rational associator tower (`RationalAssociator/`) is an `ħ`-adic deformation of the
symmetric category `Rep 𝔰𝔩₂`. That category is not fusion (infinitely many simples), and its
Davydov–Yetter group `H³_DY(Rep 𝔤) = (Λ³𝔤)^𝔤` is one-dimensional for simple `𝔤` (Drinfeld,
Quasi-Hopf algebras, 1990; Davydov 1997): this single class is the direction `ħ` of the KZ
associator. At a fusion point (`ħ = 1/(k+2)`, semisimplified) `H³_DY = 0` (ENO). So the tower
and the Fibonacci category meet only by specialisation of `ħ` to a number, never by
deformation: the rigidity here is the structural reason behind `no_fib_pentagon_rat`
(`√5 ∉ ℚ` is the arithmetic shadow; `fib_rigid_powerSeries` was the one-variable case).
Rigidity also gives (ENO §2.7) that every fusion category is defined over
a number field: every F-symbol QOU reads off a root-of-unity fusion category is an algebraic
number, which is the categorical reason the transcendental strangler keeps them out of
`QOU/Transcendental/`.

No empirical value and no analysis enters: every statement is over a field or a power-series
ring over a field.
-/

namespace QOU.BringsSurface.FibonacciOcneanuRigidity

open QOU.BringsSurface.DegreeFiveForcing QOU.BringsSurface.FibonacciAtRootOfUnity

/-! ## The pentagon equations over a commutative ring -/

/-- The twelve pentagon equations of `FibPentagon`, over any commutative ring. -/
structure PentagonEqs {R : Type*} [CommRing R] (A B C D E : R) : Prop where
  e1 : A - B * C * E = 0
  e2 : -A * B - B * D ^ 2 + B = 0
  e3 : -A ^ 2 - B * C * D = 0
  e4 : -C * D * E + C * D = 0
  e5 : -B * C - D ^ 2 * E + E ^ 2 = 0
  e6 : -B * D * E + B * D = 0
  e7 : -A * E ^ 2 + B * C = 0
  e8 : -A * B - B * D * E = 0
  e9 : -A ^ 2 - B * C * E + 1 = 0
  e10 : -A * C - C * D * E = 0
  e11 : -B * C - D ^ 3 + D ^ 2 = 0
  e12 : -A * C - C * D ^ 2 + C = 0

/-- Over a field `PentagonEqs` is `FibPentagon`. -/
theorem pentagonEqs_iff {K : Type*} [Field K] (A B C D E : K) :
    PentagonEqs A B C D E ↔ FibPentagon A B C D E :=
  ⟨fun h => ⟨h.e1, h.e2, h.e3, h.e4, h.e5, h.e6, h.e7, h.e8, h.e9, h.e10, h.e11, h.e12⟩,
   fun h => ⟨h.e1, h.e2, h.e3, h.e4, h.e5, h.e6, h.e7, h.e8, h.e9, h.e10, h.e11, h.e12⟩⟩

/-- Ring homomorphisms carry solutions to solutions. -/
theorem PentagonEqs.map {R S : Type*} [CommRing R] [CommRing S] (f : R →+* S)
    {A B C D E : R} (h : PentagonEqs A B C D E) :
    PentagonEqs (f A) (f B) (f C) (f D) (f E) := by
  constructor
  · simpa using congrArg f h.e1
  · simpa using congrArg f h.e2
  · simpa using congrArg f h.e3
  · simpa using congrArg f h.e4
  · simpa using congrArg f h.e5
  · simpa using congrArg f h.e6
  · simpa using congrArg f h.e7
  · simpa using congrArg f h.e8
  · simpa using congrArg f h.e9
  · simpa using congrArg f h.e10
  · simpa using congrArg f h.e11
  · simpa using congrArg f h.e12

/-! ## First order: the tangent space is the gauge direction -/

/-- The linearised pentagon equations at `(A, B, C, D, E)` in the direction
`(a, b, c, d, e)`: the `t`-coefficients of `PentagonEqs (A + t a) … (E + t e)`
(`pentagon_expand`). -/
structure PentagonTangent {R : Type*} [CommRing R] (A B C D E a b c d e : R) : Prop where
  l1 : -B*C*e - B*E*c - C*E*b + a = 0
  l2 : -A*b - 2*B*D*d - B*a - D^2*b + b = 0
  l3 : -2*A*a - B*C*d - B*D*c - C*D*b = 0
  l4 : -C*D*e - C*E*d + C*d - D*E*c + D*c = 0
  l5 : -B*c - C*b - D^2*e - 2*D*E*d + 2*E*e = 0
  l6 : -B*D*e - B*E*d + B*d - D*E*b + D*b = 0
  l7 : -2*A*E*e + B*c + C*b - E^2*a = 0
  l8 : -A*b - B*D*e - B*E*d - B*a - D*E*b = 0
  l9 : -2*A*a - B*C*e - B*E*c - C*E*b = 0
  l10 : -A*c - C*D*e - C*E*d - C*a - D*E*c = 0
  l11 : -B*c - C*b - 3*D^2*d + 2*D*d = 0
  l12 : -A*c - 2*C*D*d - C*a - D^2*c + c = 0

/-- `PentagonTangent` is the first-order part of the pentagon equations: each equation at
`(A + t a, …, E + t e)` is its value at `(A, …, E)`, plus `t` times the tangent equation, plus
`t²` times a remainder. Checked by `ring`. -/
theorem pentagon_expand {R : Type*} [CommRing R] (A B C D E a b c d e t : R) :
    ((A + t * a) - (B + t * b)*(C + t * c)*(E + t * e)) = (A - B*C*E) + t * (-B*C*e - B*E*c - C*E*b + a) + t ^ 2 * (-B*c*e - C*b*e - E*b*c - b*c*e*t) ∧
    (-(A + t * a)*(B + t * b) - (B + t * b)*(D + t * d)^2 + (B + t * b)) = (-A*B - B*D^2 + B) + t * (-A*b - 2*B*D*d - B*a - D^2*b + b) + t ^ 2 * (-B*d^2 - 2*D*b*d - a*b - b*d^2*t) ∧
    (-(A + t * a)^2 - (B + t * b)*(C + t * c)*(D + t * d)) = (-A^2 - B*C*D) + t * (-2*A*a - B*C*d - B*D*c - C*D*b) + t ^ 2 * (-B*c*d - C*b*d - D*b*c - a^2 - b*c*d*t) ∧
    (-(C + t * c)*(D + t * d)*(E + t * e) + (C + t * c)*(D + t * d)) = (-C*D*E + C*D) + t * (-C*D*e - C*E*d + C*d - D*E*c + D*c) + t ^ 2 * (-C*d*e - D*c*e - E*c*d - c*d*e*t + c*d) ∧
    (-(B + t * b)*(C + t * c) - (D + t * d)^2*(E + t * e) + (E + t * e)^2) = (-B*C - D^2*E + E^2) + t * (-B*c - C*b - D^2*e - 2*D*E*d + 2*E*e) + t ^ 2 * (-2*D*d*e - E*d^2 - b*c - d^2*e*t + e^2) ∧
    (-(B + t * b)*(D + t * d)*(E + t * e) + (B + t * b)*(D + t * d)) = (-B*D*E + B*D) + t * (-B*D*e - B*E*d + B*d - D*E*b + D*b) + t ^ 2 * (-B*d*e - D*b*e - E*b*d - b*d*e*t + b*d) ∧
    (-(A + t * a)*(E + t * e)^2 + (B + t * b)*(C + t * c)) = (-A*E^2 + B*C) + t * (-2*A*E*e + B*c + C*b - E^2*a) + t ^ 2 * (-A*e^2 - 2*E*a*e - a*e^2*t + b*c) ∧
    (-(A + t * a)*(B + t * b) - (B + t * b)*(D + t * d)*(E + t * e)) = (-A*B - B*D*E) + t * (-A*b - B*D*e - B*E*d - B*a - D*E*b) + t ^ 2 * (-B*d*e - D*b*e - E*b*d - a*b - b*d*e*t) ∧
    (-(A + t * a)^2 - (B + t * b)*(C + t * c)*(E + t * e) + 1) = (-A^2 - B*C*E + 1) + t * (-2*A*a - B*C*e - B*E*c - C*E*b) + t ^ 2 * (-B*c*e - C*b*e - E*b*c - a^2 - b*c*e*t) ∧
    (-(A + t * a)*(C + t * c) - (C + t * c)*(D + t * d)*(E + t * e)) = (-A*C - C*D*E) + t * (-A*c - C*D*e - C*E*d - C*a - D*E*c) + t ^ 2 * (-C*d*e - D*c*e - E*c*d - a*c - c*d*e*t) ∧
    (-(B + t * b)*(C + t * c) - (D + t * d)^3 + (D + t * d)^2) = (-B*C - D^3 + D^2) + t * (-B*c - C*b - 3*D^2*d + 2*D*d) + t ^ 2 * (-3*D*d^2 - b*c - d^3*t + d^2) ∧
    (-(A + t * a)*(C + t * c) - (C + t * c)*(D + t * d)^2 + (C + t * c)) = (-A*C - C*D^2 + C) + t * (-A*c - 2*C*D*d - C*a - D^2*c + c) + t ^ 2 * (-C*d^2 - 2*D*c*d - a*c - c*d^2*t) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> ring

section Field

variable {K : Type*} [Field K]

/-- **Davydov–Yetter vanishing for Fibonacci, first order.** At a Fibonacci solution, in
characteristic `≠ 5`, every first-order deformation has `a = d = e = 0` and is the gauge
tangent `s · (B, −C)` in the `(b, c)` slots. -/
theorem fib_tangent_eq_gauge (h5 : (5 : K) ≠ 0) {A B C D E a b c d e : K}
    (h : FibPentagon A B C D E) (ht : PentagonTangent A B C D E a b c d e) :
    a = 0 ∧ d = 0 ∧ e = 0 ∧ ∃ s : K, b = s * B ∧ c = -(s * C) := by
  obtain ⟨hE, hA, hD, hBC⟩ := (fib_pentagon_iff A B C D E).mp h
  subst hE hD
  have hA0 : A ≠ 0 := by rintro rfl; norm_num at hA
  have hB0 : B ≠ 0 := by rintro rfl; apply hA0; rw [← hBC]; ring
  have hC0 : C ≠ 0 := by rintro rfl; apply hA0; rw [← hBC]; ring
  have h2A : 2 * A + 1 ≠ 0 := by
    intro h0; apply h5; linear_combination (2 * A + 1) * h0 - 4 * hA
  have ha : a = 0 := by
    have : (2 * A + 1) * a = 0 := by linear_combination ht.l1 - ht.l9
    exact (mul_eq_zero.mp this).resolve_left h2A
  subst ha
  have he : e = 0 := by
    have : (C * A) * e = 0 := by linear_combination ht.l4
    exact (mul_eq_zero.mp this).resolve_left (mul_ne_zero hC0 hA0)
  subst he
  have hg : B * c + C * b = 0 := by linear_combination -ht.l1
  have hd : d = 0 := by
    have : A * d = 0 := by linear_combination -ht.l3 + A * hg - d * hBC
    exact (mul_eq_zero.mp this).resolve_left hA0
  refine ⟨rfl, hd, rfl, b / B, by field_simp, ?_⟩
  field_simp
  linear_combination hg

/-- Conversely the gauge direction `(0, s B, −s C, 0, 0)` solves the linearised equations at any
solution. Together with `fib_tangent_eq_gauge`: tangent space = gauge orbit tangent. -/
theorem fib_gauge_tangent {A B C D E : K} (h : FibPentagon A B C D E) (s : K) :
    PentagonTangent A B C D E 0 (s * B) (-(s * C)) 0 0 := by
  constructor
  · ring
  · linear_combination s * h.e2
  · ring
  · linear_combination -s * h.e4
  · ring
  · linear_combination s * h.e6
  · ring
  · linear_combination s * h.e8
  · ring
  · linear_combination -s * h.e10
  · ring
  · linear_combination -s * h.e12

/-! ## All orders: every formal deformation is a gauge orbit -/

open PowerSeries in
/-- **Ocneanu rigidity for Fibonacci, all orders.** In characteristic `≠ 5`, any solution of the
twelve pentagon equations over `K⟦ħ⟧` is a constant solution `(a, b, c, −a, 1)` of
`FibPentagon` up to the gauge `B ↦ u B`, `C ↦ u⁻¹ C` by a unit power series `u`. -/
theorem fib_ocneanu_rigid (h5 : (5 : K) ≠ 0) {A B C D E : K⟦X⟧}
    (h : PentagonEqs A B C D E) :
    ∃ (u : (K⟦X⟧)ˣ) (a b c : K), FibPentagon a b c (-a) 1 ∧
      A = PowerSeries.C a ∧ B = u * PowerSeries.C b ∧ C = ↑u⁻¹ * PowerSeries.C c ∧
      D = PowerSeries.C (-a) ∧ E = 1 := by
  let L := FractionRing K⟦X⟧
  have hinj : Function.Injective (algebraMap K⟦X⟧ L) := IsFractionRing.injective _ _
  obtain ⟨hE, hA, hD, hBC⟩ := (fib_pentagon_iff _ _ _ _ _).mp
    ((pentagonEqs_iff _ _ _ _ _).mp (h.map (algebraMap K⟦X⟧ L)))
  have hE' : E = 1 := hinj (by rw [hE, map_one])
  have hA' : A ^ 2 + A = 1 := hinj (by rw [map_add, map_pow, hA, map_one])
  have hD' : D = -A := hinj (by rw [hD, map_neg])
  have hBC' : B * C = A := hinj (by rw [map_mul, hBC])
  have hAc : A = PowerSeries.C (constantCoeff A) := fib_rigid_powerSeries h5 A hA'
  set a := constantCoeff A with ha_def
  set b := constantCoeff B with hb_def
  set c := constantCoeff C with hc_def
  have ha : a ^ 2 + a = 1 := by
    have := congrArg constantCoeff hA'
    simpa [map_add, map_pow] using this
  have hbc : b * c = a := by
    have := congrArg constantCoeff hBC'
    simpa using this
  have ha0 : a ≠ 0 := by rintro h0; rw [h0] at ha; norm_num at ha
  have hb0 : b ≠ 0 := by rintro h0; apply ha0; rw [← hbc, h0, zero_mul]
  have hu : IsUnit (B * PowerSeries.C b⁻¹) := by
    rw [PowerSeries.isUnit_iff_constantCoeff, map_mul, constantCoeff_C, ← hb_def,
      mul_inv_cancel₀ hb0]
    exact isUnit_one
  refine ⟨hu.unit, a, b, c, (fib_pentagon_iff _ _ _ _ _).mpr ⟨rfl, ha, rfl, hbc⟩, hAc, ?_, ?_,
    by rw [hD', hAc, map_neg], hE'⟩
  · rw [IsUnit.unit_spec, mul_assoc, ← map_mul, inv_mul_cancel₀ hb0, map_one, mul_one]
  · rw [Units.eq_inv_mul_iff_mul_eq, IsUnit.unit_spec, mul_comm B, mul_assoc, hBC', hAc,
      ← map_mul, ← hbc]
    congr 1
    field_simp

/-! ## Semion (`k = 1`) -/

open PowerSeries in
/-- **Ocneanu rigidity for the semion.** In characteristic `≠ 2`, a power series `κ` with
`κ² = 1` is constant: the sign `κ = F^{sss}_s = ±1` has no deformation. -/
theorem semion_rigid_powerSeries (h2 : (2 : K) ≠ 0) (κ : K⟦X⟧) (hκ : κ ^ 2 = 1) :
    κ = PowerSeries.C (PowerSeries.constantCoeff κ) := by
  set k0 := PowerSeries.constantCoeff κ with hk0
  have hk : k0 ^ 2 = 1 := by
    have := congrArg PowerSeries.constantCoeff hκ
    simpa using this
  have hfac : (κ - PowerSeries.C k0) * (κ + PowerSeries.C k0) = 0 := by
    have e : (κ - PowerSeries.C k0) * (κ + PowerSeries.C k0) = κ ^ 2 - PowerSeries.C (k0 ^ 2) := by
      simp only [map_pow]; ring
    rw [e, hκ, hk, map_one, sub_self]
  have hne : κ + PowerSeries.C k0 ≠ 0 := by
    intro h0
    have := congrArg PowerSeries.constantCoeff h0
    simp only [map_add, PowerSeries.constantCoeff_C, map_zero, ← hk0] at this
    apply h2
    linear_combination k0 * this - 2 * hk
  exact sub_eq_zero.mp ((mul_eq_zero.mp hfac).resolve_right hne)

/-! ## Frobenius–Perron dimension of `τ`: the positive Galois conjugate -/

/-- **FP dimension of Fibonacci in an ordered field.** The two Galois conjugates `x, y` of `[3]`
(`qdim3_galois_pair`: `x + y = 1`, `x y = −1`) have opposite signs, and the positive one exceeds
`1` and the other: it is the Frobenius–Perron dimension (golden ratio); the negative one is the
Yang–Lee value. Holds in every ordered field, archimedean or not. -/
theorem fib_fp_unique {L : Type*} [Field L] [LinearOrder L] [IsStrictOrderedRing L] {x y : L}
    (hs : x + y = 1) (hp : x * y = -1) : (0 < x ↔ y < 0) ∧ (0 < x → 1 < x ∧ y < x) := by
  have hy : y = 1 - x := by linear_combination hs
  subst hy
  refine ⟨⟨fun hx => by nlinarith, fun hy => by nlinarith⟩, fun hx => ?_⟩
  have : 1 - x < 0 := by nlinarith
  constructor <;> linarith

/-- `[3]` of `FibonacciAtRootOfUnity` is the balanced quantum integer `[3]` of the
Temperley–Lieb level data (`qIntBal`), with `ζ = q` there and `q²` here. -/
theorem qdim3_eq_qIntBal (q : Kˣ) :
    qdim3 ((q : K) ^ 2) = QOU.HeckeTemperleyLieb.TLRootOfUnity.qIntBal q 3 := by
  have huv : (q : K) * ((q⁻¹ : Kˣ) : K) = 1 := Units.mul_inv q
  have hq : (q : K) ≠ 0 := q.ne_zero
  have hi : ((q⁻¹ : Kˣ) : K) = (q : K)⁻¹ := by rw [Units.val_inv_eq_inv_val]
  simp only [qdim3, QOU.HeckeTemperleyLieb.TLRootOfUnity.qIntBal, hi, zpow_natCast,
    Units.val_pow_eq_pow_val, Nat.cast_ofNat]
  have h2 : (((q ^ (2 : ℤ)) : Kˣ) : K) = (q : K) ^ 2 := by
    rw [show (2 : ℤ) = ((2 : ℕ) : ℤ) from rfl, zpow_natCast, Units.val_pow_eq_pow_val]
  simp only [h2]
  field_simp
  ring

/-- **Level three, simple current.** At a primitive tenth root `q` (`k = 3`), `[4] = 1`: the
object `f_3` is invertible, and `f_2 = f_3 ⊗ f_1` (`τ` times the semion). This is the
factorisation of the `k = 3` quotient into the Fibonacci part and the semion part. -/
theorem level_three_simple_current [IsDomain K] {q : Kˣ} (hq : IsPrimitiveRoot q 10) :
    QOU.HeckeTemperleyLieb.TLRootOfUnity.qIntBal q 4 = 1 :=
  QOU.HeckeTemperleyLieb.TLFrobeniusPerron.qIntBal_simple_current 3 hq

end Field

end QOU.BringsSurface.FibonacciOcneanuRigidity
