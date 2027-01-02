import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.MeasureTheory.Measure.Lebesgue.VolumeOfBalls
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# The integral of a radial function in the coordinates `xᵢ / x₀`

In the coordinates `y = (x₁, x₂, x₃) / x₀` of the rotation group, `x₀² = 1 / (1 + |y|²)`, and the volume form is `x₀⁴ dy₁ dy₂ dy₃`.

Archimedean step: T3 integral_radial
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Filter Topology Set

/-- The value of `|x₀|` at the point with the coordinates `y`. -/
noncomputable def height (y : Fin 3 → ℝ) : ℝ := (√(1 + (y 0 ^ 2 + y 1 ^ 2 + y 2 ^ 2)))⁻¹

/-- **The integral of a radial function.** -/
theorem integral_radial {Q Φ : ℝ → ℝ} {t₁ : ℝ} (h0 : 0 < t₁) (hQ : Continuous Q) (hQ0 : ∀ t, |t| ≤ t₁ → Q t = 0) (hΦ : Continuous Φ)
    (hΦ0 : ∀ t, |t| ≤ t₁ → Φ t = 0) (hd : ∀ t, |t| < 1 → HasDerivAt Φ (-(√(1 - t ^ 2) * Q t)) t) :
    ∫ y : Fin 3 → ℝ, Q (height y) * height y ^ 4 = -(4 * Real.pi * Φ 1) := by
  let τ : ℝ → ℝ := fun r => (√(1 + r ^ 2))⁻¹
  have hs : ∀ r : ℝ, 0 < 1 + r ^ 2 := fun r => by positivity
  have hτ0 : ∀ r, 0 < τ r := fun r => inv_pos.2 (Real.sqrt_pos.2 (hs r))
  have hτ2 : ∀ r, τ r ^ 2 * (1 + r ^ 2) = 1 := fun r => by
    simp only [τ, inv_pow, Real.sq_sqrt (hs r).le]; exact inv_mul_cancel₀ (hs r).ne'
  have hτc : Continuous τ := ((continuous_const.add (continuous_id.pow 2)).sqrt).inv₀ fun r => (Real.sqrt_pos.2 (hs r)).ne'
  have hτd : ∀ r, HasDerivAt τ (-(r * τ r ^ 3)) r := fun r => by
    have e1 : HasDerivAt (fun s : ℝ => 1 + s ^ 2) (2 * r) r := by simpa using ((hasDerivAt_id r).pow 2).const_add 1
    refine ((e1.sqrt (hs r).ne').inv (Real.sqrt_pos.2 (hs r)).ne').congr_deriv ?_
    have h4 := Real.sqrt_pos.2 (hs r)
    simp only [τ]
    field_simp
  have hτ1 : ∀ r, 0 < r → τ r < 1 := fun r hr => by
    have h1 := hτ2 r
    have h2 := hτ0 r
    by_contra hc
    nlinarith [mul_pos hr hr, mul_pos (mul_pos h2 h2) (mul_pos hr hr)]
  have hw : ∀ r, 0 < r → √(1 - τ r ^ 2) = r * τ r := fun r hr => by
    rw [Real.sqrt_eq_iff_mul_self_eq_of_pos (mul_pos hr (hτ0 r))]
    linear_combination hτ2 r
  -- `Q` vanishes far away
  have hfar : ∀ r, t₁⁻¹ ≤ r → |τ r| ≤ t₁ := fun r hr => by
    have h1 : 0 < r := (inv_pos.2 h0).trans_le hr
    rw [abs_of_pos (hτ0 r)]
    refine (inv_anti₀ h1 (Real.le_sqrt_of_sq_le (by linarith))).trans ?_
    exact (inv_le_comm₀ h0 h1).1 hr
  have hcont : Continuous fun r => r ^ 2 * (Q (τ r) * τ r ^ 4) := (continuous_id.pow 2).mul ((hQ.comp hτc).mul (hτc.pow 4))
  have hint : IntegrableOn (fun r => r ^ 2 * (Q (τ r) * τ r ^ 4)) (Ioi 0) := by
    have h1 : IntegrableOn (fun r => r ^ 2 * (Q (τ r) * τ r ^ 4)) (Icc 0 t₁⁻¹) := hcont.continuousOn.integrableOn_Icc
    refine h1.of_forall_sdiff_eq_zero measurableSet_Ioi fun r hr => ?_
    have h2 : t₁⁻¹ ≤ r := by
      by_contra hc
      exact hr.2 ⟨(show (0 : ℝ) < r from hr.1).le, (not_le.1 hc).le⟩
    rw [hQ0 _ (hfar r h2), zero_mul, mul_zero]
  have hrad : ∫ r in Ioi (0 : ℝ), r ^ 2 * (Q (τ r) * τ r ^ 4) = 0 - Φ (τ 0) := by
    refine integral_Ioi_of_hasDerivAt_of_tendsto (f := fun r => Φ (τ r)) (hΦ.comp hτc).continuousWithinAt (fun r hr => ?_) hint ?_
    · have hr : 0 < r := hr
      have h1 := (hd (τ r) (by rw [abs_of_pos (hτ0 r)]; exact hτ1 r hr)).comp r (hτd r)
      refine h1.congr_deriv ?_
      rw [hw r hr]; ring
    · refine tendsto_const_nhds.congr' ?_
      filter_upwards [eventually_ge_atTop t₁⁻¹] with r hr using (hΦ0 _ (hfar r hr)).symm
  have hτ00 : τ 0 = 1 := by simp [τ]
  have e1 : ∫ y : Fin 3 → ℝ, Q (height y) * height y ^ 4 = ∫ x : EuclideanSpace ℝ (Fin 3), Q (τ ‖x‖) * τ ‖x‖ ^ 4 := by
    rw [← (EuclideanSpace.volume_preserving_symm_measurableEquiv_toLp (Fin 3)).integral_comp' (g := fun y => Q (height y) * height y ^ 4)]
    refine integral_congr_ae (Eventually.of_forall fun x => ?_)
    have h1 : height ((MeasurableEquiv.toLp 2 (Fin 3 → ℝ)).symm x) = τ ‖x‖ := by
      simp only [height, τ, EuclideanSpace.norm_sq_eq, Fin.sum_univ_three, Real.norm_eq_abs, sq_abs]
      rfl
    simp only [h1]
  have hball : volume.real (Metric.ball (0 : EuclideanSpace ℝ (Fin 3)) 1) = Real.pi * 4 / 3 := by
    rw [Measure.real, EuclideanSpace.volume_ball_fin_three]
    simp
    positivity
  rw [e1, integral_fun_norm_addHaar volume (fun r => Q (τ r) * τ r ^ 4), hball, finrank_euclideanSpace, Fintype.card_fin]
  simp only [smul_eq_mul, nsmul_eq_mul, Nat.add_one_sub_one, Nat.cast_ofNat]
  rw [hrad, hτ00]; ring

end QOU.HyperbolicVolume.Neumann
