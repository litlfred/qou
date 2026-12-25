import QOU.Transcendental.MassTheory.BlochWignerPositive.HasDerivAtLob

/-!
# `BlochWignerPositive`, step 3 of 9: `Lob_pi_sub`

Split from `QOU.Transcendental.MassTheory.BlochWignerPositive` so that each module carries one archimedean step
(per-theorem strangler, bean qou-tnz8). The overview is in the root file, which holds
the three regulator statements and imports this chain. Names and namespaces are unchanged.

Archimedean step: T3 Lob_pi_sub
-/

namespace QOU.Archimedean.BlochWignerPositive

open Real QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Archimedean.FiveTermProof
open QOU.Archimedean.NahmBlochBridge QOU.Archimedean.LeptonBundleNahm QOU.Archimedean.NeumannZagierBloch
open QOU.Archimedean.NahmRegulator QOU.Archimedean.LeptonBundleRegulator

noncomputable section

theorem Lob_pi_sub (x : ℝ) : Lob (π - x) = -Lob x := by
  unfold Lob
  rw [show 2 * (π - x) = -(2 * x) + 2 * π by ring, Cl_2_add_two_pi, Cl_2_neg]
  ring

end

end QOU.Archimedean.BlochWignerPositive
