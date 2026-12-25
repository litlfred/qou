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
* **All orders** (`fib_ocneanu_rigid`): over `R⟦ħ⟧` (`R` an integral domain, `5 ≠ 0`), every solution of the twelve pentagon
  equations is a constant Fibonacci solution conjugated by a unit power series `u` acting as
  gauge. So the Fibonacci point is isolated in the space of F-symbols: no formal
  one-parameter family passes through it except gauge orbits.

## Semion (`k = 1`)

The single F-symbol `κ = F^{sss}_s` satisfies `κ² = 1` (pentagon on `(s,s,s,s)` for a
normalised 3-cocycle on `ℤ/2`); over `R⟦ħ⟧`, `R` a domain with `2 ≠ 0`, it is constant
(`semion_rigid_powerSeries`). `κ = −1` is the Kazhdan–Wenzl / Frobenius–Schur sign of
`TLSignTwist` (PR 11641): rigidity says it cannot be turned on continuously, only chosen.

## Frobenius–Perron dimension (`fib_fp_unique`)

ENO §8: the FP dimension of a simple object is the Perron–Frobenius eigenvalue of its fusion
matrix. For `τ` the two Galois conjugates of `[3]` have opposite signs in every ordered field,
and the positive one is the larger and exceeds `1`: that is `FPdim τ` (golden ratio); the
negative one is Yang–Lee, which is therefore not pseudo-unitary. The Temperley–Lieb level data of `TLFrobeniusPerronDimension` (with `[3] = qIntBal q 3`, `ζ = q²`)
carry the general level-`k` FP vector and `[k+1] = 1`; `level_three_simple_current` is `[4] = 1` at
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

No empirical value and no analysis enters: every statement is over an integral domain (with
`5 ≠ 0` or `2 ≠ 0`), a power-series ring over one, or an ordered commutative ring.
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

section Domain

variable {R : Type*} [CommRing R] [IsDomain R]

/-- **The pentagon solutions over an integral domain**: `E = 1`, `A² + A = 1`, `D = −A`,
`B C = A` (`DegreeFiveForcing.fib_pentagon_iff`, applied in the fraction field). -/
theorem fib_reduce {A B C D E : R} (h : PentagonEqs A B C D E) :
    E = 1 ∧ A ^ 2 + A = 1 ∧ D = -A ∧ B * C = A := by
  let L := FractionRing R
  have hinj : Function.Injective (algebraMap R L) := IsFractionRing.injective _ _
  have hm := h.map (algebraMap R L)
  obtain ⟨hE, hA, hD, hBC⟩ := (fib_pentagon_iff _ _ _ _ _).mp
    ⟨hm.e1, hm.e2, hm.e3, hm.e4, hm.e5, hm.e6, hm.e7, hm.e8, hm.e9, hm.e10, hm.e11, hm.e12⟩
  refine ⟨hinj (by rw [hE, map_one]), hinj (by rw [map_add, map_pow, hA, map_one]),
    hinj (by rw [hD, map_neg]), hinj (by rw [map_mul, hBC])⟩

omit [IsDomain R] in
/-- Conversely `(a, b, c, −a, 1)` with `a² + a = 1`, `b c = a` solves the twelve equations. -/
theorem pentagonEqs_of {a b c : R} (ha : a ^ 2 + a = 1) (hbc : b * c = a) :
    PentagonEqs a b c (-a) 1 := by
  constructor
  · linear_combination -hbc
  · linear_combination -b * ha
  · linear_combination a * hbc
  · ring
  · linear_combination -hbc - ha
  · ring
  · linear_combination hbc
  · ring
  · linear_combination -hbc - ha
  · ring
  · linear_combination -hbc + a * ha
  · linear_combination -c * ha

/-- **Davydov–Yetter vanishing for Fibonacci, first order.** At a Fibonacci solution, with
`5 ≠ 0`, every first-order deformation has `a = d = e = 0` and `B c + C b = 0`: it is the gauge
tangent `s · (B, −C)` (with `s = b / B` in the fraction field). -/
theorem fib_tangent_eq_gauge (h5 : (5 : R) ≠ 0) {A B C D E a b c d e : R}
    (h : PentagonEqs A B C D E) (ht : PentagonTangent A B C D E a b c d e) :
    a = 0 ∧ d = 0 ∧ e = 0 ∧ B * c + C * b = 0 := by
  obtain ⟨hE, hA, hD, hBC⟩ := fib_reduce h
  subst hE hD
  have hA0 : A ≠ 0 := by rintro rfl; norm_num at hA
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
  exact ⟨rfl, hd, rfl, hg⟩

omit [IsDomain R] in
/-- Conversely the gauge direction `(0, s B, −s C, 0, 0)` solves the linearised equations at any
solution. Together with `fib_tangent_eq_gauge`: tangent space = gauge orbit tangent. -/
theorem fib_gauge_tangent {A B C D E : R} (h : PentagonEqs A B C D E) (s : R) :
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

/-- **Golden rigidity over a domain**: if `5 ≠ 0`, a power series with `A² + A = 1` is constant. -/
theorem golden_rigid (h5 : (5 : R) ≠ 0) (A : PowerSeries R) (hA : A ^ 2 + A = 1) :
    A = PowerSeries.C (PowerSeries.constantCoeff A) := by
  set a := PowerSeries.constantCoeff A with ha_def
  have ha : a ^ 2 + a = 1 := by
    have := congrArg PowerSeries.constantCoeff hA
    simpa using this
  have hfac : (A - PowerSeries.C a) * (A + PowerSeries.C a + 1) = 0 := by
    have e : (A - PowerSeries.C a) * (A + PowerSeries.C a + 1) =
        (A ^ 2 + A) - PowerSeries.C (a ^ 2 + a) := by simp only [map_add, map_pow]; ring
    rw [e, hA, ha, map_one, sub_self]
  have hne : A + PowerSeries.C a + 1 ≠ 0 := by
    intro h0
    have := congrArg PowerSeries.constantCoeff h0
    simp only [map_add, PowerSeries.constantCoeff_C, map_one, map_zero, ← ha_def] at this
    apply h5
    linear_combination (2 * a + 1) * this - 4 * ha
  exact sub_eq_zero.mp ((mul_eq_zero.mp hfac).resolve_right hne)

/-- **Ocneanu rigidity for Fibonacci, all orders.** If `5 ≠ 0`, any solution of the twelve
pentagon equations over `R⟦ħ⟧` is a constant solution `(a, b, c, −a, 1)` up to the gauge
`B ↦ u B`, `C ↦ u⁻¹ C` by a unit power series `u`. -/
theorem fib_ocneanu_rigid (h5 : (5 : R) ≠ 0) {A B C D E : PowerSeries R}
    (h : PentagonEqs A B C D E) :
    ∃ (u : (PowerSeries R)ˣ) (a b c : R), PentagonEqs a b c (-a) 1 ∧
      A = PowerSeries.C a ∧ B = u * PowerSeries.C b ∧ C = ↑u⁻¹ * PowerSeries.C c ∧
      D = PowerSeries.C (-a) ∧ E = 1 := by
  obtain ⟨hE', hA', hD', hBC'⟩ := fib_reduce h
  have hAc := golden_rigid h5 A hA'
  set a := PowerSeries.constantCoeff A with ha_def
  set b := PowerSeries.constantCoeff B with hb_def
  set c := PowerSeries.constantCoeff C with hc_def
  have ha : a ^ 2 + a = 1 := by
    have := congrArg PowerSeries.constantCoeff hA'
    simpa using this
  have hbc : b * c = a := by
    have := congrArg PowerSeries.constantCoeff hBC'
    simpa using this
  have hbu : IsUnit b := IsUnit.of_mul_eq_one (a := b) (c * (a + 1)) (by
    linear_combination (a + 1) * hbc + ha)
  set bi : R := ↑hbu.unit⁻¹ with hbi
  have hbbi : b * bi = 1 := hbu.mul_val_inv
  have hu : IsUnit (B * PowerSeries.C bi) := by
    rw [PowerSeries.isUnit_iff_constantCoeff, map_mul, PowerSeries.constantCoeff_C, ← hb_def,
      hbbi]
    exact isUnit_one
  refine ⟨hu.unit, a, b, c, pentagonEqs_of ha hbc, hAc, ?_, ?_,
    by rw [hD', hAc, map_neg], hE'⟩
  · rw [IsUnit.unit_spec, mul_assoc, ← map_mul, mul_comm bi, hbbi, map_one, mul_one]
  · rw [Units.eq_inv_mul_iff_mul_eq, IsUnit.unit_spec, mul_comm B, mul_assoc, hBC', hAc,
      ← map_mul, ← hbc]
    congr 1
    linear_combination c * hbbi

/-- **Ocneanu rigidity for the semion.** If `2 ≠ 0`, a power series `κ` with `κ² = 1` is
constant: the sign `κ = F^{sss}_s = ±1` has no deformation. -/
theorem semion_rigid_powerSeries (h2 : (2 : R) ≠ 0) (κ : PowerSeries R) (hκ : κ ^ 2 = 1) :
    κ = PowerSeries.C (PowerSeries.constantCoeff κ) := by
  set k0 := PowerSeries.constantCoeff κ with hk0
  have hk : k0 ^ 2 = 1 := by
    have := congrArg PowerSeries.constantCoeff hκ
    simpa using this
  have hfac : (κ - PowerSeries.C k0) * (κ + PowerSeries.C k0) = 0 := by
    have e : (κ - PowerSeries.C k0) * (κ + PowerSeries.C k0) =
        κ ^ 2 - PowerSeries.C (k0 ^ 2) := by
      simp only [map_pow]; ring
    rw [e, hκ, hk, map_one, sub_self]
  have hne : κ + PowerSeries.C k0 ≠ 0 := by
    intro h0
    have := congrArg PowerSeries.constantCoeff h0
    simp only [map_add, PowerSeries.constantCoeff_C, map_zero, ← hk0] at this
    apply h2
    linear_combination k0 * this - 2 * hk
  exact sub_eq_zero.mp ((mul_eq_zero.mp hfac).resolve_right hne)

omit [IsDomain R] in
/-- **Level three, simple current.** Over any commutative ring, at a regular tenth root `q` (`k = 3`), `[4] = 1`: the
object `f_3` is invertible, and `f_2 = f_3 ⊗ f_1` (`τ` times the semion). This is the
factorisation of the `k = 3` quotient into the Fibonacci part and the semion part. -/
theorem level_three_simple_current {q : Rˣ} (hq : MathlibExt.RegularRoot q 10) :
    QOU.HeckeTemperleyLieb.TLRootOfUnity.qIntBal q 4 = 1 :=
  QOU.HeckeTemperleyLieb.TLFrobeniusPerron.qIntBal_simple_current 3 hq

end Domain

/-! ## Frobenius–Perron dimension of `τ`: the positive Galois conjugate -/

/-- **FP dimension of Fibonacci in an ordered ring.** The two Galois conjugates `x, y` of `[3]`
(`qdim3_galois_pair`: `x + y = 1`, `x y = −1`) have opposite signs, and the positive one exceeds
`1` and the other: it is the Frobenius–Perron dimension (golden ratio); the negative one is the
Yang–Lee value. Holds in every ordered commutative ring, archimedean or not. -/
theorem fib_fp_unique {L : Type*} [CommRing L] [LinearOrder L] [IsStrictOrderedRing L] {x y : L}
    (hs : x + y = 1) (hp : x * y = -1) : (0 < x ↔ y < 0) ∧ (0 < x → 1 < x ∧ y < x) := by
  have hy : y = 1 - x := by linear_combination hs
  subst hy
  refine ⟨⟨fun hx => by nlinarith, fun hy => by nlinarith⟩, fun hx => ?_⟩
  have : 1 - x < 0 := by nlinarith
  constructor <;> linarith

end QOU.BringsSurface.FibonacciOcneanuRigidity
