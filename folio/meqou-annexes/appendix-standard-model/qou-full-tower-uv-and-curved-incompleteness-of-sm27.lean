/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.StandardModelCompletenessAndObstructions

set_option autoImplicit false

/-!
# Folio Block Lean Witness — `prop:qou-full-tower-uv-and-curved-incompleteness-of-sm27`

Re-exports [`qou_full_tower_incompleteness_and_restrictions_package`](../../quantum-observable-universe/lean/QOU/StandardModel/StandardModelCompletenessAndObstructions.lean)
covering all `8` active beyond-SM QOU operator terms (`Rows 28–35`) and QOU's two exclusions of
free SM parameters (`N_g = 3` fission ceiling and tree-level `θ̄_QCD = 0`).

-- Ref: [leitner2026] prop:qou-full-tower-uv-and-curved-incompleteness-of-sm27 — content block
-/

namespace QOU.StandardModel.QouFullTowerUvAndCurvedIncompletenessBlock

open QOU.StandardModel.StandardModelCompletenessAndObstructions

/-- Bundled Stage-`T2` witness for `prop:qou-full-tower-uv-and-curved-incompleteness-of-sm27`. -/
theorem prop_qou_full_tower_uv_and_curved_incompleteness_of_sm27
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (NH MR M4C yNu g4C q qInv xi G0 dG : R)
    (w12L w23L w12R w23R z12L z23L z12R z23R : R × R)
    (mu mc mt md ms mb : R)
    (hMR : 0 < MR) (hM4C : 0 < M4C) (hy : yNu ≠ 0) (hg : g4C ≠ 0)
    (hq1 : 1 < q) (hq2 : q < 2) (hinv : q * qInv = 1) (hxi : (1 - qInv) * xi = 1)
    (hmu : 0 < mu) (hmc : 0 < mc) (hmt : 0 < mt)
    (hmd : 0 < md) (hms : 0 < ms) (hmb : 0 < mb) :
    ((allActiveQouOperatorClasses.filter (fun op => !inMassiveNuPhysicsSm27 op)) =
        nonSmActiveQouOperatorClasses ∧
      nonSmActiveQouOperatorClasses.length = 8) ∧
    ((minimalSmTriangleForm (cleared30GaugeSlopes (3 : R) NH) -
        minimalSmTriangleForm (cleared30GaugeSlopes (3 : R) (1 : R)) =
        -1320 * (NH - 1) ∧
      cleared30GaugeSlopes (3 : ℤ) (1 : ℤ) = (123, -95, -210) ∧
      cleared30GaugeSlopes (3 : ℤ) (2 : ℤ) = (126, -90, -210) ∧
      ((1 : ℤ) - (-3 : ℤ) = 4)) ∧
     ((1 - qInv) ^ 2 * xi ^ 2 = 1 ∧ (q - 1) * xi = q) ∧
     (0 < yNu ^ 2 * M4C ^ 2 ∧ 0 < g4C ^ 2 * MR ∧ (q ^ 7) ^ 2 = q ^ 14) ∧
     ((-1 : ℤ) ^ (2 * 1) = 1 ∧
      (1 + 3 * (G0 + dG)) * (1 - 3 * G0) - (1 + 3 * G0) * (1 - 3 * (G0 + dG)) = 6 * dG) ∧
     (0 < clearedCellEntropyNum q ∧ q ^ 3 < clearedHausdorffDimNum q) ∧
     (0 < q - qInv ∧ 2 < q + qInv ∧ ribbonTwistElasticity 1 = 3 ∧ ribbonTwistElasticity 2 = 5) ∧
     (0 < 1 - qInv ∧ 0 < clearedOperationalEntropyNum q ∧ clearedOperationalEntropyNum q < q ^ 3)) ∧
    (((q ^ 8 + q ^ 6 + q ^ 4 + q ^ 2 + 1 + qInv ^ 2 + qInv ^ 4 + qInv ^ 6 + qInv ^ 8) -
        3 * (q ^ 2 + 1 + qInv ^ 2) =
        (q - qInv) ^ 2 * (q ^ 2 + 1 + qInv ^ 2) ^ 3 ∧
      0 < (q ^ 8 + q ^ 6 + q ^ 4 + q ^ 2 + 1 + qInv ^ 2 + qInv ^ 4 + qInv ^ 6 + qInv ^ 8) -
        3 * (q ^ 2 + 1 + qInv ^ 2)) ∧
      ((skewCayleyDetI3PlusK w12L w23L (0, 0)).2 = 0 ∧
       (skewCayleyDetI3PlusK z12L z23L (0, 0)).2 = 0 ∧
       0 < (skewCayleyDetI3PlusK w12L w23L (0, 0)).1 ^ 3 *
         (skewCayleyDetI3PlusK w12R w23R (0, 0)).1 ^ 3 *
         (skewCayleyDetI3PlusK z12L z23L (0, 0)).1 ^ 3 *
         (skewCayleyDetI3PlusK z12R z23R (0, 0)).1 ^ 3 *
         (mu * mc * mt * md * ms * mb))) :=
  qou_full_tower_incompleteness_and_restrictions_package NH MR M4C yNu g4C q qInv xi G0 dG
    w12L w23L w12R w23R z12L z23L z12R z23R mu mc mt md ms mb
    hMR hM4C hy hg hq1 hq2 hinv hxi hmu hmc hmt hmd hms hmb

end QOU.StandardModel.QouFullTowerUvAndCurvedIncompletenessBlock
