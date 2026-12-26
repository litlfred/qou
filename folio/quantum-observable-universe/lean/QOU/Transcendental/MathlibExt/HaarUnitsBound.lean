import QOU.Transcendental.MathlibExt.HaarUnits

/-!
# A bound for integrals over the units by integrals over the algebra

Let `S` be a measurable set of units on which the determinant of left multiplication is at most `b`.
If a function on `S` is at most `Ψ (g⁻¹)`, then its integral over `S` for the Haar measure is at
most `b` times the integral of `Ψ` over the algebra for the additive Haar measure.

* `HaarUnits.setLIntegral_le`: the bound.

Archimedean step: T1 `HaarUnits.setLIntegral_le`
-/

namespace MathlibExt.HaarUnits

open Set MeasureTheory Measure UnitModulus
open scoped ENNReal

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A] [MeasurableSpace A] [BorelSpace A]
  [FiniteDimensional ℝ A] [CompleteSpace A] {μ : Measure A} [μ.IsAddHaarMeasure]

/-- **The bound for the integral over a set of units.** -/
theorem setLIntegral_le (hd : ∀ g : Aˣ, |LinearMap.det (LinearMap.mulRight ℝ (g : A))| =
    |LinearMap.det (LinearMap.mulLeft ℝ (g : A))|) {S : Set Aˣ} (hS : MeasurableSet S) {b : ℝ}
    (hb : ∀ g ∈ S, modulus ℝ g ≤ b) {f : Aˣ → ℝ≥0∞} {Ψ : A → ℝ≥0∞}
    (h : ∀ g ∈ S, f g ≤ Ψ (↑g⁻¹ : A)) :
    ∫⁻ g in S, f g ∂(haar μ) ≤ ENNReal.ofReal b * ∫⁻ a, Ψ a ∂μ := by
  have hv : MeasurableEmbedding (Units.val : Aˣ → A) :=
    (Units.isOpenEmbedding_val (R := A)).measurableEmbedding
  have hmod : Measurable fun g : Aˣ => ENNReal.ofReal (modulus ℝ g)⁻¹ :=
    ((continuous_modulus.inv₀ fun g => (modulus_pos (R := ℝ) g).ne').measurable).ennreal_ofReal
  have := haar_inv (μ := μ) hd
  let T : Set Aˣ := {g : Aˣ | (modulus ℝ g)⁻¹ ≤ b}
  have h₁ (g : Aˣ) : S.indicator f g⁻¹ ≤ T.indicator (fun g => Ψ (g : A)) g := by
    by_cases hg : g⁻¹ ∈ S
    swap
    · rw [indicator_of_notMem hg]
      exact zero_le _
    have hg₁ : modulus ℝ g⁻¹ = (modulus ℝ g)⁻¹ := by
      refine eq_inv_of_mul_eq_one_left ?_
      rw [← modulus_mul, inv_mul_cancel, modulus, Units.val_one, LinearMap.mulLeft_one,
        LinearMap.det_id, abs_one]
    have hg₂ : g ∈ T := hg₁.symm.trans_le (hb _ hg)
    rw [indicator_of_mem hg, indicator_of_mem hg₂]
    exact (h _ hg).trans_eq (by rw [inv_inv])
  have h₃ (g : Aˣ) : ENNReal.ofReal (modulus ℝ g)⁻¹ * T.indicator (fun g => Ψ (g : A)) g ≤
      ENNReal.ofReal b * Ψ (g : A) := by
    by_cases hg : g ∈ T
    · rw [indicator_of_mem hg]
      exact mul_le_mul_right' (ENNReal.ofReal_le_ofReal hg) _
    · rw [indicator_of_notMem hg, mul_zero]
      exact zero_le _
  rw [← lintegral_indicator hS, ← lintegral_inv_eq_self]
  refine (lintegral_mono h₁).trans ((lintegral_withDensity_le_lintegral_mul _ hmod _).trans
    ((lintegral_mono h₃).trans ?_))
  rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  refine mul_le_mul_left' ?_ _
  rw [← hv.lintegral_map, hv.map_comap]
  exact setLIntegral_le_lintegral _ _

end MathlibExt.HaarUnits
