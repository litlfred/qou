import QOU.Transcendental.MathlibExt.SquareIntegrableGrowth.ExistsNormFderivTranslateLe

/-!
# Forms of controlled growth on the cone are square-integrable, step 4 of 7: `exists_norm_translate_le`

The overview is in `QOU.Transcendental.MathlibExt.SquareIntegrableGrowth`.

Archimedean step: T3 `SquareIntegrableForms.exists_norm_translate_le`
-/

namespace MathlibExt.SquareIntegrableForms

open Set MeasureTheory Filter SmoothForms HermitianSquares InvariantDerivative
  SmoothVectors ManifoldForms
open scoped Topology ContDiff ENNReal NNReal

section Bounds

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [StarRing A]
  [StarModule ℝ A] [ContinuousStar A] {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {n : ℕ}

/-- The components of a form of growth `e`, and their derivatives. -/
theorem exists_norm_translate_le {S : Set Aˣ} {H : S → ℝ} (hH : ∀ g, 1 ≤ H g) {e : ℕ}
    {η : smoothForms E (cone A) n}
    (h : Growth (fun g : S => (sandwich ((g : Aˣ) : A) (star ((g : Aˣ) : A)) : Herm A →L[ℝ] Herm A))
      (fun g => (action A).mapsTo g) 1 H e η) (v : Fin n → Herm A) (x : A) :
    ∃ C, 0 ≤ C ∧ ∀ g : S, ‖translate η.1 v (g : Aˣ)‖ ≤ C * H g ^ (e + 1) ∧
      ‖fderiv ℝ (translate η.1 v) (g : Aˣ) ((g : Aˣ) * x)‖ ≤ C * H g ^ (e + 1) := by
  obtain ⟨C₀, hC₀, h₀⟩ := h 0
  obtain ⟨C₁, hC₁, h₁⟩ := h 1
  obtain ⟨C, hC, hx⟩ := exists_norm_fderiv_translate_le (E := E) v x
  have hp : 0 ≤ ∏ i, ‖v i‖ := Finset.prod_nonneg fun _ _ => norm_nonneg _
  have h₀' (g : S) : ‖(pullUnit (g : Aˣ) η).1 1‖ ≤ C₀ * H g ^ (e + 1) := by
    refine (norm_iteratedFDeriv_zero (𝕜 := ℝ) (f := (pullUnit (g : Aˣ) η).1)).symm.trans_le
      ((h₀ g).trans ?_)
    exact mul_le_mul_of_nonneg_left (pow_le_pow_right₀ (hH g) (by omega)) hC₀
  have h₁' (g : S) : ‖fderiv ℝ (pullUnit (g : Aˣ) η).1 1‖ ≤ C₁ * H g ^ (e + 1) := by
    refine Eq.trans_le ?_ (h₁ g)
    rw [← norm_iteratedFDeriv_zero (𝕜 := ℝ) (f := fderiv ℝ (pullUnit (g : Aˣ) η).1),
      norm_iteratedFDeriv_fderiv]
  refine ⟨C₀ * ∏ i, ‖v i‖ + C * (C₀ + C₁), by positivity, fun g => ⟨?_, ?_⟩⟩
  · have hHg : 0 ≤ H g ^ (e + 1) := pow_nonneg (zero_le_one.trans (hH g)) _
    have h₂ := translate_pullUnit η v g 1
    rw [Units.val_one, mul_one] at h₂
    rw [← h₂]
    have h₃ : translate (pullUnit (g : Aˣ) η).1 v 1 = (pullUnit (g : Aˣ) η).1 1 v := by
      simp only [translate, star_one]
      have h₄ (y : Herm A) : sandwich (1 : A) 1 y = y := by
        have h := congrArg (fun L : Herm A →L[ℝ] Herm A => L y) (sandwich_one_eq (A := A))
        simpa only [star_one] using h.trans (ContinuousLinearMap.one_apply y)
      simp only [h₄]
    rw [h₃]
    refine (ContinuousAlternatingMap.le_opNorm _ _).trans
      ((mul_le_mul_of_nonneg_right (h₀' g) hp).trans ?_)
    nlinarith [mul_nonneg (mul_nonneg hC (add_nonneg hC₀ hC₁)) hHg]
  · have hHg : 0 ≤ H g ^ (e + 1) := pow_nonneg (zero_le_one.trans (hH g)) _
    rw [fderiv_translate_pullUnit]
    refine (hx _).trans ((mul_le_mul_of_nonneg_left (add_le_add (h₀' g) (h₁' g)) hC).trans ?_)
    nlinarith [mul_nonneg (mul_nonneg hC₀ hp) hHg]

end Bounds

end MathlibExt.SquareIntegrableForms
