import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology.Defs

/-!
# Additive functions of loops in the complement of a two-component link: `ring3_add_one`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology`.

Archimedean step: T2 `ring3_add_one`

-- Ref: J. W. Alexander, *A proof and extension of the Jordan–Brouwer separation theorem*, Trans. AMS 23 (1922); [dgkmsv2009] §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

lemma ring3_add_one (x₀ N M : E3) (ρ s : ℝ) : ring3 x₀ N M ρ (s + 1) = ring3 x₀ N M ρ s := by
  have e : π + 2 * π * (s + 1) = π + 2 * π * s + 2 * π := by ring
  simp only [ring3, e, cos_add_two_pi, sin_add_two_pi]

end QOU.TripleLinking
