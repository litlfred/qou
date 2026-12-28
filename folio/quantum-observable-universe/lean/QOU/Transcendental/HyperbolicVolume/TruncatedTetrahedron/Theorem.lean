import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.SixJVolumeIff
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.VolumeFormula

/-!
# Costantino, Theorem 1.2

For `θ` of hyperbolic type and admissible `bⁿ` with `bⁿ/n → θ`, the growth of the quantum
`6j`-symbols of `bⁿ` at `exp(2πi/n)` is twice the volume of the truncated tetrahedron with the
dihedral angles `|2π(θᵢ - 1/2)|`. That tetrahedron exists, and all of them have the same volume.

Archimedean step: T3 sixJVolume

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, Theorem 1.2.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

/-- **Costantino's theorem**: the growth of the quantum `6j`-symbols of hyperbolic type is twice the
volume of a truncated tetrahedron.

Cited result: arxiv-math-0611399v4#theorem:1.2 -/
theorem sixJVolume : SixJVolume :=
  sixJVolume_iff.2 fun _ h _ hx hmax =>
    ⟨exists_isTruncated (isAngles_of_hyperbolic h), fun _ hS => two_mul_vol_eq_sixJRate h hx hmax hS⟩

end QOU.HyperbolicVolume.TruncatedTetrahedron
