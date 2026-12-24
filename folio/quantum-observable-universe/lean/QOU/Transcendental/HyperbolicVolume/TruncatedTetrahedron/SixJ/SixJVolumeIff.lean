import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.ExistsAdmissible
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.ExistsIsMaxOnPhase
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.TendstoGrowth

/-!
# Costantino's theorem as a volume formula

For `θ` of hyperbolic type and `bⁿ/n → θ`, the growth of the `6j`-symbols of `bⁿ` at `exp(2πi/n)`
converges to an explicit sum of Lobachevsky functions, `sixJRate θ x`, where `x` is the point at
which the phase function is largest. So Theorem 1.2 of the source is equivalent to a statement of
hyperbolic geometry alone: the truncated tetrahedron with the angles `|2π(θᵢ - 1/2)|` exists and has
volume `sixJRate θ x / 2`. This is the volume formula of Murakami and Yano and of Ushijima, which
the source cites. It is proved in `Volume/VolumeFormula.lean`.

Archimedean step: T3 sixJVolume_iff

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, Theorems 1.2, 2.5 and 3.9.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Filter Topology Real BlochWignerLobachevsky QOU.FluidDynamics

variable {θ : Fin 6 → ℝ} {c : ℕ → Fin 6 → ℕ}

/-- **Costantino's Theorem 1.2 as a volume formula**: the statement `SixJVolume`
holds if and only if, for every `θ` of hyperbolic type, truncated tetrahedra with the angles
`|2π(θᵢ - 1/2)|` exist and each has volume `sixJRate θ x / 2`. -/
theorem sixJVolume_iff : SixJVolume ↔ ∀ θ : Fin 6 → ℝ, IsHyperbolicType θ →
    ∀ x ∈ racahInterval θ, IsMaxOn (phase θ) (racahInterval θ) x →
    (∃ S, IsTruncated (fun i => |2 * π * (θ i - 1 / 2)|) S) ∧
      ∀ S, IsTruncated (fun i => |2 * π * (θ i - 1 / 2)|) S →
        2 * (H3.vol S).toReal = sixJRate θ x := by
  refine forall₂_congr fun θ hθ => ⟨fun ⟨hS, H⟩ x hx hmax => ⟨hS, fun S hT => ?_⟩, fun H => ?_⟩
  · obtain ⟨c, hc, h⟩ := exists_admissible hθ
    exact tendsto_nhds_unique (H S hT c hc h) (tendsto_growth hθ hc h hx hmax)
  · obtain ⟨x, hx, hmax⟩ := exists_isMaxOn_phase hθ
    refine ⟨(H x hx hmax).1, fun S hT c hc h => ?_⟩
    rw [(H x hx hmax).2 S hT]
    exact tendsto_growth hθ hc h hx hmax

end QOU.HyperbolicVolume.TruncatedTetrahedron
