import QOU.Transcendental.BraidKnotOctonion.Clausen
import QOU.Transcendental.BraidKnotOctonion.Clausen.HasDerivAtCl2
import QOU.Transcendental.MassTheory.LeptonBundleRegulator
import QOU.Core.MuCubicRootRealPart
import QOU.Core.MuCubicRootComplex

/-!
# `BlochWignerPositive`, step 1 of 9: `continuous_Lob`

Split from `QOU.Transcendental.MassTheory.BlochWignerPositive` so that each module carries one archimedean step
(per-theorem strangler, bean qou-tnz8). The overview is in the root file, which holds
the three regulator statements and imports this chain. Names and namespaces are unchanged.

Archimedean step: T3 continuous_Lob
-/

namespace QOU.Archimedean.BlochWignerPositive

open Real QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Archimedean.FiveTermProof
open QOU.Archimedean.NahmBlochBridge QOU.Archimedean.LeptonBundleNahm QOU.Archimedean.NeumannZagierBloch
open QOU.Archimedean.NahmRegulator QOU.Archimedean.LeptonBundleRegulator

noncomputable section

theorem continuous_Lob : Continuous Lob := by
  have : Lob = fun t => Cl_2 (2 * t) / 2 := rfl
  rw [this]
  exact (QOU.Knot.continuous_Cl_2.comp (continuous_const.mul continuous_id)).div_const 2

end

end QOU.Archimedean.BlochWignerPositive
