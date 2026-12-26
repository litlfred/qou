import QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals.PLoopEq

/-!
# The linking numbers of a loop as additive functions: `isConcat_pLoop`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals`.

Archimedean step: T2 `isConcat_pLoop`

-- Ref: [dgkmsv2009] §2; J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

section Paths

variable {X Y : ℝ → S3}

lemma isConcat_pLoop {a : Off X Y} (γ γ' : Path a a) : IsConcat (pLoop γ) (pLoop γ') (pLoop (γ.trans γ')) := by
  constructor
  · intro t ht h
    rw [pLoop_eq _ ht, pLoop_eq _ ⟨by linarith [ht.1], by linarith⟩, Path.extend_trans_of_le_half _ _ h]
  · intro t ht h
    rw [pLoop_eq _ ht, pLoop_eq _ ⟨by linarith, by linarith [ht.2]⟩, Path.extend_trans_of_half_le _ _ h]

end Paths

end QOU.TripleLinking
