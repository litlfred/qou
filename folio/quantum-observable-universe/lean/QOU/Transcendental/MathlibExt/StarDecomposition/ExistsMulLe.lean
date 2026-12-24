import QOU.Transcendental.MathlibExt.StarDecomposition.ExistsCurve

/-!
# Equivariant forms for the units of an algebra with involution, step 4 of 5: `exists_mul_le`

The overview is in `QOU.Transcendental.MathlibExt.StarDecomposition`.

Archimedean step: T3 `StarDecomposition.exists_mul_le`
-/

namespace MathlibExt.StarDecomposition

open Set Function MeasureTheory Filter SmoothVectors EquivariantDecomposition CasimirDecomposition
  LieCohomology PositiveTrace
open scoped Topology InnerProductSpace ContDiff

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [StarRing A]
  [StarModule ℝ A] [FiniteDimensional ℝ A]

variable {τ : A →ₗ[ℝ] ℝ}

omit [CompleteSpace A] in
/-- The trace of `x x*` bounds the square of the norm. -/
theorem exists_mul_le (h : IsPositiveTrace τ) :
    ∃ c : ℝ, 0 < c ∧ ∀ x, c * ‖x‖ ^ 2 ≤ τ (x * star x) := by
  have : ContinuousStar A := continuousStar
  have : ProperSpace A := FiniteDimensional.proper_real A
  have hτ : Continuous τ := LinearMap.continuous_of_finiteDimensional τ
  have hc : Continuous fun x : A => τ (x * star x) := hτ.comp (continuous_id.mul continuous_star)
  rcases (Metric.sphere (0 : A) 1).eq_empty_or_nonempty with he | hne
  · refine ⟨1, one_pos, fun x => ?_⟩
    have hx : x = 0 := by
      by_contra hx
      have h₁ : ‖x‖⁻¹ • x ∈ Metric.sphere (0 : A) 1 := by
        rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm,
          inv_mul_cancel₀ (norm_ne_zero_iff.2 hx)]
      rw [he] at h₁
      exact h₁
    rw [hx, zero_mul, map_zero, norm_zero]
    simp
  · obtain ⟨z, hz, hz'⟩ := (isCompact_sphere (0 : A) 1).exists_isMinOn hne hc.continuousOn
    refine ⟨τ (z * star z), h.pos z fun h₀ => ?_, fun x => ?_⟩
    · rw [h₀, mem_sphere_zero_iff_norm, norm_zero] at hz
      exact zero_ne_one hz
    · by_cases hx : x = 0
      · rw [hx, zero_mul, map_zero, norm_zero]
        simp
      have hn := norm_ne_zero_iff.2 hx
      have h₁ : ‖x‖⁻¹ • x ∈ Metric.sphere (0 : A) 1 := by
        rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ hn]
      have h₂ : τ (z * star z) ≤ ‖x‖⁻¹ * (‖x‖⁻¹ * τ (x * star x)) := by
        have h₃ : τ (z * star z) ≤ τ ((‖x‖⁻¹ • x) * star (‖x‖⁻¹ • x)) := hz' h₁
        rwa [star_smul, star_trivial (‖x‖⁻¹), smul_mul_smul_comm, map_smul, smul_eq_mul,
            mul_assoc] at h₃
      calc τ (z * star z) * ‖x‖ ^ 2 ≤ ‖x‖⁻¹ * (‖x‖⁻¹ * τ (x * star x)) * ‖x‖ ^ 2 :=
            mul_le_mul_of_nonneg_right h₂ (sq_nonneg _)
        _ = τ (x * star x) := by field_simp

end MathlibExt.StarDecomposition
