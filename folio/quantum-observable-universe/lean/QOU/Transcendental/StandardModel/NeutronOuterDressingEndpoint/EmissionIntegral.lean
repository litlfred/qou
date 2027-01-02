import QOU.Transcendental.StandardModel.NeutronOuterRadiativeCorrection
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

/-!
# The endpoint coefficient is an emission integral

Bean `qou-lpih`; overview in `NeutronOuterDressingEndpoint.lean`. No measured value enters.

Archimedean step: T3 emission_integral

-- Ref: [leitner2026] docs/audits/2026-12-23-neutron-beta-corrections.md
-/

namespace QOU.StandardModel.NeutronOuterDressingEndpoint

open QOU.StandardModel.NeutronOuterRadiativeCorrection Filter Topology Set

/-- **The endpoint coefficient is an emission integral.** -/
theorem emission_integral {b : ℝ} (h0 : 0 < b) (h1 : b < 1) :
    ∫ c in (-1 : ℝ)..1, b ^ 2 * (1 - c ^ 2) / (1 - b * c) ^ 2 = 4 * (artanh b / b - 1) := by
  have hpos : ∀ c ∈ uIcc (-1 : ℝ) 1, 0 < 1 - b * c := by
    intro c hc
    rw [uIcc_of_le (by norm_num)] at hc
    nlinarith [hc.1, hc.2]
  have hd : ∀ c ∈ uIcc (-1 : ℝ) 1,
      HasDerivAt (fun c => (b ^ 2 - 1) / b * (1 - b * c)⁻¹ - 2 / b * Real.log (1 - b * c) - c)
        (b ^ 2 * (1 - c ^ 2) / (1 - b * c) ^ 2) c := by
    intro c hc
    have hp := (hpos c hc).ne'
    have hu : HasDerivAt (fun c : ℝ => 1 - b * c) (-b) c := by
      simpa using ((hasDerivAt_id c).const_mul b).const_sub 1
    convert (((hu.inv hp).const_mul ((b ^ 2 - 1) / b)).sub
      ((hu.log hp).const_mul (2 / b))).sub (hasDerivAt_id c) using 1
    (try (funext y; first | rfl | (simp only [Function.comp_def, Pi.div_apply, Pi.sub_apply, Pi.add_apply, Pi.mul_apply, Pi.neg_apply, id]; done) | (simp [Function.comp_def]; done) | (simp [Function.comp_def]; ring)))
    field_simp
    ring
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd]
  · have e1 : (1 : ℝ) - b ≠ 0 := by linarith
    have e2 : (1 : ℝ) + b ≠ 0 := by linarith
    rw [artanh, Real.log_div e2 e1]
    have e3 : (1 : ℝ) - b * -1 = 1 + b := by ring
    rw [e3, mul_one]
    field_simp
    ring
  · refine ContinuousOn.intervalIntegrable fun c hc => ContinuousAt.continuousWithinAt ?_
    have := pow_ne_zero 2 (hpos c hc).ne'
    fun_prop (disch := assumption)

end QOU.StandardModel.NeutronOuterDressingEndpoint
