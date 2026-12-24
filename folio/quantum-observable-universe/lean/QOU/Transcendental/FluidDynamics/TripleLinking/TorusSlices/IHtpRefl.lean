import QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices.Defs

/-!
# Degrees of continuous maps of the 3-torus into the 2-sphere on the coordinate tori: `refl`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices`.

Archimedean step: T2 `refl`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma IHtp.refl {G : E3 → ℍ[ℝ]} (hc : Continuous G) (hp : IsPer G) (h : ∀ x, IsUI (G x)) : IHtp G G :=
  ⟨fun q => G q.2, hc.comp continuous_snd, fun _ => hp, fun _ => h _, fun _ => rfl, fun _ => rfl⟩

end QOU.TripleLinking
