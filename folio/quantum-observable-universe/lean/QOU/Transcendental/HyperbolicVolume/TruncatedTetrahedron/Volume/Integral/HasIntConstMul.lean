import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Integral.Defs

/-!
# The volume of a truncated tetrahedron is a sum over boundary triangles: `HasInt.const_mul`

A step of `Integral.lean`.

Archimedean step: T3 HasInt.const_mul
-/

set_option autoImplicit false

open MeasureTheory Set QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain TruncatedRegions

theorem HasInt.const_mul {f : H3 → ℝ} {a : ℝ} (r : ℝ) (hf : HasInt f a) :
    HasInt (fun p => r * f p) (r * a) :=
  ⟨hf.1.const_mul r, by rw [integral_const_mul, hf.2]⟩

end QOU.HyperbolicVolume.TruncatedTetrahedron
