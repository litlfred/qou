import QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals.HasDegsEqOfIHtp

/-!
# The linking numbers of a loop as additive functions: `unique`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals`.

Archimedean step: T2 `unique`

-- Ref: [dgkmsv2009] §2; J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma LoopDegs.unique {X Y : ℝ → S3} {r : ℤ} {c : ℝ → S3} {p q p' q' : ℤ} (h : LoopDegs X Y r c p q) (h' : LoopDegs X Y r c p' q') : p = p' ∧ q = q' := by
  have := HasDegs.eq_of_iHtp h h' (IHtp.refl h.umap.1 h.umap.2.1 h.umap.2.2)
  exact ⟨congrFun this 0, congrFun this 1⟩

end QOU.TripleLinking
