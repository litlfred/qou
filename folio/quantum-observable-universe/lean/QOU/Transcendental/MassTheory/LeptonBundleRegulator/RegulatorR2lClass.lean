import QOU.Transcendental.MassTheory.LeptonBundleRegulator.RegulatorNzClass

/-!
# `LeptonBundleRegulator`, step 3 of 5: `regulator_r2lClass`

Split from `QOU.Transcendental.MassTheory.LeptonBundleRegulator` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LeptonBundleRegulator.lean`.

Archimedean step: T1 regulator_r2lClass
-/

namespace QOU.Archimedean.LeptonBundleRegulator
open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.NahmBlochBridge
open QOU.Archimedean.NeumannZagierBloch QOU.Archimedean.LeptonBundleNahm
open QOU.Archimedean.NahmRegulator QOU.Archimedean.FiveTermProof QOU.MathlibExt

noncomputable section

variable {ι : Type*} [Fintype ι]
/-- **The `R²L` regulator.** -/
theorem regulator_r2lClass {y : ℂ} (hy : 2 * y ^ 2 - 3 * y + 2 = 0) :
    regulator (nahmClass (r2lSolution hy)) = blochD (1 / 2 + y) + 2 * blochD y := by
  rw [regulator_nahmClass, Fin.sum_univ_three]
  simp [r2lSolution, mkU]
  ring

end
end QOU.Archimedean.LeptonBundleRegulator
