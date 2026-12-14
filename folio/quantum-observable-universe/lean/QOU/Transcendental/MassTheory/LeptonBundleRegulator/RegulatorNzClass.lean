import QOU.Transcendental.MassTheory.LeptonBundleRegulator.RegulatorNahmClass

/-!
# `LeptonBundleRegulator`, step 2 of 5: `regulator_nzClass`

Split from `QOU.Transcendental.MassTheory.LeptonBundleRegulator` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LeptonBundleRegulator.lean`.

Archimedean step: T1 regulator_nzClass
-/

namespace QOU.Archimedean.LeptonBundleRegulator
open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.NahmBlochBridge
open QOU.Archimedean.NeumannZagierBloch QOU.Archimedean.LeptonBundleNahm
open QOU.Archimedean.NahmRegulator QOU.Archimedean.FiveTermProof QOU.MathlibExt

noncomputable section

variable {ι : Type*} [Fintype ι]
/-- **The regulator of a Neumann–Zagier class** is the sum of `D` over its shapes. -/
theorem regulator_nzClass {A B : Matrix ι ι ℤ} (s : NZSolution ℂ ι A B) :
    regulator (nzClass s) = ∑ i, blochD (s.w i : ℂ) := by
  rw [nzClass, nzSum, QuotientAddGroup.mk_sum, map_sum]
  refine Finset.sum_congr rfl fun i _ => regulator_mk_gen (s.w i).ne_zero ?_
  intro h
  have := (s.w' i).ne_zero
  rw [s.hw' i, h, sub_self] at this
  exact this rfl

end
end QOU.Archimedean.LeptonBundleRegulator
