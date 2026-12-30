/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.StandardModelCompletenessAndObstructions

set_option autoImplicit false

/-!
# Folio Block Lean Witness — `prop:qou-flat-d4-operator-exhaustion`

Re-exports the decidable `35`-class active QOU vs `27`-term / `25`-term Physics Standard Model
census [`qou_vs_physics_sm_operator_set_comparison`](../../quantum-observable-universe/lean/QOU/StandardModel/StandardModelCompletenessAndObstructions.lean)
for [`prop:qou-flat-d4-operator-exhaustion`](qou-flat-d4-operator-exhaustion.md).

-- Ref: [leitner2026] prop:qou-flat-d4-operator-exhaustion — content block
-/

namespace QOU.StandardModel.QouFlatD4OperatorExhaustionBlock

open QOU.StandardModel.StandardModelCompletenessAndObstructions

/-- Bundled decidable witness for `prop:qou-flat-d4-operator-exhaustion`. -/
theorem prop_qou_flat_d4_operator_exhaustion :
    allActiveQouOperatorClasses.Nodup ∧
    allActiveQouOperatorClasses.length = 35 ∧
    (allActiveQouOperatorClasses.filter isFlatSingleDoubletDimLe4).length = 27 ∧
    (allActiveQouOperatorClasses.filter inMinimalPhysicsSm25).length = 25 ∧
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
    ((candidateMonomialsUpToDim5.filter fun ⟨b, nH, nHt⟩ =>
        isGaugeSingletMonomial b nH nHt && (monomialDim2 b nH nHt ≤ 8)) =
        [ (.none, 1, 1), (.none, 2, 2),
          (.qL_uRc, 1, 0), (.qL_dRc, 0, 1), (.lL_eRc, 0, 1) ] ∧
      (candidateMonomialsUpToDim5.filter fun ⟨b, nH, nHt⟩ =>
        isGaugeSingletMonomial b nH nHt && (monomialDim2 b nH nHt ≤ 8) &&
        (monomialDeltaL b != 0)) = [] ∧
      (candidateMonomialsUpToDim5.filter fun ⟨b, nH, nHt⟩ =>
        isGaugeSingletMonomial b nH nHt && (monomialDim2 b nH nHt == 10) &&
        (monomialDeltaL b != 0)) = [ (.lL_lL, 2, 0) ]) :=
  qou_vs_physics_sm_operator_set_comparison

end QOU.StandardModel.QouFlatD4OperatorExhaustionBlock
