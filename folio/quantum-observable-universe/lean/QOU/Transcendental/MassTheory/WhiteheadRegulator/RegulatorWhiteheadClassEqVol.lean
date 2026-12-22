import QOU.Transcendental.MassTheory.WhiteheadRegulator.RegulatorWhiteheadClass
import QOU.MassTheory.WhiteheadBlochClass
import QOU.Transcendental.MassTheory.NahmRegulator
import QOU.Transcendental.MassTheory.CatalanClausenBridge
import QOU.Transcendental.MassTheory.WhiteheadVolumeCatalan

/-!
# `WhiteheadRegulator`, step 3 of 4: `regulator_whiteheadClass_eq_vol`

Split from `QOU.Transcendental.MassTheory.WhiteheadRegulator` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 regulator_whiteheadClass_eq_vol
-/


namespace QOU.Archimedean.WhiteheadRegulator

open Complex QOU.Archimedean QOU.Archimedean.NahmRegulator QOU.Archimedean.WhiteheadBloch
open QOU.Archimedean.FiveTermProof QOU.MathlibExt _root_.ClausenFunctionMathlibFiller

noncomputable section


/-- **`D(4[i]) = 4G = Vol(L5a1)`.** -/
theorem regulator_whiteheadClass_eq_vol :
    regulator (whiteheadClass I) = WhiteheadVolume.vol_L5a1 := by
  rw [regulator_whiteheadClass, WhiteheadVolume.vol_L5a1, catalan_G_eq_Cl_2_pi_div_two]


end
end QOU.Archimedean.WhiteheadRegulator
