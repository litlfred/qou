import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FaceDerivative
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Lorentz

/-!
# Turning in a moving plane: `Bf_liftB_some`

A step of `PlaneTurn.lean`.

Archimedean step: T3 Bf_liftB_some
-/

set_option autoImplicit false

open QOU.FluidDynamics Filter Topology ComplexConjugate

namespace QOU.HyperbolicVolume.IdealSchlafli

theorem Bf_liftB_some (P : ℝ × ℂ × ℝ) (z : ℂ) : 2 * Bf P (liftB (some z)) =
    P.1 + P.2.2 * (z.re ^ 2 + z.im ^ 2) - 2 * (P.2.1.re * z.re + P.2.1.im * z.im) := by
  simp only [Bf, liftB, Complex.sq_norm, Complex.normSq_apply]; ring

end QOU.HyperbolicVolume.IdealSchlafli
