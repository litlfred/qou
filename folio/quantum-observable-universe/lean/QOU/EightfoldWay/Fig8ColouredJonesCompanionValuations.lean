/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.EightfoldWay.KleinBringRationalJDisjointnessAndRankThreeQDiffSlopes

/-!
# The rank-3 companion of the figure-eight coloured-Jones recurrence: its `q`-order profile

Garoufalidis and Lê (Geom. Topol. 9 (2005), Section 6.2, Out[7]) give a third-order homogeneous
recurrence for the coloured Jones function `J_n` of the figure-eight knot,
`a₀ J_{n-3} + a₁ J_{n-2} + a₂ J_{n-1} + a₃ J_n = 0`, with coefficients rational in `q` and
`z = q^n`. Clearing the common denominator
`D = q³ z² (q² + z)(z² - q⁵)(z - 1)` of the monic form `aₖ / a₃` gives the polynomial operator
`P₀ σ⁰ + P₁ σ + P₂ σ² + P₃ σ³` below (`σ` the shift `n ↦ n + 1`).

Treat `z` as an element of a domain `R` with `z ≠ 0` and `z ≠ 1` (the "z-graded" reading: `z`
independent of `q`). Then:

* `P₀, P₁, P₂, P₃` have lowest `q`-orders `4, 0, 1, 3` (`fig8ColouredJones_cleared_orders`), so
  the monic operator has profile `(1, -3, -2, 0)` (`fig8ColouredJonesMonicValuations`), with
  slopes `(-4, 1, 2)`;
* that profile is not the palindromic `(0, -r, -r, 0)` for any `r`, and no gauge
  `J_n ↦ q^{a n² + b n} J_n` makes it so: the gauge shifts the profile by
  `(-9a + 3b, -4a + 2b, -a + b, 0)`, which leaves `v₀ - 3(v₁ - v₂)` fixed, and this invariant is
  `4` here and `0` for every palindromic profile (`fig8ColouredJones_no_palindromic_gauge`).

So this companion does not realise the `r = 1` profile `(0, -1, -1, 0)`. The recurrence itself is
cited data (checked exactly for `n = 4, …, 12` by
`computations/eightfold/fig8_coloured_jones_companion_valuations_probe.py`), not proved here.

-- Ref: [garoufalidis-le-2005] S. Garoufalidis & T. T. Q. Lê, Geom. Topol. 9 (2005), 1253–1293, §6.2
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.Fig8ColouredJonesCompanionValuations

open Polynomial
open QOU.EightfoldWay.KleinBringRationalJDisjointnessAndRankThreeQDiffSlopes

variable {R : Type*} [CommRing R]

/-- A polynomial `X^m · Q` with `Q(0) ≠ 0` has lowest `q`-order `m`. -/
theorem hasLowestQOrder_X_pow_mul (m : ℕ) (Q : R[X]) (hQ : Q.coeff 0 ≠ 0) :
    HasLowestQOrder (Polynomial.toLaurent (X ^ m * Q)) (m : ℤ) := by
  refine ⟨Q, hQ, ?_⟩
  rw [map_mul, Polynomial.toLaurent_X_pow, ← mul_assoc, ← LaurentPolynomial.T_add, neg_add_cancel,
    LaurentPolynomial.T_zero, one_mul]

/-- The `X^m`-free parts of the cleared coefficients (`q = X`, `z = C z`). -/
noncomputable def Q0 (z : R) : R[X] :=
  -(C (z ^ 2) * (C (z ^ 2) - X) * (X + C z) * (C z - X ^ 3))

noncomputable def Q1 (z : R) : R[X] :=
  (C (z ^ 2) - X) * (C z - X ^ 2) * (X ^ 2 + C z) *
    (X ^ 8 + X ^ 7 * C z - 2 * X ^ 6 * C z - X ^ 5 * C (z ^ 2) + X ^ 4 * C (z ^ 2)
      - X ^ 3 * C (z ^ 2) - 2 * X ^ 2 * C (z ^ 3) + X * C (z ^ 3) + C (z ^ 4))

noncomputable def Q2 (z : R) : R[X] :=
  -((C z - X) * (X + C z) * (C (z ^ 2) - X ^ 5) *
    (X ^ 4 - X ^ 3 * C (z ^ 2) - 2 * X ^ 3 * C z + X ^ 2 * C (z ^ 3) + X ^ 2 * C (z ^ 2)
      + X ^ 2 * C z - 2 * X * C (z ^ 3) - X * C (z ^ 2) + C (z ^ 4)))

noncomputable def Q3 (z : R) : R[X] :=
  C (z ^ 2) * (X ^ 2 + C z) * (C (z ^ 2) - X ^ 5) * (C z - 1)

/-- The cleared operator coefficients `Pₖ = X^{mₖ} · Qₖ`, `(m₀, m₁, m₂, m₃) = (4, 0, 1, 3)`. -/
noncomputable def P0 (z : R) : R[X] := X ^ 4 * Q0 z
noncomputable def P1 (z : R) : R[X] := X ^ 0 * Q1 z
noncomputable def P2 (z : R) : R[X] := X ^ 1 * Q2 z
noncomputable def P3 (z : R) : R[X] := X ^ 3 * Q3 z

theorem coeff_zero_C_pow (z : R) (n : ℕ) : (C z ^ n).coeff 0 = z ^ n := by
  rw [← C_pow, coeff_C_zero]

theorem Q0_coeff_zero (z : R) : (Q0 z).coeff 0 = -z ^ 6 := by
  simp [Q0, mul_coeff_zero, coeff_zero_C_pow]
  ring

theorem Q1_coeff_zero (z : R) : (Q1 z).coeff 0 = z ^ 8 := by
  simp [Q1, mul_coeff_zero, coeff_zero_C_pow]
  ring

theorem Q2_coeff_zero (z : R) : (Q2 z).coeff 0 = -z ^ 8 := by
  simp [Q2, mul_coeff_zero, coeff_zero_C_pow]
  ring

theorem Q3_coeff_zero (z : R) : (Q3 z).coeff 0 = z ^ 5 * (z - 1) := by
  simp [Q3, mul_coeff_zero, coeff_zero_C_pow]
  ring

variable [IsDomain R]

/-- **Lowest `q`-orders of the cleared operator.** For `z ≠ 0, 1` in a domain, the coefficients
`P₀, P₁, P₂, P₃` have lowest `q`-orders `4, 0, 1, 3`. -/
theorem fig8ColouredJones_cleared_orders (z : R) (hz0 : z ≠ 0) (hz1 : z ≠ 1) :
    HasLowestQOrder (Polynomial.toLaurent (P0 z)) 4 ∧
    HasLowestQOrder (Polynomial.toLaurent (P1 z)) 0 ∧
    HasLowestQOrder (Polynomial.toLaurent (P2 z)) 1 ∧
    HasLowestQOrder (Polynomial.toLaurent (P3 z)) 3 := by
  have h1 : z - 1 ≠ 0 := sub_ne_zero.mpr hz1
  refine ⟨?_, ?_, ?_, ?_⟩
  · exact hasLowestQOrder_X_pow_mul 4 _ (by rw [Q0_coeff_zero]; exact neg_ne_zero.mpr (pow_ne_zero _ hz0))
  · exact hasLowestQOrder_X_pow_mul 0 _ (by rw [Q1_coeff_zero]; exact pow_ne_zero _ hz0)
  · exact hasLowestQOrder_X_pow_mul 1 _ (by rw [Q2_coeff_zero]; exact neg_ne_zero.mpr (pow_ne_zero _ hz0))
  · exact hasLowestQOrder_X_pow_mul 3 _ (by rw [Q3_coeff_zero]; exact mul_ne_zero (pow_ne_zero _ hz0) h1)

/-- The profile of the monic operator `Pₖ / P₃`: each cleared order minus `3`. -/
def fig8ColouredJonesMonicValuations : RszValuationQuad := ⟨4 - 3, 0 - 3, 1 - 3, 3 - 3⟩

theorem fig8ColouredJonesMonicValuations_eq :
    fig8ColouredJonesMonicValuations = ⟨1, -3, -2, 0⟩ := by decide

/-- The profile after the gauge `J_n ↦ q^{a n² + b n} J_n`, kept monic: the coefficient of
`σ^k` gains `q^{-a j² + b j}` with `j = 3 - k` (`z` has `q`-order `0`). -/
def gaugeShift (V : RszValuationQuad) (a b : ℤ) : RszValuationQuad :=
  ⟨V.v0 - 9 * a + 3 * b, V.v1 - 4 * a + 2 * b, V.v2 - a + b, V.v3⟩

/-- The gauge invariant `v₀ - 3(v₁ - v₂)`. -/
def gaugeInvariant (V : RszValuationQuad) : ℤ := V.v0 - 3 * (V.v1 - V.v2)

theorem gaugeInvariant_gaugeShift (V : RszValuationQuad) (a b : ℤ) :
    gaugeInvariant (gaugeShift V a b) = gaugeInvariant V := by
  simp only [gaugeInvariant, gaugeShift]; ring

theorem gaugeInvariant_palindromic (r : ℤ) :
    gaugeInvariant (palindromicCompanionValuations r) = 0 := by
  simp [gaugeInvariant, palindromicCompanionValuations]

/-- **No gauge makes the figure-eight companion palindromic.** For all integers `a, b, r`, the
gauged monic profile is not `(0, -r, -r, 0)`; in particular the `r = 1` profile is not realised
by this companion. -/
theorem fig8ColouredJones_no_palindromic_gauge (a b r : ℤ) :
    gaugeShift fig8ColouredJonesMonicValuations a b ≠ palindromicCompanionValuations r := by
  intro h
  have := congrArg gaugeInvariant h
  rw [gaugeInvariant_gaugeShift, gaugeInvariant_palindromic] at this
  simp [gaugeInvariant, fig8ColouredJonesMonicValuations] at this

end QOU.EightfoldWay.Fig8ColouredJonesCompanionValuations
