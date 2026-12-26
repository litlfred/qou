import QOU.Transcendental.MathlibExt.SquareIntegrableClass.TranslateD

/-!
# The class of a square-integrable form on the cone, and integration by parts, step 5 of 11: `coeFn_sum_smul_toLp`

The overview is in `QOU.Transcendental.MathlibExt.SquareIntegrableClass`.

Archimedean step: T3 `SquareIntegrableForms.coeFn_sum_smul_toLp`
-/

namespace MathlibExt.SquareIntegrableForms

open Set MeasureTheory SmoothForms ManifoldForms HermitianSquares SmoothVectors
    HomogeneousRepresentation
  LieCohomology
open scoped Topology ContDiff ENNReal InnerProductSpace

section Translates

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [StarRing A]
  [StarModule ℝ A] [ContinuousStar A] {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {n : ℕ}

/-- The components at a point, as an alternating map. -/
noncomputable def translateMap (η : smoothForms E (cone A) n) (g : Aˣ) : Herm A [⋀^Fin n]→ₗ[ℝ] E :=
  (η.1 (sandwich (g : A) (star (g : A)) 1)).toAlternatingMap.compLinearMap
    (sandwich (g : A) (star (g : A)) : Herm A →L[ℝ] Herm A).toLinearMap

end Translates

/-- The values of a linear combination of classes of functions. -/
theorem coeFn_sum_smul_toLp {Y ι E : Type*} [MeasurableSpace Y] {ν : MeasureTheory.Measure Y}
    [NormedAddCommGroup E] [NormedSpace ℝ E] {p : ℝ≥0∞} (s : Finset ι) (c : ι → ℤ) (f : ι → Y → E)
    (hf : ∀ i, MemLp (f i) p ν) :
    ⇑(∑ i ∈ s, c i • (hf i).toLp) =ᵐ[ν] fun y => ∑ i ∈ s, c i • f i y := by
  induction s using Finset.cons_induction with
  | empty =>
    simp only [Finset.sum_empty]
    exact Lp.coeFn_zero E p ν
  | cons i s hi ih =>
    simp only [Finset.sum_cons]
    rw [← Int.cast_smul_eq_zsmul ℝ (c i) (hf i).toLp]
    filter_upwards [ih, Lp.coeFn_add ((c i : ℝ) • (hf i).toLp) (∑ i ∈ s, c i • (hf i).toLp),
      Lp.coeFn_smul (c i : ℝ) (hf i).toLp, (hf i).coeFn_toLp] with y h₁ h₂ h₃ h₄
    rw [h₂, Pi.add_apply, h₁, h₃, Pi.smul_apply, h₄, Int.cast_smul_eq_zsmul]

end MathlibExt.SquareIntegrableForms
