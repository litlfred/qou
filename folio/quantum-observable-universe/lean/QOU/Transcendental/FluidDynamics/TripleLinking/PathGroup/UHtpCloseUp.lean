import QOU.Transcendental.FluidDynamics.TripleLinking.PathGroup.ContinuousCloseUp
import QOU.Transcendental.FluidDynamics.TripleLinking.PathGroup.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.PathGroup.UMapCloseUp
import QOU.Transcendental.FluidDynamics.TripleLinking.PathGroup.UQNorm

/-!
# The group of paths of maps of the 2-torus into the 3-sphere: `uHtp_closeUp`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PathGroup`.

Archimedean step: T2 `uHtp_closeUp`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma uHtp_closeUp {K : ℝ × (ℝ × E3) → UQ} (hK : Continuous K) (p : ∀ (τ t : ℝ) (x : E3) (i : Fin 3), K (τ, (t, x + Pi.single i 1)) = K (τ, (t, x)))
    (h : ∀ τ x, K (τ, (0, x)) = K (τ, (1, x))) : UHtp (closeUp fun q => K (0, q)) (closeUp fun q => K (1, q)) :=
  ⟨fun q => K (q.1, (Int.fract (q.2 2), q.2)), continuous_closeUp hK h, fun τ =>
    (uMap_closeUp (W := ⟨fun q => K (τ, q), hK.comp (continuous_const.prodMk continuous_id)⟩) (p τ) (h τ)).per, fun _ => UQ.norm _, fun _ => rfl, fun _ => rfl⟩

end QOU.TripleLinking
