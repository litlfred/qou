import QOU.Transcendental.MassTheory.BlochWignerPositive.BlochDPos

/-!
# `BlochWignerPositive`, step 7 of 9: `regulator_r2lClass_pos`

Split from `QOU.Transcendental.MassTheory.BlochWignerPositive` so that each module carries one archimedean step
(per-theorem strangler, bean qou-tnz8). The overview is in the root file, which holds
the three regulator statements and imports this chain. Names and namespaces are unchanged.

Archimedean step: T3 regulator_r2lClass_pos
-/

namespace QOU.Archimedean.BlochWignerPositive

open Real QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Archimedean.FiveTermProof
open QOU.Archimedean.NahmBlochBridge QOU.Archimedean.LeptonBundleNahm QOU.Archimedean.NeumannZagierBloch
open QOU.Archimedean.NahmRegulator QOU.Archimedean.LeptonBundleRegulator

noncomputable section

/-- **The `R²L` regulator is positive** at the upper-half-plane root. -/
theorem regulator_r2lClass_pos {y : ℂ} (hy : 2 * y ^ 2 - 3 * y + 2 = 0) (him : 0 < y.im) :
    0 < regulator (nahmClass (r2lSolution hy)) := by
  rw [regulator_r2lClass]
  have h1 : 0 < (1 / 2 + y).im := by simpa using him
  have := blochD_pos h1
  have := blochD_pos him
  linarith

end

end QOU.Archimedean.BlochWignerPositive
