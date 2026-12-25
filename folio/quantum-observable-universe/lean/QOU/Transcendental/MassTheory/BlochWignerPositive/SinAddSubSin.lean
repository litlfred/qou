import QOU.Transcendental.MassTheory.BlochWignerPositive.LobPiSub

/-!
# `BlochWignerPositive`, step 4 of 9: `sin_add_sub_sin`

Split from `QOU.Transcendental.MassTheory.BlochWignerPositive` so that each module carries one archimedean step
(per-theorem strangler, bean qou-tnz8). The overview is in the root file, which holds
the three regulator statements and imports this chain. Names and namespaces are unchanged.

Archimedean step: T3 sin_add_sub_sin
-/

namespace QOU.Archimedean.BlochWignerPositive

open Real QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Archimedean.FiveTermProof
open QOU.Archimedean.NahmBlochBridge QOU.Archimedean.LeptonBundleNahm QOU.Archimedean.NeumannZagierBloch
open QOU.Archimedean.NahmRegulator QOU.Archimedean.LeptonBundleRegulator

noncomputable section

/-- `sin(α + β) − sin α = 2 sin(β/2) cos(α + β/2)`. -/
theorem sin_add_sub_sin (α β : ℝ) :
    Real.sin (α + β) - Real.sin α = 2 * Real.sin (β / 2) * Real.cos (α + β / 2) := by
  rw [Real.sin_sub_sin]
  congr 2 <;> ring_nf

end

end QOU.Archimedean.BlochWignerPositive
