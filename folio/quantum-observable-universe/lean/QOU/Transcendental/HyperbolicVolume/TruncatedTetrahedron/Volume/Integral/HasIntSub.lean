import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Integral.Defs

/-!
# The volume of a truncated tetrahedron is a sum over boundary triangles: `HasInt.sub`

A step of `Integral.lean`.

Archimedean step: T3 HasInt.sub
-/

set_option autoImplicit false

open MeasureTheory Set QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain TruncatedRegions

theorem HasInt.sub {f g : H3 → ℝ} {a b : ℝ} (hf : HasInt f a) (hg : HasInt g b) :
    HasInt (fun p => f p - g p) (a - b) :=
  ⟨hf.1.sub hg.1, by rw [integral_sub hf.1 hg.1, hf.2, hg.2]⟩

end QOU.HyperbolicVolume.TruncatedTetrahedron
