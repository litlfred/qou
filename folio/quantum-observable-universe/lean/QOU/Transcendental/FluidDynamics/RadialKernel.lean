/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.FluidDynamics.DeTurckGluckHelicityBound
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-!
# The Biot–Savart kernels of `S³` and `H³` along a geodesic

For the kernel `φ` of either geometry, `|φ'|` is decreasing in the distance, and the integral of
`|φ'|` against the area `4π sin² r` or `4π sinh² r` of geodesic spheres is `N(R)`.

Archimedean step: T3 `hasDerivAt_normBound`
-/

namespace QOU.FluidDynamics.DeTurckGluck

open MeasureTheory Real Set

/-- The distances that occur below the diameter: `(0, π)` on `S³`, `(0, ∞)` on `H³`. -/
def distances : Geometry → Set ℝ
  | .sphere => Ioo 0 π
  | .hyperbolic => Ioi 0

/-- `φ'(α)` in closed form. -/
noncomputable def kernelDeriv : Geometry → ℝ → ℝ
  | .sphere, α => (4 * π ^ 2)⁻¹ * ((sin α + (π - α) * cos α) / sin α ^ 2)
  | .hyperbolic, α => (4 * π)⁻¹ * (cosh α / sinh α ^ 2)

/-- The area of a geodesic sphere of radius `r`. -/
noncomputable def sphereArea : Geometry → ℝ → ℝ
  | .sphere, r => 4 * π * sin r ^ 2
  | .hyperbolic, r => 4 * π * sinh r ^ 2

theorem hasDerivAt_kernel (g : Geometry) {α : ℝ} (hα : α ∈ distances g) :
    HasDerivAt (kernel g) (kernelDeriv g α) α := by
  cases g with
  | sphere =>
    have hs : sin α ≠ 0 := (sin_pos_of_mem_Ioo hα).ne'
    have h := ((((hasDerivAt_id α).const_sub π).const_mul (-(1 / (4 * π ^ 2)))).div
      (hasDerivAt_sin α) hs)
    refine h.congr_deriv ?_
    simp only [kernelDeriv, id]
    field_simp
    ring
  | hyperbolic =>
    have hs : sinh α ≠ 0 := (sinh_pos_iff.mpr hα).ne'
    have h := (hasDerivAt_const α (-(1 / (4 * π)))).div (hasDerivAt_sinh α) hs
    refine h.congr_deriv ?_
    simp only [kernelDeriv]
    field_simp
    ring

/-- `sin α + (π - α) cos α ≥ 0` on `(0, π)`. -/
theorem sphere_numerator_nonneg {α : ℝ} (h : α ∈ Ioo 0 π) : 0 ≤ sin α + (π - α) * cos α := by
  have hb : 0 < π - α := sub_pos.mpr h.2
  have hs : 0 < sin α := sin_pos_of_mem_Ioo h
  rcases le_or_gt 0 (cos α) with hc | hc
  · positivity
  · have hlt : π / 2 < α := by
      by_contra hle
      exact absurd (cos_nonneg_of_mem_Icc ⟨by linarith [pi_pos, h.1], not_lt.mp hle⟩)
        (not_le.mpr hc)
    have ht := le_tan hb.le (by linarith)
    rw [tan_eq_sin_div_cos, sin_pi_sub, cos_pi_sub, le_div_iff₀ (by linarith)] at ht
    linarith

theorem kernelDeriv_nonneg (g : Geometry) {α : ℝ} (hα : α ∈ distances g) :
    0 ≤ kernelDeriv g α := by
  cases g with
  | sphere =>
    exact mul_nonneg (by positivity) (div_nonneg (sphere_numerator_nonneg hα) (sq_nonneg _))
  | hyperbolic => exact mul_nonneg (by positivity) (div_nonneg (cosh_pos α).le (sq_nonneg _))

/-- `φ'` is decreasing in the distance. -/
theorem kernelDeriv_antitoneOn (g : Geometry) : AntitoneOn (kernelDeriv g) (distances g) := by
  cases g with
  | sphere =>
    have hd : ∀ α ∈ Ioo 0 π, HasDerivAt (kernelDeriv .sphere)
        ((4 * π ^ 2)⁻¹ * (-((π - α) * (1 + cos α ^ 2) + 2 * sin α * cos α) / sin α ^ 3)) α := by
      intro α hα
      have hs : sin α ≠ 0 := (sin_pos_of_mem_Ioo hα).ne'
      have h := (((hasDerivAt_sin α).add (((hasDerivAt_id α).const_sub π).mul
        (hasDerivAt_cos α))).div ((hasDerivAt_sin α).pow 2) (pow_ne_zero 2 hs)).const_mul
          (4 * π ^ 2)⁻¹
      refine h.congr_deriv ?_
      simp only [id, Pi.add_apply, Pi.mul_apply, Pi.pow_apply, Nat.cast_ofNat]
      congr 1
      have hc : cos α ^ 2 = 1 - sin α ^ 2 := by linarith [sin_sq_add_cos_sq α]
      field_simp
      ring_nf
      simp only [hc]
      ring
    refine antitoneOn_of_deriv_nonpos (convex_Ioo 0 π)
      (fun α hα => (hd α hα).continuousAt.continuousWithinAt) ?_ ?_
    · change DifferentiableOn ℝ _ (interior (Ioo 0 π))
      rw [interior_Ioo]
      exact fun α hα => (hd α hα).differentiableAt.differentiableWithinAt
    · change ∀ α ∈ interior (Ioo 0 π), _
      rw [interior_Ioo]
      intro α hα
      rw [(hd α hα).deriv]
      have hs : 0 < sin α := sin_pos_of_mem_Ioo hα
      have hb : 0 < π - α := sub_pos.mpr hα.2
      have hsb : sin α ≤ π - α := by rw [← sin_pi_sub]; exact sin_le hb.le
      refine mul_nonpos_of_nonneg_of_nonpos (by positivity) (div_nonpos_of_nonpos_of_nonneg ?_
        (by positivity))
      have h1 : 0 ≤ (π - α - sin α) * (1 + cos α ^ 2) :=
        mul_nonneg (by linarith) (by positivity)
      nlinarith [mul_nonneg hs.le (sq_nonneg (1 + cos α))]
  | hyperbolic =>
    intro a ha b hb hab
    have hsa : 0 < sinh a := sinh_pos_iff.mpr ha
    have hsb : 0 < sinh b := sinh_pos_iff.mpr hb
    have hs : sinh a ≤ sinh b := sinh_le_sinh.mpr hab
    have hc : cosh a ≤ cosh b := cosh_le_cosh.mpr (by
      rwa [abs_of_pos ha, abs_of_pos hb])
    have ha2 := cosh_sq a
    have hb2 := cosh_sq b
    have hca := one_le_cosh a
    simp only [kernelDeriv]
    refine mul_le_mul_of_nonneg_left ?_ (by positivity)
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    have e1 : sinh a ^ 2 = cosh a ^ 2 - 1 := by linarith
    have e2 : sinh b ^ 2 = cosh b ^ 2 - 1 := by linarith
    rw [e1, e2]
    nlinarith [mul_nonneg (sub_nonneg.mpr hc) (by positivity : 0 ≤ cosh a * cosh b + 1)]

/-- At the diameter of `S³` the kernel, with the value `0/0 = 0`, is not continuous, so `deriv`
is `0` there. -/
theorem deriv_kernel_sphere_pi : deriv (kernel .sphere) π = 0 := by
  refine deriv_zero_of_not_differentiableAt fun hd => ?_
  have h0 : kernel .sphere π = 0 := by simp [kernel]
  have hc := hd.continuousAt
  have hpos : 0 < 1 / (4 * π ^ 2) := by positivity
  have h1 : ∀ᶠ α in nhds π, -(1 / (4 * π ^ 2)) < kernel .sphere α :=
    hc.eventually (lt_mem_nhds (by rw [h0]; linarith))
  have h2 : ∀ᶠ α in nhdsWithin π (Iio π), α ∈ Ioo 0 π :=
    Ioo_mem_nhdsLT pi_pos
  obtain ⟨α, hα, hm⟩ := ((h1.filter_mono nhdsWithin_le_nhds).and h2).exists
  have hs : 0 < sin α := sin_pos_of_mem_Ioo hm
  have hsb : sin α ≤ π - α := by rw [← sin_pi_sub]; exact sin_le (sub_pos.mpr hm.2).le
  simp only [kernel] at hα
  rw [lt_div_iff₀ hs] at hα
  nlinarith

theorem sphereArea_nonneg (g : Geometry) (r : ℝ) : 0 ≤ sphereArea g r := by
  cases g <;> simp only [sphereArea] <;> positivity

theorem hasDerivAt_ballVolume (g : Geometry) (r : ℝ) :
    HasDerivAt (ballVolume g) (sphereArea g r) r := by
  cases g with
  | sphere =>
    have h := ((hasDerivAt_id r).sub ((hasDerivAt_sin r).mul (hasDerivAt_cos r))).const_mul (2 * π)
    refine h.congr_deriv ?_
    simp only [sphereArea]
    linear_combination -(2 * π) * (sin_sq_add_cos_sq r)
  | hyperbolic =>
    have h := (((hasDerivAt_sinh r).mul (hasDerivAt_cosh r)).sub (hasDerivAt_id r)).const_mul
      (2 * π)
    refine h.congr_deriv ?_
    simp only [sphereArea]
    linear_combination (2 * π) * (cosh_sq r)

theorem ballVolume_zero (g : Geometry) : ballVolume g 0 = 0 := by
  cases g <;> simp [ballVolume]

/-- `N' = φ' · area`. -/
theorem hasDerivAt_normBound (g : Geometry) {r : ℝ} (hr : r ∈ distances g) :
    HasDerivAt (normBound g) (kernelDeriv g r * sphereArea g r) r := by
  cases g with
  | sphere =>
    have hs : sin r ≠ 0 := (sin_pos_of_mem_Ioo hr).ne'
    have h := ((((hasDerivAt_cos r).const_sub 1).const_mul 2).add
      (((hasDerivAt_id r).const_sub π).mul (hasDerivAt_sin r))).const_mul (1 / π)
    refine h.congr_deriv ?_
    simp only [kernelDeriv, sphereArea, id]
    field_simp
    ring
  | hyperbolic =>
    have hs : sinh r ≠ 0 := (sinh_pos_iff.mpr hr).ne'
    refine (hasDerivAt_sinh r).congr_deriv ?_
    simp only [kernelDeriv, sphereArea]
    field_simp

theorem continuous_normBound (g : Geometry) : Continuous (normBound g) := by
  cases g with
  | sphere =>
    change Continuous fun R => (1 / π) * (2 * (1 - cos R) + (π - R) * sin R)
    fun_prop
  | hyperbolic => exact continuous_sinh

theorem normBound_zero (g : Geometry) : normBound g 0 = 0 := by
  cases g <;> simp [normBound]

end QOU.FluidDynamics.DeTurckGluck
