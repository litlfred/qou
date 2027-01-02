/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.ElectroweakTriangleAndWeinbergRG

set_option autoImplicit false

/-!
# Folio Block Lean Witness — `thm:electroweak-unitarity-triangle-and-weinberg-rg`

Re-exports the bundled Stage-`T2` `[CommRing R]` theorem statement for
[`thm:electroweak-unitarity-triangle-and-weinberg-rg`](electroweak-unitarity-triangle-and-weinberg-rg.md)
from [`QOU.StandardModel.ElectroweakTriangleAndWeinbergRG`](../../quantum-observable-universe/lean/QOU/StandardModel/ElectroweakTriangleAndWeinbergRG.lean)
with zero array imports, zero radicals, zero field classes, and zero transcendental imports.

-- Ref: [leitner2026] thm:electroweak-unitarity-triangle-and-weinberg-rg — content block
-/

namespace QOU.StandardModel.ElectroweakTriangleAndWeinbergRGBlock

open QOU.StandardModel.ElectroweakTriangleAndWeinbergRG

/-- Bundled Stage-`T2` `[CommRing R]` witness for `thm:electroweak-unitarity-triangle-and-weinberg-rg`. -/
theorem thm_electroweak_unitarity_triangle_and_weinberg_rg {R : Type*} [CommRing R]
    (a b c K fC vUdSq0 vUdSq1 onePlusDOut onePlusDRV lam0 lam1 N_g N_H inv_aU b1 b2 L t : R) :
    ((cayleyVudNum a b c) ^ 2 + (cayleyVusNum a b c) ^ 2 + (cayleyVubNum a b c) ^ 2 =
       (cayleyDet3 a b c) ^ 2 ∧
     cayleyVudNum a b c * cayleyVcdNum a b c + cayleyVusNum a b c * cayleyVcsNum a b c +
       cayleyVubNum a b c * cayleyVcbNum a b c = 0 ∧
     cayleyVudNum a b c * (cayleyVcsNum a b c * cayleyVtbNum a b c - cayleyVcbNum a b c * cayleyVtsNum a b c) -
       cayleyVusNum a b c * (cayleyVcdNum a b c * cayleyVtbNum a b c - cayleyVcbNum a b c * cayleyVtdNum a b c) +
       cayleyVubNum a b c * (cayleyVcdNum a b c * cayleyVtsNum a b c - cayleyVcsNum a b c * cayleyVtdNum a b c) =
         (cayleyDet3 a b c) ^ 3 ∧
     cayleyVubNum a 0 c = 2 * a * c) ∧
    (2 * neutronRateCleared K fC vUdSq1 onePlusDOut onePlusDRV lam1 =
       fC * onePlusDOut * (1 + 3 * lam1 ^ 2) * superallowedRateCleared K vUdSq1 onePlusDRV ∧
     neutronRateCleared K fC vUdSq1 onePlusDOut onePlusDRV lam1 -
       neutronRateCleared K fC vUdSq0 onePlusDOut onePlusDRV lam0 =
       K * fC * onePlusDOut * onePlusDRV *
         ((vUdSq1 - vUdSq0) * (1 + 3 * lam0 ^ 2) + 3 * vUdSq1 * (lam1 ^ 2 - lam0 ^ 2))) ∧
    (gqwBeta1Cleared30 N_g N_H - gqwBeta2Cleared30 N_g N_H = 220 - 2 * N_H ∧
     5 * gqwBeta1Cleared30 (3 : R) 1 + 3 * gqwBeta2Cleared30 (3 : R) 1 = 330) ∧
    (8 * (3 * inv_aU + 3 * b2 * L) - 3 * (8 * inv_aU + (5 * b1 + 3 * b2) * L) =
       -15 * (b1 - b2) * L ∧
     115 * (inv_aU + 123 * t) - 333 * (inv_aU - 95 * t) + 218 * (inv_aU - 210 * t) = 0) :=
  electroweak_triangle_and_weinberg_rg_package
    a b c K fC vUdSq0 vUdSq1 onePlusDOut onePlusDRV lam0 lam1 N_g N_H inv_aU b1 b2 L t

end QOU.StandardModel.ElectroweakTriangleAndWeinbergRGBlock
