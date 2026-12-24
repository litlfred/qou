import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Integral.Defs

/-!
# The volume of a truncated tetrahedron is a sum over boundary triangles: `HasInt.neg`

A step of `Integral.lean`.

Archimedean step: T3 HasInt.neg
-/

set_option autoImplicit false

open MeasureTheory Set QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain TruncatedRegions

theorem HasInt.neg {f : H3 → ℝ} {a : ℝ} (hf : HasInt f a) : HasInt (fun p => -f p) (-a) :=
  ⟨hf.1.neg, by rw [integral_neg, hf.2]⟩

end QOU.HyperbolicVolume.TruncatedTetrahedron
