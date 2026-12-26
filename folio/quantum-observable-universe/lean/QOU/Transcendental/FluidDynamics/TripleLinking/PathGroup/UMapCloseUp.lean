import QOU.Transcendental.FluidDynamics.TripleLinking.PathGroup.ContinuousCloseUp
import QOU.Transcendental.FluidDynamics.TripleLinking.PathGroup.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.PathGroup.UQNorm

/-!
# The group of paths of maps of the 2-torus into the 3-sphere: `uMap_closeUp`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PathGroup`.

Archimedean step: T2 `uMap_closeUp`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma uMap_closeUp {W : C(ℝ × E3, UQ)} (p : ∀ (t : ℝ) (x : E3) (i : Fin 3), W (t, x + Pi.single i 1) = W (t, x)) (h : ∀ x, W (0, x) = W (1, x)) :
    UMap (closeUp W) := by
  refine ⟨?_, fun x i => ?_, fun x => UQ.norm _⟩
  · exact (continuous_closeUp (Y := Unit) (K := fun q => W q.2) (W.continuous.comp continuous_snd) (fun _ => h)).comp
      (continuous_const.prodMk continuous_id : Continuous fun x : E3 => ((), x))
  · have : Int.fract ((x + Pi.single i 1 : E3) 2) = Int.fract (x 2) := by
      rw [Pi.add_apply, Pi.single_apply]; split_ifs
      · exact Int.fract_add_one _
      · rw [add_zero]
    simp only [closeUp, this, p]

end QOU.TripleLinking
