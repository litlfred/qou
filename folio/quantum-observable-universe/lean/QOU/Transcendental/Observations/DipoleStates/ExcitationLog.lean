import QOU.Transcendental.Observations.DipoleStates.ExcitationResolvent

/-!
# DipoleStates: `excitation_log`

One archimedean statement of `QOU.Transcendental.Observations.DipoleStates`.

Archimedean step: T3 excitation_log
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.DipoleStates

open MeasureTheory Set Polynomial InnerProductSpace Filter Topology
open QOU.Observations.CoulombDipoleResolvent QOU.Observations.BetheLogSeries
open QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombFormDomain
open QOU.Transcendental.Observations.FormResolution
open QOU.Transcendental.Observations.CoulombLevels
open QOU.Transcendental.Observations.CoulombGap
open QOU.Transcendental.Observations.CoulombSpectrum
open QOU.Transcendental.Observations.DipoleWeakResolvent
open QOU.Transcendental.Observations.LogMomentIntegrable
open QOU.Transcendental.Observations.CoulombRadialIntegralReal

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {p : ℝ}

variable {μ : Measure ℝ}

/-- **The logarithmic moment is finite.** -/
theorem excitation_log {hp : 0 < p} (h : IsDipoleMeasure hp μ) :
    Integrable (fun x : ℝ => x * Real.log x) (excitation p μ) := by
  haveI := h.finite
  haveI : IsFiniteMeasure (excitation p μ) := by infer_instance
  have hpos := excitation_pos h
  have hform : ∫ x, x ∂(excitation p μ) = 1 / p := by
    rw [excitation_integral (fun x => x), dipole_energy h]
  have hmass : ∫ _x, (1:ℝ) ∂(excitation p μ) = 1 / (4 * p ^ 3) := by
    rw [excitation_integral (fun _ => 1), ← dipole_mass h]; simp
  have hlim := ((bethe_log_oneS hp).add_const (Real.log (p ^ 2))).const_mul (1 / p)
  refine integrable_mul_log hpos (excitation_first h) (hlim.congr' ?_)
  filter_upwards [eventually_gt_atTop 0] with K hK
  have hin : ∫ k in (0:ℝ)..K, ∫ x, x / (x + k) ∂(excitation p μ)
      = ∫ k in (0:ℝ)..K, (1 / (4 * p ^ 3) - k * matS p (√(p ^ 2 + k))) := by
    rw [intervalIntegral.integral_of_le hK.le, intervalIntegral.integral_of_le hK.le]
    refine setIntegral_congr_fun measurableSet_Ioc fun k hk => ?_
    have hk0 : 0 < k := hk.1
    have hi : Integrable (fun x : ℝ => 1 / (x + k)) (excitation p μ) := by
      refine (integrable_const (1 / k)).mono'
        (by apply Measurable.aestronglyMeasurable; fun_prop) ?_
      filter_upwards [hpos] with x hx
      rw [Real.norm_of_nonneg (by positivity)]
      exact one_div_le_one_div_of_le hk0 (by linarith)
    rw [← hmass, ← excitation_resolvent h k hk0, ← integral_const_mul,
      ← integral_sub (integrable_const _) (hi.const_mul k)]
    refine integral_congr_ae ?_
    filter_upwards [hpos] with x hx
    have : x + k ≠ 0 := by positivity
    field_simp; ring
  rw [hin, hform, Real.log_div hK.ne' (by positivity)]
  field_simp
  ring

end QOU.Transcendental.Observations.DipoleStates
