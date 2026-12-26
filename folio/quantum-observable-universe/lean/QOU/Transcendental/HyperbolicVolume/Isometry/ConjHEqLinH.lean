import QOU.Transcendental.HyperbolicVolume.Isometry.IsometryClassification

/-!
# The isometries of H³: `conjH_eq_linH`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.Isometry`.

Archimedean step: T3 `conjH_eq_linH`
-/

set_option autoImplicit false

open MeasureTheory Set
open scoped ComplexConjugate
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

theorem conjH_eq_linH (p : H3) : conjH p = linH Complex.conjAe.toLinearEquiv one_pos p :=
  H3.ext rfl (one_mul _).symm

end QOU.HyperbolicVolume
