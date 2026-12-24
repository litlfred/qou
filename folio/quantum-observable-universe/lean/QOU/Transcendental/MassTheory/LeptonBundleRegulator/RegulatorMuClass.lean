import QOU.Transcendental.MassTheory.LeptonBundleRegulator.RegulatorR2lClass

/-!
# `LeptonBundleRegulator`, step 4 of 5: `regulator_muClass`

Split from `QOU.Transcendental.MassTheory.LeptonBundleRegulator` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LeptonBundleRegulator.lean`.

Archimedean step: T1 regulator_muClass
-/

namespace QOU.Archimedean.LeptonBundleRegulator
open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.NahmBlochBridge
open QOU.Archimedean.NeumannZagierBloch QOU.Archimedean.LeptonBundleNahm
open QOU.Archimedean.NahmRegulator QOU.Archimedean.FiveTermProof QOU.MathlibExt

noncomputable section

variable {ι : Type*} [Fintype ι]
/-- **The `μ` regulator.** -/
theorem regulator_muClass {s : ℂ} (hs : s ^ 3 - 6 * s ^ 2 + 8 * s - 4 = 0) :
    regulator (nahmClass (muSolution hs)) =
      2 * blochD (muA s) + blochD (muB s) + 2 * blochD s := by
  rw [regulator_nahmClass, Fin.sum_univ_five]
  simp [muSolution, mkU]
  ring

end
end QOU.Archimedean.LeptonBundleRegulator
