import QOU.Transcendental.BraidKnotOctonion.Clausen.Cl2Duplication
import QOU.Transcendental.BraidKnotOctonion.Clausen.Cl2TwoPiSub
import QOU.Transcendental.BraidKnotOctonion.Clausen.ClausenEqSeries
import QOU.Transcendental.BraidKnotOctonion.Clausen.IntervalIntegrableLogTwoSin

set_option autoImplicit false

open Real intervalIntegral MeasureTheory
open scoped Interval

namespace QOU.HyperbolicVolume

open QOU.Knot

/-- `∫_a^b log(2 sin u) du = (Cl(2a) − Cl(2b))/2`, with `Cl = clausen` (the integral form). -/
theorem integral_log_two_sin (a b : ℝ) :
    ∫ u in a..b, Real.log (2 * Real.sin u) = (clausen (2 * a) - clausen (2 * b)) / 2 := by
  have hsub : ∫ u in a..b, Real.log (2 * Real.sin u)
      = (2:ℝ)⁻¹ * ∫ t in (2 * a)..(2 * b), Real.log (2 * Real.sin (t / 2)) := by
    have := intervalIntegral.integral_comp_mul_left
      (fun t => Real.log (2 * Real.sin (t / 2))) (c := 2) (a := a) (b := b) (by norm_num)
    simp only [smul_eq_mul] at this
    rw [← this]
    congr 1; funext u; congr 2; ring_nf
  have hcl : clausen (2 * b) - clausen (2 * a)
      = -∫ t in (2 * a)..(2 * b), Real.log (2 * Real.sin (t / 2)) := by
    unfold clausen
    simp only [intervalIntegral.integral_neg]
    rw [← intervalIntegral.integral_interval_sub_left
      (intervalIntegrable_log_two_sin_half 0 (2 * b))
      (intervalIntegrable_log_two_sin_half 0 (2 * a))]
    ring
  rw [hsub]; linarith

theorem clausen_zero' : clausen 0 = 0 := by simp [clausen]

/-- On `(-θ, θ)`, `1 − cos²θ / cos²φ` factors as `(2 sin(θ+φ))(2 sin(θ−φ)) / (2 sin(φ+π/2))²`. -/
theorem log_one_sub_cos_sq_div {θ φ : ℝ} (hθ : θ < π / 2) (h1 : -θ < φ) (h2 : φ < θ) :
    Real.log (1 - Real.cos θ ^ 2 / Real.cos φ ^ 2)
      = Real.log (2 * Real.sin (θ + φ)) + Real.log (2 * Real.sin (θ - φ))
        - 2 * Real.log (2 * Real.sin (φ + π / 2)) := by
  have hθ0 : 0 < θ := by linarith
  have hpi := Real.pi_pos
  have hs1 : 0 < Real.sin (θ + φ) := Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hs2 : 0 < Real.sin (θ - φ) := Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hc : 0 < Real.cos φ := Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  have hsc : Real.sin (φ + π / 2) = Real.cos φ := Real.sin_add_pi_div_two φ
  rw [hsc]
  have key : 1 - Real.cos θ ^ 2 / Real.cos φ ^ 2
      = (2 * Real.sin (θ + φ)) * (2 * Real.sin (θ - φ)) / (2 * Real.cos φ) ^ 2 := by
    rw [Real.sin_add, Real.sin_sub]
    field_simp
    have := Real.sin_sq_add_cos_sq θ
    have := Real.sin_sq_add_cos_sq φ
    nlinarith [this]
  rw [key, Real.log_div (by positivity) (by positivity), Real.log_mul (by positivity) (by positivity),
    Real.log_pow]
  push_cast; ring

theorem log_one_sub_cos_sq_div_ae {θ : ℝ} (h0 : 0 < θ) (hθ : θ < π / 2) :
    (fun φ => Real.log (1 - Real.cos θ ^ 2 / Real.cos φ ^ 2)) =ᵐ[volume.restrict (Ι (-θ) θ)]
      fun φ => Real.log (2 * Real.sin (θ + φ)) + Real.log (2 * Real.sin (θ - φ))
        - 2 * Real.log (2 * Real.sin (φ + π / 2)) := by
  have hne : ∀ᵐ x ∂(volume : Measure ℝ), x ≠ θ := by
    simp [ae_iff, measure_singleton]
  rw [Filter.EventuallyEq, ae_restrict_iff' measurableSet_uIoc]
  filter_upwards [hne] with x hx hmem
  rw [Set.uIoc_of_le (by linarith)] at hmem
  exact log_one_sub_cos_sq_div hθ hmem.1 (lt_of_le_of_ne hmem.2 hx)

theorem intervalIntegrable_log_sin_pieces (θ : ℝ) :
    IntervalIntegrable (fun φ => Real.log (2 * Real.sin (θ + φ))) volume (-θ) θ ∧
    IntervalIntegrable (fun φ => Real.log (2 * Real.sin (θ - φ))) volume (-θ) θ ∧
    IntervalIntegrable (fun φ => Real.log (2 * Real.sin (φ + π / 2))) volume (-θ) θ := by
  refine ⟨?_, ?_, ?_⟩
  · have h := (intervalIntegrable_log_two_sin 0 (2 * θ)).comp_add_left θ
    rwa [show (0:ℝ) - θ = -θ by ring, show 2 * θ - θ = θ by ring] at h
  · have h := (intervalIntegrable_log_two_sin 0 (2 * θ)).comp_sub_left θ
    rw [show θ - (0:ℝ) = θ by ring, show θ - 2 * θ = -θ by ring] at h
    exact h.symm
  · have h := (intervalIntegrable_log_two_sin (-θ + π / 2) (θ + π / 2)).comp_add_right (π / 2)
    rwa [show -θ + π / 2 - π / 2 = -θ by ring, show θ + π / 2 - π / 2 = θ by ring] at h

theorem intervalIntegrable_log_one_sub_cos_sq_div {θ : ℝ} (h0 : 0 < θ) (hθ : θ < π / 2) :
    IntervalIntegrable (fun φ => Real.log (1 - Real.cos θ ^ 2 / Real.cos φ ^ 2)) volume (-θ) θ := by
  obtain ⟨iA, iB, iC⟩ := intervalIntegrable_log_sin_pieces θ
  exact ((iA.add iB).sub (iC.const_mul 2)).congr_ae (log_one_sub_cos_sq_div_ae h0 hθ).symm

set_option maxHeartbeats 1000000 in
/-- **The angular integral.** For `0 < θ < π/2`,
`∫_{-θ}^{θ} log(1 − cos²θ / cos²φ) dφ = −2 Cl₂(2θ)`. -/
theorem integral_log_one_sub_cos_sq_div {θ : ℝ} (h0 : 0 < θ) (hθ : θ < π / 2) :
    ∫ φ in (-θ)..θ, Real.log (1 - Real.cos θ ^ 2 / Real.cos φ ^ 2)
      = -2 * ClausenFunctionMathlibFiller.Cl_2 (2 * θ) := by
  have hpi := Real.pi_pos
  have hae : ∫ φ in (-θ)..θ, Real.log (1 - Real.cos θ ^ 2 / Real.cos φ ^ 2)
      = ∫ φ in (-θ)..θ, (Real.log (2 * Real.sin (θ + φ)) + Real.log (2 * Real.sin (θ - φ))
        - 2 * Real.log (2 * Real.sin (φ + π / 2))) := by
    refine intervalIntegral.integral_congr_ae ?_
    have hne : ∀ᵐ x ∂(volume : Measure ℝ), x ≠ θ := by
      simp [ae_iff, measure_singleton]
    filter_upwards [hne] with x hx hmem
    rw [Set.uIoc_of_le (by linarith)] at hmem
    exact log_one_sub_cos_sq_div hθ hmem.1 (lt_of_le_of_ne hmem.2 hx)
  have iA : IntervalIntegrable (fun φ => Real.log (2 * Real.sin (θ + φ))) volume (-θ) θ := by
    have h := (intervalIntegrable_log_two_sin 0 (2 * θ)).comp_add_left θ
    rwa [show (0:ℝ) - θ = -θ by ring, show 2 * θ - θ = θ by ring] at h
  have iB : IntervalIntegrable (fun φ => Real.log (2 * Real.sin (θ - φ))) volume (-θ) θ := by
    have h := (intervalIntegrable_log_two_sin 0 (2 * θ)).comp_sub_left θ
    rw [show θ - (0:ℝ) = θ by ring, show θ - 2 * θ = -θ by ring] at h
    exact h.symm
  have iC : IntervalIntegrable (fun φ => Real.log (2 * Real.sin (φ + π / 2))) volume (-θ) θ := by
    have h := (intervalIntegrable_log_two_sin (-θ + π / 2) (θ + π / 2)).comp_add_right (π / 2)
    rwa [show -θ + π / 2 - π / 2 = -θ by ring, show θ + π / 2 - π / 2 = θ by ring] at h
  rw [hae, intervalIntegral.integral_sub (iA.add iB) (iC.const_mul 2),
    intervalIntegral.integral_add iA iB, intervalIntegral.integral_const_mul]
  rw [intervalIntegral.integral_comp_add_left (fun u => Real.log (2 * Real.sin u)),
    intervalIntegral.integral_comp_sub_left (fun u => Real.log (2 * Real.sin u)),
    intervalIntegral.integral_comp_add_right (fun u => Real.log (2 * Real.sin u)),
    integral_log_two_sin, integral_log_two_sin, integral_log_two_sin]
  have e1 : θ + -θ = 0 := by ring
  have e2 : θ - θ = 0 := by ring
  have e3 : θ - -θ = 2 * θ := by ring
  rw [e1, e2, e3, show θ + θ = 2 * θ by ring]
  simp only [mul_zero, clausen_zero']
  rw [show 2 * (2 * θ) = 4 * θ by ring, show 2 * (-θ + π / 2) = π - 2 * θ by ring,
    show 2 * (θ + π / 2) = π + 2 * θ by ring]
  rw [clausen_eq_series ⟨by linarith, by linarith⟩, clausen_eq_series ⟨by linarith, by linarith⟩,
    clausen_eq_series ⟨by linarith, by linarith⟩]
  have hdup := Cl_2_duplication (θ := 2 * θ) (by linarith) (by linarith)
  have hrefl := Cl_2_two_pi_sub (π - 2 * θ)
  rw [show 2 * π - (π - 2 * θ) = π + 2 * θ by ring] at hrefl
  rw [show 4 * θ = 2 * (2 * θ) by ring, hdup, hrefl]
  ring

end QOU.HyperbolicVolume
