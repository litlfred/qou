/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.StandardModelCompletenessAndObstructions

set_option autoImplicit false

/-!
# Folio Block Lean Witness — `thm:qou-operator-exhaustion-vs-physics-sm`

Re-exports the bundled Stage-`T2` (`[CommRing R]` / `[IsStrictOrderedRing R]`) theorem statement
for [`thm:qou-operator-exhaustion-vs-physics-sm`](qou-operator-exhaustion-vs-physics-sm.md) from
[`QOU.StandardModel.StandardModelCompletenessAndObstructions`](../../quantum-observable-universe/lean/QOU/StandardModel/StandardModelCompletenessAndObstructions.lean)
covering all `35` active QOU operator terms (`27` SM + `8` active non-SM `Rows 28–35`) and QOU's
two exclusions of free SM parameters.

-- Ref: [leitner2026] thm:qou-operator-exhaustion-vs-physics-sm — content block
-/

namespace QOU.StandardModel.QouOperatorExhaustionVsPhysicsSmBlock

open QOU.StandardModel.StandardModelCompletenessAndObstructions

/-- Bundled Stage-`T2` witness for `thm:qou-operator-exhaustion-vs-physics-sm`. -/
theorem thm_qou_operator_exhaustion_vs_physics_sm
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (NH MR M4C yNu g4C q qInv xi G0 dG : R)
    (w12L w23L w12R w23R z12L z23L z12R z23R : R × R)
    (mu mc mt md ms mb : R)
    (hMR : 0 < MR) (hM4C : 0 < M4C) (hy : yNu ≠ 0) (hg : g4C ≠ 0)
    (hq1 : 1 < q) (hq2 : q < 2) (hinv : q * qInv = 1) (hxi : (1 - qInv) * xi = 1)
    (hmu : 0 < mu) (hmc : 0 < mc) (hmt : 0 < mt)
    (hmd : 0 < md) (hms : 0 < ms) (hmb : 0 < mb) :
    (Nat.choose 5 0 + Nat.choose 5 2 + Nat.choose 5 4 = 16 ∧
      (multipletDim .qL : ℤ) * clearedHypercharge6 .qL +
        (multipletDim .uRc : ℤ) * clearedHypercharge6 .uRc +
        (multipletDim .dRc : ℤ) * clearedHypercharge6 .dRc +
        (multipletDim .lL : ℤ) * clearedHypercharge6 .lL +
        (multipletDim .eRc : ℤ) * clearedHypercharge6 .eRc +
        (multipletDim .nuRc : ℤ) * clearedHypercharge6 .nuRc = 0 ∧
      2 * clearedHypercharge6 .qL + clearedHypercharge6 .uRc + clearedHypercharge6 .dRc = 0 ∧
      3 * clearedHypercharge6 .qL + clearedHypercharge6 .lL = 0 ∧
      (multipletDim .qL : ℤ) * (clearedHypercharge6 .qL) ^ 3 +
        (multipletDim .uRc : ℤ) * (clearedHypercharge6 .uRc) ^ 3 +
        (multipletDim .dRc : ℤ) * (clearedHypercharge6 .dRc) ^ 3 +
        (multipletDim .lL : ℤ) * (clearedHypercharge6 .lL) ^ 3 +
        (multipletDim .eRc : ℤ) * (clearedHypercharge6 .eRc) ^ 3 +
        (multipletDim .nuRc : ℤ) * (clearedHypercharge6 .nuRc) ^ 3 = 0) ∧
    (allActiveQouOperatorClasses.length = 35 ∧
      (allActiveQouOperatorClasses.filter isFlatSingleDoubletDimLe4).length = 27 ∧
      (allActiveQouOperatorClasses.filter
        (fun op => isFlatSingleDoubletDimLe4 op && !inMassiveNuPhysicsSm27 op)).length = 0 ∧
      (allActiveQouOperatorClasses.filter
        (fun op => inMassiveNuPhysicsSm27 op && !isFlatSingleDoubletDimLe4 op)).length = 0 ∧
      (allActiveQouOperatorClasses.filter
        (fun op => isFlatSingleDoubletDimLe4 op && !inMinimalPhysicsSm25 op)) =
          [.kinNuR, .yukawaAndMajoranaSeesawNuR] ∧
      (allActiveQouOperatorClasses.filter (fun op => !inMassiveNuPhysicsSm27 op)) =
          nonSmActiveQouOperatorClasses ∧
      nonSmActiveQouOperatorClasses.length = 8 ∧
      (candidateMonomialsUpToDim5.filter fun ⟨b, nH, nHt⟩ =>
        isGaugeSingletMonomial b nH nHt && (monomialDim2 b nH nHt ≤ 8) &&
        (monomialDeltaL b != 0)) = [] ∧
      (candidateMonomialsUpToDim5.filter fun ⟨b, nH, nHt⟩ =>
        isGaugeSingletMonomial b nH nHt && (monomialDim2 b nH nHt == 10) &&
        (monomialDeltaL b != 0)) = [(.lL_lL, 2, 0)]) ∧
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
  qou_operator_exhaustion_vs_physics_sm_package NH MR M4C yNu g4C q qInv xi G0 dG
    w12L w23L w12R w23R z12L z23L z12R z23R mu mc mt md ms mb
    hMR hM4C hy hg hq1 hq2 hinv hxi hmu hmc hmt hmd hms hmb

end QOU.StandardModel.QouOperatorExhaustionVsPhysicsSmBlock
