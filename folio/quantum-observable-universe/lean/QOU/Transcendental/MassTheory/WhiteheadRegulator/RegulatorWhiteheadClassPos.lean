import QOU.Transcendental.MassTheory.WhiteheadRegulator.RegulatorWhiteheadClassEqVol
import QOU.MassTheory.WhiteheadBlochClass
import QOU.Transcendental.MassTheory.NahmRegulator
import QOU.Transcendental.MassTheory.CatalanClausenBridge
import QOU.Transcendental.MassTheory.WhiteheadVolumeCatalan

/-!
# `WhiteheadRegulator`, step 4 of 4: `regulator_whiteheadClass_pos`

Split from `QOU.Transcendental.MassTheory.WhiteheadRegulator` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 regulator_whiteheadClass_pos
-/


namespace QOU.Archimedean.WhiteheadRegulator

open Complex QOU.Archimedean QOU.Archimedean.NahmRegulator QOU.Archimedean.WhiteheadBloch
open QOU.Archimedean.FiveTermProof QOU.MathlibExt _root_.ClausenFunctionMathlibFiller

noncomputable section


theorem regulator_whiteheadClass_pos : 0 < regulator (whiteheadClass I) := by
  rw [regulator_whiteheadClass_eq_vol]; exact WhiteheadVolume.vol_L5a1_pos


end
end QOU.Archimedean.WhiteheadRegulator
