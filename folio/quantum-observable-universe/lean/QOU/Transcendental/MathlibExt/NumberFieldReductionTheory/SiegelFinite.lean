import QOU.Transcendental.MathlibExt.NumberFieldReductionTheory.SiegelCover

/-!
# The comparison theorem in the stable range, step 2 of 3: `siegelFinite`

The overview is in `QOU.Transcendental.MathlibExt.NumberFieldReductionTheory`.

Archimedean step: T3 `GeneralLinear.siegelFinite`
-/

namespace MathlibExt.GeneralLinear

open Set NumberField NumberField.mixedEmbedding MeasureTheory SquareIntegrableForms Module
open scoped nonZeroDivisors

variable (K : Type) [Field K] [NumberField K] (N : ℕ)

variable {K N}

variable (K N) in
/-- **The finiteness property.** -/
theorem siegelFinite : SiegelFinite K N := by
  intro c a b
  obtain ⟨ρ, t, c', hρ, ht, hc', h⟩ := exists_siegelFrame K N c
  obtain ⟨m, hm, h₁⟩ := exists_denominator_mul (R := 𝓞 K) a b
  obtain ⟨m', hm', h₂⟩ := exists_denominator_mul (R := 𝓞 K) b⁻¹ a⁻¹
  have hf := finite_siegel_equiv_denom N hρ ht hc' (nonZeroDivisors.ne_zero (mul_mem hm hm'))
  let e := LinearMap.GeneralLinearGroup.generalLinearEquiv K (Fin N → K)
  refine Finite.of_finite_image (f := fun g => e (a * g * b)⁻¹) (hf.subset ?_)
    fun g _ g' _ hg => mul_left_cancel (mul_right_cancel (inv_injective (e.injective hg)))
  rintro _ ⟨g, ⟨hg, x, hx, hy⟩, rfl⟩
  refine ⟨fun v hv => ?_, fun v hv => ?_, mixedEquiv x⁻¹, ?_, ?_⟩
  · have h₃ := Submodule.smul_mem _ m (h₂ g⁻¹ (inv_mem hg) v hv)
    have h₄ : (↑(m * m' : 𝓞 K) : K) • e (a * g * b)⁻¹ v =
        m • (m' : K) • (↑(b⁻¹ * g⁻¹ * a⁻¹) : (Fin N → K) →ₗ[K] Fin N → K) v := by
      rw [show b⁻¹ * g⁻¹ * a⁻¹ = (a * g * b)⁻¹ by group, algebraMap_mul_smul]
      rfl
    rw [h₄]
    exact h₃
  · have h₃ := Submodule.smul_mem _ m' (h₁ g hg v hv)
    have h₄ : (↑(m * m' : 𝓞 K) : K) • (e (a * g * b)⁻¹).symm v =
        m' • (m : K) • (↑(a * g * b) : (Fin N → K) →ₗ[K] Fin N → K) v := by
      rw [mul_comm m, algebraMap_mul_smul]
      rfl
    rw [h₄]
    exact h₃
  · refine h x⁻¹ 1 ?_
    rwa [map_one, mul_one, inv_inv]
  · refine h x⁻¹ (a * g * b)⁻¹ ?_
    rwa [map_inv, mul_inv_rev, inv_inv, inv_inv, map_mul, map_mul, mul_assoc, mul_assoc]

end MathlibExt.GeneralLinear
