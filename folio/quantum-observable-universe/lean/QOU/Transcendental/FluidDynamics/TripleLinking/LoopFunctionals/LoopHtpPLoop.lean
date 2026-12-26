import QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals.PLoopEq

/-!
# The linking numbers of a loop as additive functions: `loopHtp_pLoop`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals`.

Archimedean step: T2 `loopHtp_pLoop`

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

lemma loopHtp_pLoop {a : Off X Y} {γ γ' : Path a a} (h : γ.Homotopic γ') : LoopHtp X Y a (pLoop γ) (pLoop γ') := by
  obtain ⟨H⟩ := h
  refine ⟨fun q => H (projIcc 0 1 zero_le_one q.1, projIcc 0 1 zero_le_one q.2), ?_, fun _ => (H _).2, fun τ => ?_, fun τ => ?_, fun t ht => ?_, fun t ht => ?_⟩
  · exact continuous_subtype_val.comp (H.continuous.comp ((continuous_projIcc.comp continuous_fst).prodMk (continuous_projIcc.comp continuous_snd)))
  · simp
  · simp
  · rw [pLoop_eq _ ht]; simp [Path.extend, IccExtend]
  · rw [pLoop_eq _ ht]; simp [Path.extend, IccExtend]

end Paths

end QOU.TripleLinking
