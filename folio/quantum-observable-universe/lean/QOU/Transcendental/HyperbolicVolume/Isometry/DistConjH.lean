import QOU.Transcendental.HyperbolicVolume.Isometry.ConjHConjH

/-!
# The isometries of H³: `dist_conjH`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.Isometry`.

Archimedean step: T3 `dist_conjH`
-/

set_option autoImplicit false

open MeasureTheory Set
open scoped ComplexConjugate
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

theorem dist_conjH (p q : H3) : dist (conjH p) (conjH q) = dist p q := by
  have h : ‖(conjH p).z - (conjH q).z‖ = ‖p.z - q.z‖ := by
    change ‖conj p.z - conj q.z‖ = _
    rw [← map_sub, Complex.norm_conj]
  rw [H3.dist_def, H3.dist_def, h]; rfl

end QOU.HyperbolicVolume
