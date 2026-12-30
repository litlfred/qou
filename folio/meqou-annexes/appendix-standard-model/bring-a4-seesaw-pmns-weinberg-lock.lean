/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.BringA4SeesawPMNS

set_option autoImplicit false

/-!
# Folio Block Lean Witness — `thm:bring-a4-seesaw-pmns-weinberg-lock`

Re-exports the bundled Stage-`T2` `[CommRing R]` theorem statement for
[`thm:bring-a4-seesaw-pmns-weinberg-lock`](bring-a4-seesaw-pmns-weinberg-lock.md)
from [`QOU.StandardModel.BringA4SeesawPMNS`](../../quantum-observable-universe/lean/QOU/StandardModel/BringA4SeesawPMNS.lean)
with zero array imports, zero radicals, zero field classes, and zero transcendental imports.

-- Ref: [leitner2026] thm:bring-a4-seesaw-pmns-weinberg-lock — content block
-/

namespace QOU.StandardModel.BringA4SeesawPMNSBlock

open QOU.StandardModel.BringA4SeesawPMNS

/-- Bundled Stage-`T2` `[CommRing R]` witness for `thm:bring-a4-seesaw-pmns-weinberg-lock`. -/
theorem thm_bring_a4_seesaw_pmns_weinberg_lock {R : Type*} [CommRing R]
    (MR mD1 mD3 mNu1 mNu3 a b c t2 : R) (z : GaussPair R) :
    (Nat.choose 5 0 + Nat.choose 5 2 + Nat.choose 5 4 = 16 ∧
     (-1 : R) + (-1) + 2 = 0 ∧
     (MR * mNu1 = mD1 ^ 2 → MR * mNu3 = mD3 ^ 2 →
       MR ^ 2 * (mNu3 ^ 2 - mNu1 ^ 2) = mD3 ^ 4 - mD1 ^ 4)) ∧
    (Mat3.add (Mat3.add (tbmProj1Cleared6 : Mat3 R) tbmProj2Cleared6) tbmProj3Cleared6 =
       Mat3.smul 6 Mat3.id3 ∧
     Mat3.mul (tbmProj3Cleared6 : Mat3 R) tbmProj3Cleared6 = Mat3.smul 6 tbmProj3Cleared6 ∧
     Mat3.mul (tbmProj2Cleared6 : Mat3 R) tbmProj3Cleared6 = Mat3.zero ∧
     Mat3.smul 6 (a4MagicMajorana a b c) =
       Mat3.add
         (Mat3.add (Mat3.smul (a - b) tbmProj1Cleared6) (Mat3.smul (a + 2 * b) tbmProj2Cleared6))
         (Mat3.smul (2 * c - a - b) tbmProj3Cleared6)) ∧
    (GaussPair.normSq (pmnsCol3E z) + GaussPair.normSq (pmnsCol3Mu z) + GaussPair.normSq (pmnsCol3Tau z) =
       2 * (cayley12Den z) ^ 2 ∧
     GaussPair.normSq (pmnsCol3E z) = 4 * GaussPair.normSq z ∧
     GaussPair.normSq (pmnsCol3Tau z) - GaussPair.normSq (pmnsCol3Mu z) = GaussPair.normSq (pmnsCol3E z)) ∧
    (GaussPair.normSq (pmnsCol2E ⟨0, t2⟩) = (cayley12Den ⟨0, t2⟩) ^ 2 ∧
     (GaussPair.mul
        (GaussPair.mul (pmnsCol2E z) (pmnsCol3Mu z))
        (GaussPair.mul (GaussPair.conj (pmnsCol3E z)) (GaussPair.conj (pmnsCol2Mu z)))).im =
       2 * z.im * (1 - GaussPair.normSq z) * (cayley12Den z) ^ 2) :=
  bring_a4_seesaw_pmns_package MR mD1 mD3 mNu1 mNu3 a b c t2 z

end QOU.StandardModel.BringA4SeesawPMNSBlock
