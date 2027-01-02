/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.InnerRadiativeBoxAndAtomicBetaShift

set_option autoImplicit false

/-!
# Folio Block Lean Witness — `prop:inner-gamma-w-radiative-box-beta-shift`

Re-exports the bundled Stage-`T2` `[CommRing R]` / `[IsStrictOrderedRing R]` theorem statement for
[`prop:inner-gamma-w-radiative-box-beta-shift`](inner-gamma-w-radiative-box-beta-shift.md) from
[`QOU.Nuclear.InnerRadiativeBoxAndAtomicBetaShift`](../../quantum-observable-universe/lean/QOU/Nuclear/InnerRadiativeBoxAndAtomicBetaShift.lean)
with zero array representations, zero module structures, zero field classes, and zero
transcendental imports.

-- Ref: [leitner2026] prop:inner-gamma-w-radiative-box-beta-shift — content block
-/

namespace QOU.Nuclear.InnerRadiativeBoxAndAtomicBetaShiftBlock

open QOU.Nuclear.InnerRadiativeBoxAndAtomicBetaShift

/-- Bundled Stage-`T2` witness for `prop:inner-gamma-w-radiative-box-beta-shift`. -/
theorem prop_inner_gamma_w_radiative_box_beta_shift
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qInv : R) (hq : q * qInv = 1)
    (yV yW : R) (hdet : 2 * yV + 3 * yW = 0) (hQell : (2 * (yV + 3 * yW)) ^ 2 = 1)
    (K fC V2 gA0 dOut dRV dLam FtRad FtTree : R)
    (hFtPos : 0 < FtRad) (hOutPos : 0 < 1 + dOut) (hdRVPos : 0 < dRV)
    (hgAPos : 0 < gA0) (hdLamPos : 0 < dLam)
    (hFtLaw : superallowedFtClearedLaw FtRad FtTree dRV)
    (MnucPar MnucDau me : R) (Be : ℕ → R) (Z : ℕ)
    (hBeLt : Be Z < Be (Z + 1))
    (hExo : 0 < qBetaPlusFromQEC MnucPar MnucDau me Be Z) :
    (axialDressedFactor dRV dLam - (1 + dRV) = (1 + dRV) * dLam * (2 + dLam) ∧
      2 * neutronFullRate K fC V2 1 gA0 dOut dRV dLam =
        fC * (1 + dOut) * (1 + 3 * (gA0 * (1 + dLam)) ^ 2) * superallowedFullRate K V2 dRV ∧
      FtRad < FtTree ∧
      neutronRadKernel 1 gA0 dOut 0 0 < neutronRadKernel 1 gA0 dOut dRV dLam) ∧
    ((-6 * (yV + yW) * (2 * (yV + 3 * yW)) = 1 ∧
        3 - 6 * (yV + yW) * (2 * (yV + 3 * yW)) = 4) ∧
      (∀ lM pi2 L lnu ln1mu u1 u2 : R,
        sirlinClearedRelIntegrand lM pi2 L lnu ln1mu u1 u2 =
          L * (16 * u1 + 2 * u2 - 72 + 48 * ln1mu - 48 * lnu)
            + ((36 * lM - 9 - 8 * pi2)
                + 8 * (lnu - 1) * (2 * u1 - 9 + 6 * ln1mu)
                + 2 * lnu * (24 + u2 - 24 * lnu))) ∧
      (weightW0 monomMoment1 = 1 ∧
        (4 * weightWDiv1 monomMoment1 + weightWDiv2 monomMoment1 - 6
          + 4 * weightW0 monomMomentLn1mU - 4 * weightW0 monomMomentLnU) = -3 ∧
        (-3 / 4
          + 4 * (weightWDiv1 monomMomentLnU - weightWDiv1 monomMoment1)
          + 4 * ((-3 / 2) * (weightW0 monomMomentLnU - 1))
          + 4 * (weightW0 monomMomentLnULn1mU_rat - weightW0 monomMomentLn1mU)
          + 4 * weightW0 monomMomentLnU + weightWDiv2 monomMomentLnU
          - 4 * weightW0 monomMomentLnU2) = 81 / 10 ∧
        (-2 / 3 + 4 * weightW0 monomMomentLnULn1mU_pi2) = -4 / 3)) ∧
    (threeMulConstituentMuP (2 : R) (-1) + threeMulConstituentMuN (2 : R) (-1) = 3 * 1 ∧
      threeMulConstituentMuP (2 : R) (-1) - threeMulConstituentMuN (2 : R) (-1) = 3 * 5 ∧
      axialMinusVectorBornSym3Cleared q qInv =
        3 * (29 * hSkein q qInv ^ 4 + 282 * hSkein q qInv ^ 2 + 639) ∧
      0 < axialMinusVectorBornSym3Cleared q qInv) ∧
    (qBetaMinusAtomic MnucPar MnucDau me Be Z = qBetaBare MnucPar MnucDau me + deltaBe Be Z ∧
      qBetaPlusFromQEC MnucPar MnucDau me Be Z = qBetaBare MnucPar MnucDau me - deltaBe Be Z ∧
      qBetaPlusFromQEC MnucPar MnucDau me Be Z ^ 5 < qBetaBare MnucPar MnucDau me ^ 5 ∧
      (Z : R) ^ 7 < ((Z + 1 : ℕ) : R) ^ 7 ∧
      0 < ((Z + 2 : ℕ) : R) ^ 7 - 2 * ((Z + 1 : ℕ) : R) ^ 7 + (Z : R) ^ 7) :=
  inner_radiative_box_and_atomic_beta_shift_package
    q qInv hq yV yW hdet hQell K fC V2 gA0 dOut dRV dLam FtRad FtTree
    hFtPos hOutPos hdRVPos hgAPos hdLamPos hFtLaw MnucPar MnucDau me Be Z hBeLt hExo

end QOU.Nuclear.InnerRadiativeBoxAndAtomicBetaShiftBlock
