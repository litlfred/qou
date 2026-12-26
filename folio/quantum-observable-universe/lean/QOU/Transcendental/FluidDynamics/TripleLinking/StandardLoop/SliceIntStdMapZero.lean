import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.PDerStdMapNe

/-!
# A path from `1` to `exp (-2π t i)` and the degree of the loop of rotations that it gives: `sliceInt_stdMap_zero`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop`.

Archimedean step: T2 `sliceInt_stdMap_zero`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma sliceInt_stdMap_zero {i j : Fin 3} (h : (i + 1 ≠ 2 ∧ i + 1 ≠ j) ∨ (i + 2 ≠ 2 ∧ i + 2 ≠ j)) (s : ℝ) : sliceInt (stdMap j) i s = 0 := by
  refine integral_eq_zero_of_ae (Eventually.of_forall fun y => ?_)
  rcases h with h | h
  · simp only [pDer_stdMap_ne h.1 h.2]; simp [vol3]
  · simp only [pDer_stdMap_ne h.1 h.2]; simp [vol3]

end QOU.TripleLinking
