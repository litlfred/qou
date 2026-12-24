import QOU.Transcendental.SolovayKitaev.TangentLimit.ExistsTangentOfTendstoOne

/-!
# conj mem tangentSpace of normal

A unitary that normalises `K` preserves the tangent space of `K`.

One step of `TangentLimit.lean`.

Archimedean step: T3 `conj_mem_tangentSpace_of_normal`
-/

namespace QOU.InformationTheory

open Filter Topology

variable {𝓡 : Type*} [NormedRing 𝓡] [NormedAlgebra ℝ 𝓡] [StarRing 𝓡] [CStarRing 𝓡]
  [StarModule ℝ 𝓡] [Nontrivial 𝓡]

/-! ## The tangent space as a Lie algebra -/

omit [StarModule ℝ 𝓡] in
/-- A unitary that normalises `K` preserves the tangent space of `K`. -/
theorem conj_mem_tangentSpace_of_normal {K : Subgroup (unitary 𝓡)} {X : 𝓡}
    (hX : X ∈ tangentSpace K) {h : unitary 𝓡} (hh : ∀ g ∈ K, h * g * h⁻¹ ∈ K) :
    (h : 𝓡) * X * star (h : 𝓡) ∈ tangentSpace K := by
  obtain ⟨c, hc, H⟩ := hX
  refine ⟨c, hc, fun t => ?_⟩
  obtain ⟨g, hg, hgt⟩ := H t
  refine ⟨h * g * h⁻¹, hh g hg, ?_⟩
  have e : ((h * g * h⁻¹ : unitary 𝓡) : 𝓡) - 1 - t • ((h : 𝓡) * X * star (h : 𝓡)) =
      (h : 𝓡) * ((g : 𝓡) - 1 - t • X) * star (h : 𝓡) := by
    have h1 : (h : 𝓡) * star (h : 𝓡) = 1 := unitary.mul_star_self_of_mem h.2
    rw [mul_sub, mul_sub, sub_mul, sub_mul, mul_one, h1, mul_smul_comm, smul_mul_assoc]
    rfl
  rw [e]
  calc _ ≤ ‖(h : 𝓡)‖ * ‖(g : 𝓡) - 1 - t • X‖ * ‖star (h : 𝓡)‖ :=
        (norm_mul_le _ _).trans (mul_le_mul_of_nonneg_right (norm_mul_le _ _) (norm_nonneg _))
    _ = ‖(g : 𝓡) - 1 - t • X‖ := by rw [norm_star, CStarRing.norm_coe_unitary, one_mul, mul_one]
    _ ≤ _ := hgt

end QOU.InformationTheory
