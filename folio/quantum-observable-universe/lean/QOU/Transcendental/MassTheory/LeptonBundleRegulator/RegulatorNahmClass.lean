import QOU.MassTheory.LeptonBundleNahm
import QOU.MassTheory.RaLDeterminant
import QOU.Transcendental.MassTheory.NahmRegulator

/-!
# `LeptonBundleRegulator`, step 1 of 5: `regulator_nahmClass`

Split from `QOU.Transcendental.MassTheory.LeptonBundleRegulator` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LeptonBundleRegulator.lean`.

Archimedean step: T1 regulator_nahmClass
-/

namespace QOU.Archimedean.LeptonBundleRegulator
open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.NahmBlochBridge
open QOU.Archimedean.NeumannZagierBloch QOU.Archimedean.LeptonBundleNahm
open QOU.Archimedean.NahmRegulator QOU.Archimedean.FiveTermProof QOU.MathlibExt

noncomputable section

variable {ι : Type*} [Fintype ι]

/-- **The regulator of a Nahm class** is the sum of `D` over its shapes. -/
theorem regulator_nahmClass {A : Matrix ι ι ℤ} (s : NahmSolution ℂ ι A) :
    regulator (nahmClass s) = ∑ i, blochD (s.w i : ℂ) := by
  rw [nahmClass, nahmSum, QuotientAddGroup.mk_sum, map_sum]
  exact Finset.sum_congr rfl fun i _ => regulator_mk_gen (s.w i).ne_zero (s.ne_one i)

end
end QOU.Archimedean.LeptonBundleRegulator
