import QOU.Transcendental.SolovayKitaev.TangentLimit.Tendsto

/-!
# star eq neg of mem tangentSpace

Tangent directions are skew.

One step of `TangentLimit.lean`.

Archimedean step: T3 `star_eq_neg_of_mem_tangentSpace`
-/

namespace QOU.InformationTheory

open Filter Topology

variable {𝓡 : Type*} [NormedRing 𝓡] [NormedAlgebra ℝ 𝓡] [StarRing 𝓡] [CStarRing 𝓡]
  [StarModule ℝ 𝓡] [Nontrivial 𝓡]

/-- Tangent directions are skew. -/
theorem star_eq_neg_of_mem_tangentSpace {K : Subgroup (unitary 𝓡)} {X : 𝓡}
    (hX : X ∈ tangentSpace K) : star X = -X := by
  obtain ⟨g, -, h1, h2⟩ := IsTangent.tendsto hX
  have h3 := (((continuous_star.tendsto _).comp h1).mul h2).neg
  rw [star_one, one_mul] at h3
  refine tendsto_nhds_unique ((continuous_star.tendsto _).comp h2) (h3.congr fun j => ?_)
  have h : star (g j : 𝓡) * (g j : 𝓡) = 1 := unitary.star_mul_self_of_mem (g j).2
  show -(star (g j : 𝓡) * _) = star (((j : ℝ) + 1) • ((g j : 𝓡) - 1))
  rw [star_smul, star_trivial ((j : ℝ) + 1), star_sub, star_one, mul_smul_comm, mul_sub, h, mul_one, ← smul_neg,
    neg_sub]

end QOU.InformationTheory
