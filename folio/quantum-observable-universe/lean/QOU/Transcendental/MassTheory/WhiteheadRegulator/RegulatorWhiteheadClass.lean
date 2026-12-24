import QOU.Transcendental.MassTheory.WhiteheadRegulator
import QOU.MassTheory.WhiteheadBlochClass
import QOU.Transcendental.MassTheory.NahmRegulator
import QOU.Transcendental.MassTheory.CatalanClausenBridge
import QOU.Transcendental.MassTheory.WhiteheadVolumeCatalan

/-!
# `WhiteheadRegulator`, step 2 of 4: `regulator_whiteheadClass`

Split from `QOU.Transcendental.MassTheory.WhiteheadRegulator` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 regulator_whiteheadClass
-/


namespace QOU.Archimedean.WhiteheadRegulator

open Complex QOU.Archimedean QOU.Archimedean.NahmRegulator QOU.Archimedean.WhiteheadBloch
open QOU.Archimedean.FiveTermProof QOU.MathlibExt _root_.ClausenFunctionMathlibFiller

noncomputable section


/-- **The Whitehead regulator.** `D(4[i]) = 4·Cl₂(π/2)`. -/
theorem regulator_whiteheadClass :
    regulator (whiteheadClass I) = 4 * Cl_2 (Real.pi / 2) := by
  have h1 : I ≠ 1 := by
    intro h; have := congrArg Complex.im h; simp at this
  rw [whiteheadClass, map_nsmul, regulator_mk_gen Complex.I_ne_zero h1]
  conv_lhs => rw [I_eq_exp]
  rw [QOU.Archimedean.Cl2PentagonFromBlochWigner.blochD_exp]
  simp [nsmul_eq_mul]


end
end QOU.Archimedean.WhiteheadRegulator
