/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.TwoStageWeinbergThresholdRG

set_option autoImplicit false

/-!
# Folio Block Lean Witness — `thm:two-stage-weinberg-chiral-threshold-rg`

Re-exports the bundled Stage-`T2` `[CommRing R]` theorem statement for
[`thm:two-stage-weinberg-chiral-threshold-rg`](two-stage-weinberg-chiral-threshold-rg.md)
from [`QOU.StandardModel.TwoStageWeinbergThresholdRG`](../../quantum-observable-universe/lean/QOU/StandardModel/TwoStageWeinbergThresholdRG.lean)
with zero array imports, zero radicals, zero field classes, and zero transcendental imports.

-- Ref: [leitner2026] thm:two-stage-weinberg-chiral-threshold-rg — content block
-/

namespace QOU.StandardModel.TwoStageWeinbergThresholdRGBlock

open QOU.StandardModel.TwoStageWeinbergThresholdRG

/-- Bundled Stage-`T2` `[CommRing R]` witness for `thm:two-stage-weinberg-chiral-threshold-rg`. -/
theorem thm_two_stage_weinberg_chiral_threshold_rg {R : Type*} [CommRing R]
    (inv_aU b1_UV b2_UV L_UV b1_IR b2_IR L_IR
     Ng NPhi Nchi NDelta t_UV NH_IR t_IR
     K fC vUdSq onePlusDOut onePlusDRV lam1 lam2 : R) :
    (8 * twoStageWeinbergNum inv_aU b2_UV L_UV b2_IR L_IR -
       3 * twoStageWeinbergDen inv_aU b1_UV b2_UV L_UV b1_IR b2_IR L_IR =
      -15 * ((b1_UV - b2_UV) * L_UV + (b1_IR - b2_IR) * L_IR)) ∧
    (5 * lrBeta1Cleared30 Ng NPhi Nchi NDelta =
       3 * lrBeta2Cleared30 Ng NPhi Nchi NDelta + 2 * lrBetaBLCleared30 Ng Nchi NDelta ∧
     lrBeta1Cleared30 Ng NPhi Nchi NDelta - lrBeta2Cleared30 Ng NPhi Nchi NDelta =
       88 - 4 * NPhi + 4 * Nchi + 28 * NDelta ∧
     smBeta1Cleared30 Ng NH_IR - smBeta2Cleared30 Ng NH_IR = 220 - 2 * NH_IR) ∧
    (sm1Triangle
       (inv_aU + lrBeta1Cleared30 Ng NPhi Nchi NDelta * t_UV + smBeta1Cleared30 Ng NH_IR * t_IR)
       (inv_aU + lrBeta2Cleared30 Ng NPhi Nchi NDelta * t_UV + smBeta2Cleared30 Ng NH_IR * t_IR)
       (inv_aU + smBeta3Cleared30 Ng * t_UV + smBeta3Cleared30 Ng * t_IR) =
      -(13860 + 2640 * NPhi + 630 * Nchi + 1140 * NDelta) * t_UV - 1320 * (NH_IR - 1) * t_IR) ∧
    (2 * (neutronRateCleared K fC vUdSq onePlusDOut onePlusDRV lam1 -
          neutronRateCleared K fC vUdSq onePlusDOut onePlusDRV lam2) =
       3 * fC * onePlusDOut * superallowedRateCleared K vUdSq onePlusDRV * (lam1 ^ 2 - lam2 ^ 2)) :=
  two_stage_weinberg_threshold_rg_package
    inv_aU b1_UV b2_UV L_UV b1_IR b2_IR L_IR Ng NPhi Nchi NDelta t_UV NH_IR t_IR
    K fC vUdSq onePlusDOut onePlusDRV lam1 lam2

end QOU.StandardModel.TwoStageWeinbergThresholdRGBlock
