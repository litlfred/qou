import QOU.Transcendental.MathlibExt.ClausenFunctionMathlibFiller
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.PairwiseDistinct
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.ImpliesBorelZagier

/-!
# `CatalanClausenBridge`, step 1 of 3: `cos_nat_mul_pi'`

Split from `QOU.Transcendental.MassTheory.CatalanClausenBridge` so that each module carries one archimedean step
(issue #12834). The file's overview is in `CatalanClausenBridge.lean`.

Archimedean step: T1 cos_nat_mul_pi'
-/

open Real QOU.Archimedean _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.BlochWignerLobachevsky
open _root_.ClausenFunctionMathlibFiller
namespace QOU.Archimedean
open _root_.BlochWignerLobachevsky _root_.DilogReflection _root_.ConstantOffOnePoint
open _root_.ClausenFunctionMathlibFiller

theorem cos_nat_mul_pi' (k : Nat) : Real.cos ((k : Real) * Real.pi) = (-1)^k := by
  induction k with
  | zero => simp
  | succ n ih =>
      have : ((n+1 : Nat) : Real) * Real.pi = (n : Real) * Real.pi + Real.pi := by
        push_cast; ring
      rw [this, Real.cos_add_pi, ih]; ring

end QOU.Archimedean
