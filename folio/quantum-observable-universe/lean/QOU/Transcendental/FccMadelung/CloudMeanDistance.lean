import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.Analysis.InnerProductSpace.PiL2

/-!
# Mean distance to a centred isotropic cloud

For a probability measure `μ` on the ball of radius `2`, centred with second moment `m·I`, and
`‖a‖ ≥ 4`: `∫ ‖a + x‖ dμ = ‖a‖ + m/‖a‖ + O(‖a‖⁻²)`, with constant `130`. Pointwise,
`‖a + x‖ = ‖a‖·w` with `w² = 1 + u`, and `w − 1 − u/2 + u²/8 = (w − 1)³(w + 3)/8` exactly, so the
second-order Taylor polynomial is off by at most `125/‖a‖²`; it integrates to `‖a‖ + m/‖a‖` up to
`5/‖a‖²` because the dipole term vanishes and `∫⟪a, x⟫² = m‖a‖²`, `∫‖x‖² = 3m`.

Archimedean step: T3 cloud_mean_distance
-/

open MeasureTheory Real

namespace QOU.FccMadelung

local notation "E3" => EuclideanSpace ℝ (Fin 3)

local notation "⟪" x ", " y "⟫" => @inner ℝ E3 _ x y

set_option maxHeartbeats 16000000 in
/-- **Mean distance to a centred isotropic cloud.** For a probability measure `μ` on the ball of
radius `2`, centred with second moment `m·I`, and `‖a‖ ≥ 4`: `∫‖a + x‖ dμ = ‖a‖ + m/‖a‖` up to
`130/‖a‖²`. -/
theorem cloud_mean_distance (μ : Measure E3) [IsProbabilityMeasure μ]
    (hsupp : ∀ᵐ x ∂μ, ‖x‖ ≤ 2) (m : ℝ)
    (h1 : ∀ v : E3, ∫ x, ⟪v, x⟫ ∂μ = 0) (h2 : ∀ v : E3, ∫ x, ⟪v, x⟫ ^ 2 ∂μ = m * ‖v‖ ^ 2)
    (h3 : ∫ x, ‖x‖ ^ 2 ∂μ = 3 * m) (a : E3) (ha : 4 ≤ ‖a‖) :
    |∫ x, ‖a + x‖ ∂μ - ‖a‖ - m / ‖a‖| ≤ 130 / ‖a‖ ^ 2 := by
  have hint : ∀ f : E3 → ℝ, Continuous f → Integrable f μ := by
    intro f hf
    obtain ⟨C, hC⟩ := (isCompact_closedBall (0 : E3) 2).exists_bound_of_continuousOn hf.continuousOn
    refine Integrable.of_bound hf.aestronglyMeasurable C ?_
    filter_upwards [hsupp] with x hx
    exact hC x (by simpa using hx)
  have hbound : ∀ f : E3 → ℝ, Continuous f → ∀ C : ℝ, (∀ x : E3, ‖x‖ ≤ 2 → |f x| ≤ C) →
      |∫ x, f x ∂μ| ≤ C := by
    intro f hf C hC
    have := norm_integral_le_of_norm_le_const (μ := μ) (C := C) (f := f) (by
      filter_upwards [hsupp] with x hx
      rw [Real.norm_eq_abs]; exact hC x hx)
    simpa [Real.norm_eq_abs] using this
  set r := ‖a‖ with hr
  have hr0 : 0 < r := by linarith
  -- the Taylor polynomial
  set T : E3 → ℝ := fun x => r + 1 / r * ⟪a, x⟫ + 1 / (2 * r) * ‖x‖ ^ 2 -
    1 / (8 * r ^ 3) * (4 * ⟪a, x⟫ ^ 2 + 4 * (⟪a, x⟫ * ‖x‖ ^ 2) + ‖x‖ ^ 4) with hT
  -- pointwise remainder
  have hpt : ∀ x : E3, ‖x‖ ≤ 2 → |‖a + x‖ - T x| ≤ 125 / r ^ 2 := by
    intro x hx
    have hx0 := norm_nonneg x
    have hax : |⟪a, x⟫| ≤ r * 2 := (abs_real_inner_le_norm a x).trans
      (mul_le_mul_of_nonneg_left hx (norm_nonneg a))
    set u := (2 * ⟪a, x⟫ + ‖x‖ ^ 2) / r ^ 2 with hu
    set w := ‖a + x‖ / r with hw
    have hw0 : 0 ≤ w := by positivity
    have hsq : ‖a + x‖ ^ 2 = r ^ 2 + 2 * ⟪a, x⟫ + ‖x‖ ^ 2 := by
      rw [norm_add_sq_real]
    have hwu : w ^ 2 = 1 + u := by
      rw [hw, hu, div_pow, hsq]; field_simp; ring
    have hu5 : |u| ≤ 5 / r := by
      rw [hu, abs_div, abs_of_pos (pow_pos hr0 2), div_le_div_iff₀ (pow_pos hr0 2) hr0]
      have hx4 : ‖x‖ ^ 2 ≤ 4 := by nlinarith
      have : |2 * ⟪a, x⟫ + ‖x‖ ^ 2| ≤ 4 * r + 4 := by
        have := abs_add_le (2 * ⟪a, x⟫) (‖x‖ ^ 2)
        rw [abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 2), abs_of_nonneg (sq_nonneg ‖x‖)] at this
        linarith
      nlinarith [mul_le_mul_of_nonneg_right this hr0.le]
    have hu54 : |u| ≤ 5 / 4 := hu5.trans (by rw [div_le_div_iff₀ hr0 (by norm_num)]; linarith)
    have hid : w - 1 - u / 2 + u ^ 2 / 8 = (w - 1) ^ 3 * (w + 3) / 8 := by
      rw [show u = w ^ 2 - 1 by linarith]; ring
    have hw1 : |w - 1| ≤ |u| := by
      have : u = (w - 1) * (w + 1) := by rw [show u = w ^ 2 - 1 by linarith]; ring
      rw [this, abs_mul, abs_of_pos (by linarith : (0:ℝ) < w + 1)]
      nlinarith [abs_nonneg (w - 1)]
    have hw3 : |w + 3| ≤ 8 := by
      rw [abs_of_pos (by linarith)]
      have := abs_le.1 (hw1.trans hu54); linarith
    have hTx : T x = r * (1 + u / 2 - u ^ 2 / 8) := by
      rw [hT, hu]; field_simp; ring
    have hax' : ‖a + x‖ = r * w := by rw [hw]; field_simp
    rw [hTx, hax', show r * w - r * (1 + u / 2 - u ^ 2 / 8) = r * (w - 1 - u / 2 + u ^ 2 / 8) by ring,
      hid, abs_mul, abs_of_pos hr0, abs_div, abs_mul, abs_pow, abs_of_pos (by norm_num : (0:ℝ) < 8)]
    have hc : |w - 1| ^ 3 ≤ (5 / r) ^ 3 := pow_le_pow_left₀ (abs_nonneg _) (hw1.trans hu5) 3
    have : |w - 1| ^ 3 * |w + 3| / 8 ≤ (5 / r) ^ 3 := by
      have := mul_le_mul hc hw3 (abs_nonneg _) (by positivity)
      linarith
    calc r * (|w - 1| ^ 3 * |w + 3| / 8) ≤ r * (5 / r) ^ 3 := mul_le_mul_of_nonneg_left this hr0.le
      _ = 125 / r ^ 2 := by field_simp; ring
  -- integral of the Taylor polynomial
  have hJ : |∫ x, ⟪a, x⟫ * ‖x‖ ^ 2 ∂μ| ≤ 8 * r := by
    refine hbound _ (by fun_prop) _ fun x hx => ?_
    have hax : |⟪a, x⟫| ≤ r * 2 := (abs_real_inner_le_norm a x).trans
      (mul_le_mul_of_nonneg_left hx (norm_nonneg a))
    rw [abs_mul, abs_of_nonneg (sq_nonneg ‖x‖)]
    have : ‖x‖ ^ 2 ≤ 4 := by nlinarith [norm_nonneg x]
    nlinarith [abs_nonneg ⟪a, x⟫, sq_nonneg ‖x‖]
  have hK : |∫ x, ‖x‖ ^ 4 ∂μ| ≤ 16 := by
    refine hbound _ (by fun_prop) _ fun x hx => ?_
    rw [abs_of_nonneg (by positivity)]
    have : ‖x‖ ^ 2 ≤ 4 := by nlinarith [norm_nonneg x]
    nlinarith [norm_nonneg x]
  have hTint : ∫ x, T x ∂μ = r + 1 / (2 * r) * (3 * m) -
      1 / (8 * r ^ 3) * (4 * (m * r ^ 2) + 4 * ∫ x, ⟪a, x⟫ * ‖x‖ ^ 2 ∂μ + ∫ x, ‖x‖ ^ 4 ∂μ) := by
    rw [hT]
    rw [integral_sub (hint _ (by fun_prop)) (hint _ (by fun_prop)),
      integral_add (hint _ (by fun_prop)) (hint _ (by fun_prop)),
      integral_add (hint _ (by fun_prop)) (hint _ (by fun_prop)),
      integral_const, integral_const_mul, integral_const_mul, integral_const_mul,
      integral_add (hint _ (by fun_prop)) (hint _ (by fun_prop)),
      integral_add (hint _ (by fun_prop)) (hint _ (by fun_prop)),
      integral_const_mul, integral_const_mul, h1, h2, h3]
    simp [hr]
  have hdiff : |∫ x, ‖a + x‖ ∂μ - ∫ x, T x ∂μ| ≤ 125 / r ^ 2 := by
    rw [← integral_sub (hint _ (by fun_prop)) (hint _ (by fun_prop))]
    exact hbound _ (by fun_prop) _ hpt
  rw [hTint] at hdiff
  have hr2 : 0 < r ^ 2 := by positivity
  have hr3 : 0 < r ^ 3 := by positivity
  have hmain : ∫ x, ‖a + x‖ ∂μ - r - m / r = (∫ x, ‖a + x‖ ∂μ - (r + 1 / (2 * r) * (3 * m) -
      1 / (8 * r ^ 3) * (4 * (m * r ^ 2) + 4 * ∫ x, ⟪a, x⟫ * ‖x‖ ^ 2 ∂μ + ∫ x, ‖x‖ ^ 4 ∂μ))) -
      (4 * ∫ x, ⟪a, x⟫ * ‖x‖ ^ 2 ∂μ + ∫ x, ‖x‖ ^ 4 ∂μ) / (8 * r ^ 3) := by
    field_simp; ring
  rw [hmain]
  have hrest : |(4 * ∫ x, ⟪a, x⟫ * ‖x‖ ^ 2 ∂μ + ∫ x, ‖x‖ ^ 4 ∂μ) / (8 * r ^ 3)| ≤ 5 / r ^ 2 := by
    rw [abs_div, abs_of_pos (mul_pos (by norm_num : (0:ℝ) < 8) hr3),
      div_le_div_iff₀ (mul_pos (by norm_num : (0:ℝ) < 8) hr3) hr2]
    have := abs_add_le (4 * ∫ x, ⟪a, x⟫ * ‖x‖ ^ 2 ∂μ) (∫ x, ‖x‖ ^ 4 ∂μ)
    rw [abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 4)] at this
    have h8 : (4 * (8 * r) + 16) * r ^ 2 ≤ 5 * (8 * r ^ 3) := by nlinarith
    calc |4 * ∫ x, ⟪a, x⟫ * ‖x‖ ^ 2 ∂μ + ∫ x, ‖x‖ ^ 4 ∂μ| * r ^ 2 ≤ (4 * (8 * r) + 16) * r ^ 2 := by
          apply mul_le_mul_of_nonneg_right _ hr2.le; linarith
      _ ≤ 5 * (8 * r ^ 3) := h8
  calc _ ≤ _ := abs_sub _ _
    _ ≤ 125 / r ^ 2 + 5 / r ^ 2 := add_le_add hdiff hrest
    _ = 130 / r ^ 2 := by ring

end QOU.FccMadelung
