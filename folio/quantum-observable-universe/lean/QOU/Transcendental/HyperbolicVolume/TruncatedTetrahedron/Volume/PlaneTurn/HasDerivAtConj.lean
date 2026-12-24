import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FaceDerivative
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Lorentz

/-!
# Turning in a moving plane: `hasDerivAt_conj`

A step of `PlaneTurn.lean`.

Archimedean step: T3 hasDerivAt_conj
-/

set_option autoImplicit false

open QOU.FluidDynamics Filter Topology ComplexConjugate

namespace QOU.HyperbolicVolume.IdealSchlafli

theorem hasDerivAt_conj {f : ℝ → ℂ} {f' : ℂ} {t : ℝ} (h : HasDerivAt f f' t) :
    HasDerivAt (fun s => conj (f s)) (conj f') t :=
  Complex.conjCLE.toContinuousLinearMap.hasFDerivAt.comp_hasDerivAt t h

end QOU.HyperbolicVolume.IdealSchlafli
