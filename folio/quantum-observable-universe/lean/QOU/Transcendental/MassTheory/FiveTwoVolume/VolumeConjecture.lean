import QOU.Transcendental.MassTheory.FiveTwoVolume.Growth

/-!
# The volume conjecture for the knot `5₂`

Archimedean step: T3 volume_conjecture_fiveTwo
-/

set_option autoImplicit false

namespace QOU.Mass.FiveTwoVolume

open Complex Filter Topology QOU.BraidKnot.AJFiveTwo QOU.Knot.FiveTwoVolume

/-- **The volume conjecture for `5₂`**: `(2π/N) log |J_N(5₂; e^{2πi/N})| → Vol(S³ ∖ 5₂)`. Nothing is assumed. -/
theorem volume_conjecture_fiveTwo : Tendsto (fun N : ℕ => 2 * Real.pi / N * Real.log ‖coloredJones52 (cexp (2 * Real.pi * I / N)) N‖) atTop
    (𝓝 VOL_5_2) := by
  have hπ := Real.pi_pos
  obtain ⟨C, hC, h⟩ := fiveTwo_growth
  have h1 := h.log hC.ne'
  have inv : Tendsto (fun N : ℕ => 2 * Real.pi / (N : ℝ)) atTop (𝓝 0) := tendsto_const_div_atTop_nhds_zero_nat _
  have hl : Tendsto (fun N : ℕ => Real.log N / N) atTop (𝓝 0) := by
    have := (Real.isLittleO_log_id_atTop.tendsto_div_nhds_zero).comp tendsto_natCast_atTop_atTop (α := ℕ)
    exact this
  have h2 := ((inv.mul h1).add (hl.const_mul (2 * Real.pi * (3 / 2)))).add_const VOL_5_2
  rw [zero_mul, mul_zero, zero_add, zero_add] at h2
  refine h2.congr' ?_
  filter_upwards [eventually_gt_atTop 0, h.eventually_ne hC.ne'] with N hN hne
  have hN0 : (0 : ℝ) < N := by exact_mod_cast hN
  have hp : 0 < (N : ℝ) ^ (3 / 2 : ℝ) := Real.rpow_pos_of_pos hN0 _
  have hJ : ‖coloredJones52 (cexp (2 * Real.pi * I / N)) N‖ ≠ 0 := fun h0 => hne (by rw [h0, zero_div])
  rw [Real.log_div hJ (by positivity), Real.log_mul hp.ne' (Real.exp_pos _).ne', Real.log_exp, Real.log_rpow hN0]
  field_simp; ring

end QOU.Mass.FiveTwoVolume
