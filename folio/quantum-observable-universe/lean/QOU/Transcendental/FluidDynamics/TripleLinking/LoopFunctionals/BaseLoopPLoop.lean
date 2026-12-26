import QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals.PerCurvePerL

/-!
# The linking numbers of a loop as additive functions: `baseLoop_pLoop`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals`.

Archimedean step: T2 `baseLoop_pLoop`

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

lemma baseLoop_pLoop {a : Off X Y} (γ : Path a a) : BaseLoop X Y a (pLoop γ) :=
  ⟨perCurve_perL (continuous_subtype_val.comp γ.continuous_extend) (by simp), fun _ => (γ.extend _).2, by simp [pLoop, perL]⟩

end Paths

end QOU.TripleLinking
