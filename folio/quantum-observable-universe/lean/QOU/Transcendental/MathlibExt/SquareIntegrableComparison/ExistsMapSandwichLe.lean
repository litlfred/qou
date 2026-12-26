import QOU.Transcendental.MathlibExt.SquareIntegrableComparison.ExistsIsCompactMeasureEqOne

/-!
# Closed square-integrable forms are cohomologous to invariant forms, step 2 of 3: `exists_map_sandwich_le`

The overview is in `QOU.Transcendental.MathlibExt.SquareIntegrableComparison`.

Archimedean step: T3 `SquareIntegrableForms.exists_map_sandwich_le`
-/

namespace MathlibExt.SquareIntegrableForms

open Set MeasureTheory Filter SmoothForms HermitianSquares
open scoped Topology ContDiff ENNReal NNReal

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]
  [StarRing A] [StarModule ℝ A] [ContinuousStar A] [MeasurableSpace A] [BorelSpace A]
  {Γ : Type} [Group Γ]

/-- Straight simplices with vertices in the orbits of a compact subset of the cone. -/
noncomputable def averagedCones (f : Γ →* Aˣ) (hA : Convex ℝ (cone A : Set (Herm A)))
    {m : Measure (Herm A)} {K : Set (Herm A)} (hK : IsCompact K) (hKU : K ⊆ cone A)
    (hm : m.real K = 1) : AveragedCones ((action A).comap f) m where
  convex := hA
  L γ := sandwich (f γ : A) (star (f γ : A))
  act_eq _ := rfl
  K := K
  isCompact := hK
  measure_eq_one := hm
  v γ := sandwich (f γ : A) (star (f γ : A))
  mapsTo γ _ hx := (action A).mapsTo (f γ) (hKU hx)
  v_mul g γ p := by
    rw [map_mul, Units.val_mul, sandwich_mul]

omit [CompleteSpace A] in
/-- The images of a Haar measure under the action are multiples of it. -/
theorem exists_map_sandwich_le {m : Measure (Herm A)} [m.IsAddHaarMeasure] (g : Aˣ) :
    ∃ c : ℝ≥0, m.map (sandwich (g : A) (star (g : A)) : Herm A →L[ℝ] Herm A) ≤ c • m := by
  have h₀ : (sandwich (↑g⁻¹ : A) (star (↑g⁻¹ : A)) : Herm A →ₗ[ℝ] Herm A) ∘ₗ
      (sandwich (g : A) (star (g : A)) : Herm A →ₗ[ℝ] Herm A) = LinearMap.id :=
    LinearMap.ext (sandwich_inv_sandwich g)
  have h₁ : LinearMap.det (sandwich (g : A) (star (g : A)) : Herm A →ₗ[ℝ] Herm A) ≠ 0 := by
    intro h
    have h₂ := congrArg LinearMap.det h₀
    rw [LinearMap.det_comp, h, mul_zero, LinearMap.det_id] at h₂
    exact zero_ne_one h₂
  exact ⟨Real.toNNReal |(LinearMap.det (sandwich (g : A) (star (g : A)) : Herm A →ₗ[ℝ] Herm A))⁻¹|,
    (Measure.map_linearMap_addHaar_eq_smul_addHaar m h₁).le⟩

end MathlibExt.SquareIntegrableForms
