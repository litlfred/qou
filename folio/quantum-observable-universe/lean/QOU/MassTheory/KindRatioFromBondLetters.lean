/-
Copyright (c) 2026 litlfred. All rights reserved.

# The kind-ratio `ρ_pp` in closed form, from the derived bond letters

`QOU.Mass.KindDependentBondBreaksIntegrality` states a target and a direction of
use, verbatim:

    rho_pp  =  1 + rMeasured  =  2433859 / 1483044  ≈  1.64112

`qou-qqm4` closed on 2026-09-13 (`QOU.Hecke.BondLetterIdentification`, sorry-free):
the interior bond factor is `b(t) = z − h·t` for **every** `t`, with `t = 0` at
`pp`, `t = 1` at `nn`, and `t = 1/2 − δ/4` at the production `pn` letter.  This
file supplies the left-hand side over any `[CommRing R] [Invertible (2 : R)]
[Invertible (3 : R)]`.

## What is proved here

With `P q = q¹⁰ − 2q⁹ + 7q⁸ − 2q⁶ + 4q⁵ + 4q⁴ + q² − 2q + 1`:

* `bPN_eq` — the production `pn` factor is `P q · (12 q⁵ (q²+1))⁻¹`.
* `rhoPP_eq` — `ρ_pp = b_pp · b_pn⁻¹ = 12 q⁸ · (P q)⁻¹`.
* `rhoNN_eq` — `ρ_nn = b_nn · b_pn⁻¹ = 12 q⁴ · (P q)⁻¹`.
* `rho_pp_div_rho_nn` — their ratio is `q⁴`.

Probe: `computations/qbeta/kind_dependent_rho_pp_derived_check.py` (5/5).

-- Ref: [leitner2026] docs/audits/2026-09-05-binding-gap-groupoids-derived-categories-full-tower.md
-/
import Mathlib.Algebra.Group.Units.Defs
import Mathlib.Tactic
import QOU.Core.QStep

namespace QOU.Mass.KindRatioFromBondLetters

variable {R : Type*} [CommRing R] [Invertible (2 : R)] [Invertible (3 : R)]

/-- The convention-D Markov parameter `z = q³·(q²+1)⁻¹` (`u = q² + 1`). -/
def zD (q u : Rˣ) : R := (q : R) ^ 3 * (↑u⁻¹ : R)

/-- The Hecke quadratic constant `h = q − q⁻¹`. -/
def hq (q : Rˣ) : R := QStep.stepTwo (q : R) (↑q⁻¹ : R)

/-- The substrate flavour split `δ = (q−1)²(1 − q⁻⁴)·3⁻¹`. -/
def flavorDelta (q : Rˣ) : R := ((q : R) - 1) ^ 2 * (1 - (↑q⁻¹ : R) ^ 4) * ⅟(3 : R)

/-- The production `pn` mixing weight, ctype `averaged_weighted`. -/
def tPN (q : Rˣ) : R := ⅟(2 : R) - flavorDelta q * ⅟(2 : R) ^ 2

/-- `b_pp` — the `pp` bond factor at `t = 0`. -/
def bPP (q u : Rˣ) : R := zD q u

/-- `b_pn` — the production `pn` bond factor at `t = 1/2 − δ/4`. -/
def bPN (q u : Rˣ) : R := zD q u - hq q * tPN q

/-- `b_nn` — the `nn` bond factor at `t = 1`. -/
def bNN (q u : Rˣ) : R := zD q u - hq q

/-- The degree-10 numerator that `qbeta_bond_factors_derived_probe` extracted. -/
def bondPoly (q : R) : R :=
  q ^ 10 - 2 * q ^ 9 + 7 * q ^ 8 - 2 * q ^ 6 + 4 * q ^ 5 + 4 * q ^ 4
    + q ^ 2 - 2 * q + 1

/-- Explicit unit inverse of `bPN q u` when `(u : R) = q² + 1` and `(p : R) = bondPoly q`. -/
def bPNInv (q u p : Rˣ) : R := 12 * (q : R) ^ 5 * (u : R) * (↑p⁻¹ : R)

/-- **The derived `pn` letter IS the corpus's extracted constant.** -/
theorem bPN_eq (q u : Rˣ) (hu : (u : R) = (q : R) ^ 2 + 1) :
    bPN q u = bondPoly (q : R) * (⅟(3 : R) * ⅟(2 : R) ^ 2 * (↑q⁻¹ : R) ^ 5 * (↑u⁻¹ : R)) := by
  have h2 : (2 : R) * ⅟(2 : R) = 1 := mul_invOf_self (2 : R)
  have h3 : (3 : R) * ⅟(3 : R) = 1 := mul_invOf_self (3 : R)
  have hqi : (q : R) * (↑q⁻¹ : R) = 1 := q.mul_inv
  have hDDi : (⅟(3 : R) * ⅟(2 : R) ^ 2 * (↑q⁻¹ : R) ^ 5 * (↑u⁻¹ : R)) *
      (12 * (q : R) ^ 5 * (u : R)) = 1 := by
    calc (⅟(3 : R) * ⅟(2 : R) ^ 2 * (↑q⁻¹ : R) ^ 5 * (↑u⁻¹ : R)) * (12 * (q : R) ^ 5 * (u : R))
        = ((3 : R) * ⅟(3 : R)) * ((2 : R) * ⅟(2 : R)) ^ 2 *
            ((q : R) * (↑q⁻¹ : R)) ^ 5 * ((u : R) * (↑u⁻¹ : R)) := by ring
      _ = 1 := by rw [h3, h2, hqi, u.mul_inv]; ring
  have h12t : (12 : R) * tPN q = 6 - ((q : R) - 1) ^ 2 * (1 - (↑q⁻¹ : R) ^ 4) := by
    unfold tPN flavorDelta
    have h4 : (4 : R) * ⅟(2 : R) ^ 2 = 1 := by
      calc (4 : R) * ⅟(2 : R) ^ 2 = ((2 : R) * ⅟(2 : R)) ^ 2 := by ring
        _ = 1 := by rw [h2, one_pow]
    calc (12 : R) * (⅟(2 : R) - ((q : R) - 1) ^ 2 * (1 - (↑q⁻¹ : R) ^ 4) * ⅟(3 : R) * ⅟(2 : R) ^ 2)
        = 6 * ((2 : R) * ⅟(2 : R)) -
            ((q : R) - 1) ^ 2 * (1 - (↑q⁻¹ : R) ^ 4) * ((3 : R) * ⅟(3 : R)) *
              ((4 : R) * ⅟(2 : R) ^ 2) := by ring
      _ = 6 - ((q : R) - 1) ^ 2 * (1 - (↑q⁻¹ : R) ^ 4) := by rw [h2, h3, h4]; ring
  have hq5 : hq q * (q : R) ^ 5 = (q : R) ^ 6 - (q : R) ^ 4 := by
    unfold hq QStep.stepTwo
    linear_combination (-(q : R) ^ 4) * hqi
  have hq64 : ((q : R) ^ 6 - (q : R) ^ 4) * (1 - (↑q⁻¹ : R) ^ 4) =
      ((q : R) ^ 2 - 1) * ((q : R) ^ 4 - 1) := by
    have hqi4 : (q : R) ^ 4 * (↑q⁻¹ : R) ^ 4 = 1 := by
      calc (q : R) ^ 4 * (↑q⁻¹ : R) ^ 4 = ((q : R) * (↑q⁻¹ : R)) ^ 4 := by ring
        _ = 1 := by rw [hqi, one_pow]
    calc ((q : R) ^ 6 - (q : R) ^ 4) * (1 - (↑q⁻¹ : R) ^ 4)
        = (q : R) ^ 6 - (q : R) ^ 4 - ((q : R) ^ 2 - 1) * ((q : R) ^ 4 * (↑q⁻¹ : R) ^ 4) := by
            ring
      _ = ((q : R) ^ 2 - 1) * ((q : R) ^ 4 - 1) := by rw [hqi4]; ring
  have hmul : (12 * (q : R) ^ 5 * (u : R)) * bPN q u = bondPoly (q : R) := by
    unfold bPN zD
    calc (12 * (q : R) ^ 5 * (u : R)) * ((q : R) ^ 3 * (↑u⁻¹ : R) - hq q * tPN q)
        = 12 * (q : R) ^ 8 * ((u : R) * (↑u⁻¹ : R)) -
            (u : R) * (hq q * (q : R) ^ 5) * ((12 : R) * tPN q) := by ring
      _ = 12 * (q : R) ^ 8 -
            ((q : R) ^ 2 + 1) * (((q : R) ^ 6 - (q : R) ^ 4) *
              (6 - ((q : R) - 1) ^ 2 * (1 - (↑q⁻¹ : R) ^ 4))) := by
            rw [u.mul_inv, mul_one, hu, hq5, h12t]; ring
      _ = 12 * (q : R) ^ 8 -
            ((q : R) ^ 2 + 1) * (6 * ((q : R) ^ 6 - (q : R) ^ 4) -
              ((q : R) - 1) ^ 2 * (((q : R) ^ 6 - (q : R) ^ 4) * (1 - (↑q⁻¹ : R) ^ 4))) := by
            ring
      _ = bondPoly (q : R) := by rw [hq64]; unfold bondPoly; ring
  calc bPN q u
      = ((⅟(3 : R) * ⅟(2 : R) ^ 2 * (↑q⁻¹ : R) ^ 5 * (↑u⁻¹ : R)) *
          (12 * (q : R) ^ 5 * (u : R))) * bPN q u := by rw [hDDi, one_mul]
    _ = (⅟(3 : R) * ⅟(2 : R) ^ 2 * (↑q⁻¹ : R) ^ 5 * (↑u⁻¹ : R)) *
          ((12 * (q : R) ^ 5 * (u : R)) * bPN q u) := by ring
    _ = bondPoly (q : R) * (⅟(3 : R) * ⅟(2 : R) ^ 2 * (↑q⁻¹ : R) ^ 5 * (↑u⁻¹ : R)) := by
          rw [hmul]; ring

/-- `bPNInv q u p` is the multiplicative inverse of `bPN q u`. -/
theorem bPN_mul_inv (q u p : Rˣ) (hu : (u : R) = (q : R) ^ 2 + 1)
    (hp : (p : R) = bondPoly (q : R)) :
    bPN q u * bPNInv q u p = 1 := by
  rw [bPN_eq q u hu, ← hp]
  unfold bPNInv
  calc (p : R) * (⅟(3 : R) * ⅟(2 : R) ^ 2 * (↑q⁻¹ : R) ^ 5 * (↑u⁻¹ : R)) *
        (12 * (q : R) ^ 5 * (u : R) * (↑p⁻¹ : R))
      = ((p : R) * (↑p⁻¹ : R)) * ((3 : R) * ⅟(3 : R)) * ((2 : R) * ⅟(2 : R)) ^ 2 *
          ((q : R) * (↑q⁻¹ : R)) ^ 5 * ((u : R) * (↑u⁻¹ : R)) := by ring
    _ = 1 := by
        rw [p.mul_inv, mul_invOf_self, mul_invOf_self, q.mul_inv, u.mul_inv]
        ring

omit [Invertible (2 : R)] [Invertible (3 : R)] in
/-- **`ρ_pp = 12 q⁸ · (P q)⁻¹`.** -/
theorem rhoPP_eq (q u p : Rˣ) :
    bPP q u * bPNInv q u p = 12 * (q : R) ^ 8 * (↑p⁻¹ : R) := by
  unfold bPP zD bPNInv
  calc (q : R) ^ 3 * (↑u⁻¹ : R) * (12 * (q : R) ^ 5 * (u : R) * (↑p⁻¹ : R))
      = 12 * (q : R) ^ 8 * ((u : R) * (↑u⁻¹ : R)) * (↑p⁻¹ : R) := by ring
    _ = 12 * (q : R) ^ 8 * (↑p⁻¹ : R) := by rw [u.mul_inv, mul_one]

omit [Invertible (2 : R)] [Invertible (3 : R)] in
/-- **`ρ_nn = 12 q⁴ · (P q)⁻¹`.** -/
theorem rhoNN_eq (q u p : Rˣ) (hu : (u : R) = (q : R) ^ 2 + 1) :
    bNN q u * bPNInv q u p = 12 * (q : R) ^ 4 * (↑p⁻¹ : R) := by
  unfold bNN zD hq QStep.stepTwo bPNInv
  have hqi : (q : R) * (↑q⁻¹ : R) = 1 := q.mul_inv
  have h1 : ((q : R) ^ 3 * (↑u⁻¹ : R) - ((q : R) - (↑q⁻¹ : R))) * ((q : R) ^ 5 * (u : R))
      = (q : R) ^ 4 := by
    calc ((q : R) ^ 3 * (↑u⁻¹ : R) - ((q : R) - (↑q⁻¹ : R))) * ((q : R) ^ 5 * (u : R))
        = (q : R) ^ 8 * ((u : R) * (↑u⁻¹ : R)) - (u : R) * (((q : R) - (↑q⁻¹ : R)) * (q : R) ^ 5) := by
            ring
      _ = (q : R) ^ 8 - ((q : R) ^ 2 + 1) * (((q : R) - (↑q⁻¹ : R)) * (q : R) ^ 5) := by
            rw [u.mul_inv, mul_one, hu]
      _ = (q : R) ^ 4 := by
            linear_combination (((q : R) ^ 2 + 1) * (q : R) ^ 4) * hqi
  calc ((q : R) ^ 3 * (↑u⁻¹ : R) - ((q : R) - (↑q⁻¹ : R))) *
        (12 * (q : R) ^ 5 * (u : R) * (↑p⁻¹ : R))
      = 12 * (((q : R) ^ 3 * (↑u⁻¹ : R) - ((q : R) - (↑q⁻¹ : R))) *
          ((q : R) ^ 5 * (u : R))) * (↑p⁻¹ : R) := by ring
    _ = 12 * (q : R) ^ 4 * (↑p⁻¹ : R) := by rw [h1]

omit [Invertible (2 : R)] [Invertible (3 : R)] in
/-- **The two like-pair kind-ratios differ by exactly `q⁴`.** -/
theorem rho_pp_div_rho_nn (q u p : Rˣ) (hu : (u : R) = (q : R) ^ 2 + 1) :
    bPP q u * bPNInv q u p = (q : R) ^ 4 * (bNN q u * bPNInv q u p) := by
  rw [rhoPP_eq, rhoNN_eq q u p hu]
  ring

omit [Invertible (2 : R)] [Invertible (3 : R)] in
/-- **The derived weighting leaves the uniform locus except where `q⁴ = 1`.** -/
theorem kind_ratios_eq_of_q_pow_four_eq_one (q u p : Rˣ)
    (hu : (u : R) = (q : R) ^ 2 + 1) (h : (q : R) ^ 4 = 1) :
    bPP q u * bPNInv q u p = bNN q u * bPNInv q u p := by
  rw [rho_pp_div_rho_nn q u p hu, h, one_mul]

end QOU.Mass.KindRatioFromBondLetters
