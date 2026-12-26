import QOU.Transcendental.SolovayKitaev.TangentLimit.IsTangentLie

/-!
# Elements that converge to the identity give a tangent direction

Let a closed subgroup of the unitary group of a finite-dimensional C*-algebra contain elements
`y j ≠ 1` with `y j → 1`. After division by the distance to `1`, a subsequence of `y j - 1`
converges to a unit vector `X`, and `X` is tangent to the subgroup
(`exists_tangent_of_tendsto_one`).

Why. The power `y ^ k` differs from `1 + k (y - 1)` by at most `(k ‖y - 1‖) ^ 2`. With
`k` near `t / ‖y - 1‖` the powers stay in a compact group, and a limit point is
`1 + t X` up to `t ^ 2`.

The tangent space is a real Lie algebra (`IsTangent.lie`), it is preserved by every unitary
that normalises the subgroup (`conj_mem_tangentSpace_of_normal`), and it is functorial
(`map_mem_tangentSpace`).

Archimedean step: T3 `map_mem_tangentSpace`
-/

namespace QOU.InformationTheory

open Filter Topology

variable {𝓡 : Type*} [NormedRing 𝓡] [NormedAlgebra ℝ 𝓡] [StarRing 𝓡] [CStarRing 𝓡]
  [StarModule ℝ 𝓡] [Nontrivial 𝓡]

omit [StarModule ℝ 𝓡] in
/-- The tangent space is functorial for contractions that map one subgroup into another. -/
theorem map_mem_tangentSpace {𝓢 : Type*} [NormedRing 𝓢] [NormedAlgebra ℝ 𝓢] [StarRing 𝓢]
    [CStarRing 𝓢] [StarModule ℝ 𝓢] [Nontrivial 𝓢] {K : Subgroup (unitary 𝓡)}
    {K' : Subgroup (unitary 𝓢)} (f : 𝓡 →ₗ[ℝ] 𝓢) (f1 : f 1 = 1) (hf : ∀ x, ‖f x‖ ≤ ‖x‖)
    (hK : ∀ g ∈ K, ∃ g' ∈ K', (g' : 𝓢) = f g) {X : 𝓡} (hX : X ∈ tangentSpace K) :
    f X ∈ tangentSpace K' := by
  obtain ⟨c, hc, H⟩ := hX
  refine ⟨c, hc, fun t => ?_⟩
  obtain ⟨g, hg, h⟩ := H t
  obtain ⟨g', hg', e⟩ := hK g hg
  refine ⟨g', hg', ?_⟩
  rw [e, ← f1, ← map_smul, ← map_sub, ← map_sub]
  exact (hf _).trans h

end QOU.InformationTheory
