import QOU.Transcendental.HyperbolicVolume.Isometry.FixAll

/-!
# The isometries of H³: `conjH_conjH`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.Isometry`.

Archimedean step: T3 `conjH_conjH`
-/

set_option autoImplicit false

open MeasureTheory Set
open scoped ComplexConjugate
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

theorem conjH_conjH (p : H3) : conjH (conjH p) = p := H3.ext (Complex.conj_conj _) rfl

end QOU.HyperbolicVolume
