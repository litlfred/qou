import QOU.Transcendental.MathlibExt.ConeMeasure

/-!
# The identity component of the unit group acts transitively on the cone, step 1 of 2: `image_mul_mem_nhds`

The overview is in `QOU.Transcendental.MathlibExt.ConeTransitive`.

Archimedean step: T3 `HermitianSquares.image_mul_mem_nhds`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped Topology

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A] {G : Subgroup Aˣ}

/-- The orbits of an open normal subgroup are open. -/
theorem image_mul_mem_nhds [G.Normal] (hG : IsOpen (G : Set Aˣ)) (g : Aˣ) :
    (fun h => square (h * g)) '' (G : Set Aˣ) ∈ 𝓝 (square g) := by
  have h₁ := image_mem_nhds (hG.mem_nhds G.one_mem)
  have hc : ContinuousAt (sandwich (↑g⁻¹ : A) (star (↑g⁻¹ : A)) : Herm A →L[ℝ] Herm A) (square g) :=
    (ContinuousLinearMap.continuous _).continuousAt
  have h₀ : sandwich (↑g⁻¹ : A) (star (↑g⁻¹ : A)) (square g) = 1 := sandwich_inv_sandwich g 1
  rw [ContinuousAt, h₀] at hc
  filter_upwards [hc h₁] with x ⟨k, hk, hx⟩
  refine ⟨g * k * g⁻¹, Subgroup.Normal.conj_mem inferInstance k hk g, ?_⟩
  change square (g * k * g⁻¹ * g) = x
  rw [inv_mul_cancel_right, square_mul, hx]
  have h₂ := sandwich_inv_sandwich g⁻¹ x
  rwa [inv_inv] at h₂

end MathlibExt.HermitianSquares
