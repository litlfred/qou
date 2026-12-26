import QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals.PerLEq

/-!
# The linking numbers of a loop as additive functions: `pLoop_eq`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals`.

Archimedean step: T2 `pLoop_eq`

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

lemma pLoop_eq {a : Off X Y} (γ : Path a a) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) : pLoop γ t = γ.extend t := perL_eq (by simp) ht

end Paths

end QOU.TripleLinking
