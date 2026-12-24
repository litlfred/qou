import QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices.IHtpRefl
import QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices.SphMapIsUI

/-!
# Degrees of continuous maps of the 3-torus into the 2-sphere on the coordinate tori: `hasDegs`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices`.

Archimedean step: T2 `hasDegs`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma SphMap.hasDegs {G : E3 → ℍ[ℝ]} {p : Fin 3 → ℤ} (h : SphMap G p) : HasDegs G p := ⟨G, h, IHtp.refl h.smooth.continuous h.per h.isUI⟩

end QOU.TripleLinking
