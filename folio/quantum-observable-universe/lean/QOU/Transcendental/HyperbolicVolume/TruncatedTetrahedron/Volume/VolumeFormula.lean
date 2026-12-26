import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Congruence
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.ExplicitFormula

/-!
# The volume formula for truncated hyperbolic tetrahedra

Twice the volume of a truncated tetrahedron with the dihedral angles `|2π(θᵢ - 1/2)|` is the largest
value of an explicit sum of Lobachevsky functions. This is the formula of Murakami and Yano and of
Ushijima. The proof here follows Schläfli's formula: both sides have the same derivative on the
segment from the regular ideal octahedron, where they agree.

Archimedean step: T3 two_mul_vol_eq_sixJRate

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, Theorem 2.5.
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

/-- **The volume formula for truncated hyperbolic tetrahedra.** -/
theorem two_mul_vol_eq_sixJRate {θ : Fin 6 → ℝ} (h : IsHyperbolicType θ) {x : ℝ}
    (hx : x ∈ racahInterval θ) (hmax : IsMaxOn (phase θ) (racahInterval θ) x) {S : Set H3}
    (hS : IsTruncated (fun i => |2 * Real.pi * (θ i - 1 / 2)|) S) :
    2 * (H3.vol S).toReal = sixJRate θ x := by
  obtain ⟨y, hy, hc⟩ := exists_crit h
  rw [vol_of_isTruncated (isAngles_of_hyperbolic h) hS, sixJRate_eq,
    rate_eq_of_isMaxOn ⟨hx, hmax⟩ (isMaxOn_of_crit h hy hc)]
  exact twoVol_eq_rate h hy hc

end QOU.HyperbolicVolume.TruncatedTetrahedron
