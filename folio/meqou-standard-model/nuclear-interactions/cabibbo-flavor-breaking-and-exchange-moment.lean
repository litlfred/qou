/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.CabibboFlavorBreakingAndExchangeMagneticMoment

set_option autoImplicit false

/-!
# Folio Block Lean Witness — `prop:cabibbo-flavor-breaking-and-exchange-moment`

Re-exports the bundled Stage-`T2` `[CommRing R]` theorem statement for
[`prop:cabibbo-flavor-breaking-and-exchange-moment`](cabibbo-flavor-breaking-and-exchange-moment.md)
from [`QOU.StandardModel.CabibboFlavorBreakingAndExchangeMagneticMoment`](../../quantum-observable-universe/lean/QOU/StandardModel/CabibboFlavorBreakingAndExchangeMagneticMoment.lean)
with zero array imports, zero radicals, zero field classes, and zero transcendental imports.

-- Ref: [leitner2026] prop:cabibbo-flavor-breaking-and-exchange-moment — content block
-/

namespace QOU.StandardModel.CabibboFlavorBreakingAndExchangeMagneticMomentBlock

open QOU.QFTMath.SpinFlavour (Q3 pUp nUp)
open QOU.StandardModel.NucleonMagneticMoment (muP muN gA)
open QOU.StandardModel.NucleonExchangeCurrent (magneticElement axialElement)
open QOU.Nuclear.BorromeanDiquarkQuadrupoleSplit (jm₂ chi21R)
open QOU.StandardModel.CabibboFlavorBreakingAndExchangeMagneticMoment

/-- Bundled Stage-`T2` `[CommRing R]` witness for `prop:cabibbo-flavor-breaking-and-exchange-moment`. -/
theorem prop_cabibbo_flavor_breaking_and_exchange_moment {R : Type*} [CommRing R]
    (q : Rˣ) (cu cs su ss eta eps au as bu bs y0 t1 t2 s1 s2 S Gax d κ e : R)
    (hcu : cu ^ 2 + su ^ 2 = 1) (hcs : cs ^ 2 + ss ^ 2 = 1) :
    let h : R := hSkein q
    (2 * (1 - ademolloGattoFormFactor cu cs su ss eta) =
       (cu - cs) ^ 2 + (su - eta * ss) ^ 2 + (1 - eta ^ 2) * ss ^ 2 ∧
     1 - ademolloGattoFormFactor (1 - eps ^ 2 * bu) (1 - eps ^ 2 * bs) (eps * au) (eps * as) eta =
       eps ^ 2 * (bu + bs - eta * au * as - eps ^ 2 * bu * bs)) ∧
    (qOctetDim q + 1 = (qThree q) ^ 2 ∧
     vUdSqDressedNum q + vUsSqDressedNum q = cabibboDressedDen q ∧
     (udImpedanceGen q 1) ^ 2 = 16 * (qFour q) ^ 2 * vUdBareNum q ∧
     (usCrossingGen q 1) ^ 2 = 16 * (qFour q) ^ 2 * vUsBareNum q ∧
     vUsSqDressedNum (1 : Rˣ) = 0 ∧
     cabibboDressedDen q⁻¹ = cabibboDressedDen q) ∧
    (pairTotalCharge y0 t2 t1 - pairTotalCharge y0 t1 t2 = 0 ∧
     pairMagneticDipole y0 t2 t1 s1 s2 - pairMagneticDipole y0 t1 t2 s1 s2 =
       -(t1 - t2) * (s1 - s2) ∧
     ((∑ x : Q3, pUp x * miyazawaCrossTotal pUp x : ℤ) : R) =
       4 * ((∑ x : Q3, pUp x * pUp x : ℤ) : R) ∧
     ((∑ x : Q3, pUp x * miyazawaCrossTotal pUp x : ℤ) : R) +
       ((∑ x : Q3, nUp x * miyazawaCrossTotal nUp x : ℤ) : R) = 0) ∧
    (chi21R h (jm₂ h) = h ^ 2 + 2 ∧
     chi21R h (diquarkPoleDoubleComm h * jm₂ h) = 2 * h ^ 2 * (h ^ 2 + 3) ∧
     muP S (magneticElement Gax κ e) + muN S (magneticElement Gax κ e) = muP S Gax + muN S Gax ∧
     axialElement Gax d = gA d Gax) :=
  cabibbo_flavor_breaking_and_exchange_moment_package
    q cu cs su ss eta eps au as bu bs y0 t1 t2 s1 s2 S Gax d κ e hcu hcs

end QOU.StandardModel.CabibboFlavorBreakingAndExchangeMagneticMomentBlock
