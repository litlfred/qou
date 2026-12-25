import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger.ExistsIntSphDegTwo

/-!
# The degree of a map of the 3-torus into the 3-sphere is an integer: `exists_int_sphDeg`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger`.

Archimedean step: T2 `exists_int_sphDeg`

-- Ref: [dgkmsv2009] §2; J. Milnor, *Topology from the differentiable viewpoint*, §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion ContDiff

namespace QOU.TripleLinking

/-- **The degree of a `C¹` map of the 3-torus into the 3-sphere is an integer.** -/
theorem exists_int_sphDeg {f : E3 → ℍ[ℝ]} (hf : ContDiff ℝ 1 f) (p : IsPer f) (h1 : ∀ x, ‖f x‖ = 1) : ∃ n : ℤ, sphDeg f = n := by
  obtain ⟨G, G2, Gp, G1, Gu, -⟩ := exists_approx hf.continuous p h1
  obtain ⟨n, hn⟩ := (Gu 1 one_pos).exists
  rw [← sphDeg_near ((G2 n).of_le (by norm_num)) hf (Gp n) p (G1 n) h1 hn]
  exact exists_int_sphDeg_two (G2 n) (Gp n) (G1 n)

end QOU.TripleLinking
