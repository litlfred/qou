import QOU.Transcendental.MathlibExt.HaarUnits.ContinuousModulus

/-!
# Haar measure on the units of a finite-dimensional algebra, step 2 of 6: `map_haar`

The overview is in `QOU.Transcendental.MathlibExt.HaarUnits`.

Archimedean step: T3 `HaarUnits.map_haar`
-/

namespace MathlibExt.HaarUnits

open MeasureTheory Measure SmoothVectors UnitModulus
open scoped ENNReal

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A] [MeasurableSpace A] [BorelSpace A]

variable [FiniteDimensional ℝ A] [CompleteSpace A] {μ : Measure A} [μ.IsAddHaarMeasure]

/-- **The measure is preserved** by a bijection of the units that comes from a linear map whose
determinant is `±` the factor by which the density changes. -/
theorem map_haar {e : Aˣ ≃ᵐ Aˣ} {f : A →ₗ[ℝ] A} (hf : ∀ g : Aˣ, (e g : A) = f g)
    (hfu : ∀ x, IsUnit (f x) → IsUnit x) {h : Aˣ} (hdet : |LinearMap.det f| = modulus ℝ h)
    (he : ∀ g, modulus ℝ (e g) = modulus ℝ h * modulus ℝ g) : (haar μ).map e = haar μ := by
  have hv : MeasurableEmbedding (Units.val : Aˣ → A) :=
    (Units.isOpenEmbedding_val (R := A)).measurableEmbedding
  have hd : LinearMap.det f ≠ 0 := fun h₀ => (modulus_pos (R := ℝ) h).ne' (by rw [← hdet, h₀, abs_zero])
  have hm : Measurable fun g : Aˣ => ENNReal.ofReal (modulus ℝ g)⁻¹ :=
    (continuous_modulus.measurable.inv).ennreal_ofReal
  have h₁ : (μ.comap Units.val).map e = ENNReal.ofReal (modulus ℝ h)⁻¹ • μ.comap Units.val := by
    refine Measure.ext fun s hs => ?_
    rw [e.map_apply, hv.comap_apply, Measure.smul_apply, hv.comap_apply, smul_eq_mul, ← hdet, ← abs_inv,
      ← addHaar_preimage_linearMap μ hd]
    refine congrArg μ (Set.ext fun x => ⟨?_, ?_⟩)
    · rintro ⟨g, hg, rfl⟩
      exact ⟨e g, hg, hf g⟩
    · rintro ⟨g, hg, hx⟩
      obtain ⟨k, rfl⟩ := hfu x (hx ▸ g.isUnit)
      refine ⟨k, ?_, rfl⟩
      have h₂ : e k = g := Units.ext ((hf k).trans hx.symm)
      rw [Set.mem_preimage, h₂]
      exact hg
  refine Measure.ext fun s hs => ?_
  rw [e.map_apply, haar, withDensity_apply _ (e.measurable hs), withDensity_apply _ hs]
  have h₃ (g : Aˣ) : ENNReal.ofReal (modulus ℝ g)⁻¹ =
      ENNReal.ofReal (modulus ℝ h) * ENNReal.ofReal (modulus ℝ (e g))⁻¹ := by
    rw [← ENNReal.ofReal_mul (modulus_pos (R := ℝ) h).le, he, mul_inv, mul_inv_cancel_left₀ (modulus_pos (R := ℝ) h).ne']
  have h₄ : Measurable fun g : Aˣ => ENNReal.ofReal (modulus ℝ (e g))⁻¹ := hm.comp e.measurable
  rw [lintegral_congr h₃, lintegral_const_mul _ h₄, ← setLIntegral_map hs hm e.measurable, h₁,
    Measure.restrict_smul, lintegral_smul_measure, smul_eq_mul, ← mul_assoc,
    ← ENNReal.ofReal_mul (modulus_pos (R := ℝ) h).le, mul_inv_cancel₀ (modulus_pos (R := ℝ) h).ne', ENNReal.ofReal_one,
    one_mul]

end MathlibExt.HaarUnits
