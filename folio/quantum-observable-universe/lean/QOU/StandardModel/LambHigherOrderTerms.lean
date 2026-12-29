import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Higher-order terms of the hydrogen Lamb shift (2S₁/₂ − 2P₁/₂), as cited hypotheses

The derived chain of `QOU.StandardModel.LambSelfEnergyRealState` stops at order α(Zα)⁵.
The remaining contributions (recoil, the (Zα)⁶ self-energy and vacuum polarisation, the
two-loop terms, finite size) are taken from the CODATA 2010 hydrogen theory
(Mohr, Taylor, Newell, Rev. Mod. Phys. 84, 1527 (2012), §IV.A.1; `[codata2010]`). None of
them is derived in the model. This file states them as two conjecture classes with no
instance, so that the scorecard row that uses them ("H Lamb shift, all orders") can name
what it rests on:

* `CitedClosedFormCoefficients` — coefficients the literature gives in closed form, at
  n = 2, written over a generic commutative ring with `l` standing for ln 2, `g` for
  Euler's γ and `ψ₂` for ψ(2).
* `TabulatedLambCoefficients` — coefficients known only as published numbers from all-order
  or numerical QED calculations (CODATA 2010 Tables VI, VIII, IX, X).

The theorems derive the state differences the Lamb interval actually uses. Two of them are
not bookkeeping: the Euler constant drops out of B₆₂(2S) because ψ(2) + γ = 1, and the
A₆₁ difference is a pure ln 2 polynomial.

Ring-first: every statement is an integer-coefficient identity; no division.
Owner card 2026-12-27 16:51Z ("A. Full math PR"). Producer:
`computations/standard_model/lamb_higher_order_terms_probe.py`.
-/

namespace QOU.StandardModel.LambHigherOrderTerms

variable {R : Type*} [CommRing R]

/-- Closed-form literature coefficients at n = 2 (CODATA 2010 Eqs. 29, 31, 33, 38, 57, 58),
cleared of denominators. `l` = ln 2, `g` = γ, `ψ₂` = ψ(2). -/
class CitedClosedFormCoefficients
    (l g ψ₂ A61S A61P B62S B62P anS D60S D60P : R) : Prop where
  /-- A₆₁(2S) = 4(1 + 1/2) + (28/3) ln 2 − 4 ln 2 − 601/180 − 77/180. -/
  a61S : 180 * A61S = 1080 + 1680 * l - 720 * l - 601 - 77
  /-- A₆₁(2P₁/₂) = (1 − 2/4)(2/15 + 1/3) + (96·4 − 64)/1440. -/
  a61P : 180 * A61P = 42 + 40
  /-- B₆₂(2S) = (16/9)(71/60 − ln 2 + γ + ψ(2) − ln 2 − 1/2 + 1/16). -/
  b62S : 135 * B62S = 179 - 480 * l + 240 * (g + ψ₂)
  /-- B₆₂(2P) = (4/27)(3/4). -/
  b62P : 9 * B62P = 1
  /-- ψ(2) = 1 − γ. -/
  psi2 : ψ₂ + g = 1
  /-- a₂(S) = −2(ln 1 + 1 + 1/2 + 1 − 1/4). -/
  anS : 2 * anS = -9
  /-- D₆₀(2S) = 4 ln 2 − 7/2. -/
  d60S : 2 * D60S = 8 * l - 7
  /-- D₆₀(2P₁/₂) = (3 − 2/4) · 2/15. -/
  d60P : 3 * D60P = 1

/-- Published all-order / numerical coefficients (CODATA 2010 Tables VI, VIII, IX, X),
as exact decimal statements. -/
class TabulatedLambCoefficients
    (GS GP G1S G1P B50 B61S B61P B60S B60P : R) : Prop where
  gS : 1000000 * GS = -31185150
  gP : 100000 * GP = -97350
  g1S : 1000000 * G1S = -808872
  g1P : 1000000 * G1P = -64006
  b50 : 100000 * B50 = -2155447
  b61S : 100000000 * B61S = 4106216431
  b61P : 1000000000 * B61P = 4400847
  b60S : 10 * B60S = -662
  b60P : 10 * B60P = -16

section closedForm

variable {l g ψ₂ A61S A61P B62S B62P anS D60S D60P : R}

/-- The A₆₁ state difference entering the Lamb interval is a pure ln 2 polynomial. -/
theorem a61_diff [h : CitedClosedFormCoefficients l g ψ₂ A61S A61P B62S B62P anS D60S D60P] :
    180 * (A61S - A61P) = 320 + 960 * l := by
  linear_combination h.a61S - h.a61P

/-- Euler's constant cancels from B₆₂(2S), because ψ(2) + γ = 1. -/
theorem b62S_gamma_free [h : CitedClosedFormCoefficients l g ψ₂ A61S A61P B62S B62P anS D60S D60P] :
    135 * B62S = 419 - 480 * l := by
  linear_combination h.b62S + 240 * h.psi2

/-- The B₆₂ state difference. -/
theorem b62_diff [h : CitedClosedFormCoefficients l g ψ₂ A61S A61P B62S B62P anS D60S D60P] :
    135 * (B62S - B62P) = 404 - 480 * l := by
  linear_combination h.b62S + 240 * h.psi2 - 15 * h.b62P

/-- The D₆₀ (relativistic recoil) state difference. -/
theorem d60_diff [h : CitedClosedFormCoefficients l g ψ₂ A61S A61P B62S B62P anS D60S D60P] :
    6 * (D60S - D60P) = 24 * l - 23 := by
  linear_combination 3 * h.d60S - 2 * h.d60P

end closedForm

section tabulated

variable {GS GP G1S G1P B50 B61S B61P B60S B60P : R}

/-- The all-order self-energy constant enters the Lamb interval as G_SE(2S) − G_SE(2P₁/₂). -/
theorem gSE_diff [h : TabulatedLambCoefficients GS GP G1S G1P B50 B61S B61P B60S B60P] :
    1000000 * (GS - GP) = -30211650 := by
  linear_combination h.gS - 10 * h.gP

/-- The all-order Uehling remainder enters as G_VP(2S) − G_VP(2P₁/₂). -/
theorem gVP_diff [h : TabulatedLambCoefficients GS GP G1S G1P B50 B61S B61P B60S B60P] :
    1000000 * (G1S - G1P) = -744866 := by
  linear_combination h.g1S - h.g1P

/-- The two-loop B₆₀ state difference. -/
theorem b60_diff [h : TabulatedLambCoefficients GS GP G1S G1P B50 B61S B61P B60S B60P] :
    10 * (B60S - B60P) = -646 := by
  linear_combination h.b60S - h.b60P

end tabulated

end QOU.StandardModel.LambHigherOrderTerms
