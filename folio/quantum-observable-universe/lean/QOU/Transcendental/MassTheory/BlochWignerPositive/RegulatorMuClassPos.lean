import QOU.Transcendental.MassTheory.BlochWignerPositive.RegulatorR2lClassPos

/-!
# `BlochWignerPositive`, step 8 of 9: `regulator_muClass_pos`

Split from `QOU.Transcendental.MassTheory.BlochWignerPositive` so that each module carries one archimedean step
(per-theorem strangler, bean qou-tnz8). The overview is in the root file, which holds
the three regulator statements and imports this chain. Names and namespaces are unchanged.

Archimedean step: T3 regulator_muClass_pos
-/

namespace QOU.Archimedean.BlochWignerPositive

open Real QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Archimedean.FiveTermProof
open QOU.Archimedean.NahmBlochBridge QOU.Archimedean.LeptonBundleNahm QOU.Archimedean.NeumannZagierBloch
open QOU.Archimedean.NahmRegulator QOU.Archimedean.LeptonBundleRegulator

noncomputable section

/-- **The `μ` regulator is positive** at the upper-half-plane root. -/
theorem regulator_muClass_pos {s : ℂ} (hs : s ^ 3 - 6 * s ^ 2 + 8 * s - 4 = 0)
    (him : 0 < s.im) : 0 < regulator (nahmClass (muSolution hs)) := by
  rw [regulator_muClass]
  have hre := tau_root_re_lt_one hs him
  have hA : 0 < (muA s).im := by
    simp [muA, pow_two, Complex.mul_im]; nlinarith
  have hB : 0 < (muB s).im := by
    simp [muB, pow_two, Complex.mul_im]; nlinarith
  have := blochD_pos hA
  have := blochD_pos hB
  have := blochD_pos him
  linarith

end

end QOU.Archimedean.BlochWignerPositive
