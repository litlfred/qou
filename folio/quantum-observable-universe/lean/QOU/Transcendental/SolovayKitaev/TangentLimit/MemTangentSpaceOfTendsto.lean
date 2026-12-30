import QOU.Transcendental.SolovayKitaev.TangentLimit.ExistsMemOfTendsto

/-!
# mem tangentSpace of tendsto

**A sequence converging to the identity gives a tangent direction.**

One step of `TangentLimit.lean`.

Archimedean step: T3 `mem_tangentSpace_of_tendsto`
-/

namespace QOU.InformationTheory

open Filter Topology

variable {𝓡 : Type*} [NormedRing 𝓡] [NormedAlgebra ℝ 𝓡] [StarRing 𝓡] [CStarRing 𝓡]
  [StarModule ℝ 𝓡] [Nontrivial 𝓡]

omit [StarModule ℝ 𝓡] in
/-- **A sequence converging to the identity gives a tangent direction.** -/
theorem mem_tangentSpace_of_tendsto [FiniteDimensional ℝ 𝓡] {K : Subgroup (unitary 𝓡)}
    (hK : IsClosed (K : Set (unitary 𝓡))) {y : ℕ → unitary 𝓡} (hy : ∀ j, y j ∈ K) {ε : ℕ → ℝ}
    (hε : ∀ j, 0 < ε j) (hε0 : Tendsto ε atTop (𝓝 0)) (hyε : ∀ j, ‖(y j : 𝓡) - 1‖ = ε j) {X : 𝓡}
    (hX : Tendsto (fun j => (ε j)⁻¹ • ((y j : 𝓡) - 1)) atTop (𝓝 X)) : X ∈ tangentSpace K := by
  have hinv : ∀ j, ((y j)⁻¹ : unitary 𝓡).1 - 1 = -(((y j)⁻¹ : unitary 𝓡).1 * ((y j : 𝓡) - 1)) := by
    intro j
    have h : ((y j)⁻¹ : unitary 𝓡).1 * (y j : 𝓡) = 1 := Unitary.star_mul_self_of_mem (y j).2
    rw [mul_sub, h, mul_one]; abel
  have hy1 : Tendsto (fun j => ((y j)⁻¹ : unitary 𝓡).1) atTop (𝓝 1) := by
    rw [tendsto_iff_norm_sub_tendsto_zero]
    refine hε0.congr fun j => ?_
    rw [← hyε j, ← norm_star ((y j : 𝓡) - 1), star_sub, star_one]; rfl
  refine ⟨1, zero_le_one, fun t => ?_⟩
  rcases le_total 0 t with ht | ht
  · exact exists_mem_of_tendsto hK hy hε hε0 hyε hX ht
  · obtain ⟨g, hg, h⟩ := exists_mem_of_tendsto (X := -X) hK (fun j => K.inv_mem (hy j)) hε hε0
      (fun j => by rw [← hyε j, ← norm_star ((y j : 𝓡) - 1), star_sub, star_one]; rfl)
      (by
        have := (hy1.mul hX).neg
        rw [one_mul] at this
        refine this.congr fun j => ?_
        rw [hinv, mul_smul_comm, smul_neg]) (neg_nonneg.2 ht)
    exact ⟨g, hg, by simpa using h⟩

end QOU.InformationTheory
