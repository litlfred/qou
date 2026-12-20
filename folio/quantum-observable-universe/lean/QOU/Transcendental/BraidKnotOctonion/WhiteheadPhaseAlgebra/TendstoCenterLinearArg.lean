import QOU.Transcendental.BraidKnotOctonion.WhiteheadPhaseAlgebra.TendstoWhiteheadLinkGlobalPhase
import QOU.Transcendental.BraidKnotOctonion.WhiteheadPhaseAlgebra

/-! Chain step of `QOU.Transcendental.BraidKnotOctonion.WhiteheadPhaseAlgebra`: `tendsto_center_linear_arg`. Statement and proof unchanged. -/

namespace QOU.Knot.FigureEightVolume
open Real

/-- Along the central row `n = ⌊N/2⌋`, the linear phase argument
    `nπ/(2N)` tends to `π/4` (vdV: `lim n/(2N) = 1/4`). -/
theorem tendsto_center_linear_arg :
    Filter.Tendsto (fun N : ℕ => (↑(N / 2) : ℝ) * π / (2 * N))
      Filter.atTop (nhds (π / 4)) := by
  have hpi := Real.pi_pos
  have h0 := tendsto_const_div_atTop_nhds_zero_nat (π / 4)
  have hlow := Filter.Tendsto.const_sub (π / 4) h0
  rw [sub_zero] at hlow
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hlow tendsto_const_nhds
    ?_ ?_
  · filter_upwards [Filter.eventually_ge_atTop 1] with N hN1
    have hNpos : (0:ℝ) < N := by exact_mod_cast hN1
    have hq : (0:ℝ) < π / (4 * N) := by positivity
    have hfield4 : (N:ℝ) * (π / (4 * N)) = π / 4 := by field_simp
    have h6 : N ≤ 2 * (N / 2) + 1 := by omega
    have h6' : (N:ℝ) - 1 ≤ 2 * (↑(N / 2) : ℝ) := by
      have h : (N:ℝ) ≤ 2 * (↑(N / 2) : ℝ) + 1 := by exact_mod_cast h6
      linarith
    have hdd : π / 4 / (N:ℝ) = π / (4 * N) := by
      rw [div_div]
    have hrw : (↑(N / 2) : ℝ) * π / (2 * N)
        = (2 * (↑(N / 2) : ℝ)) * (π / (4 * N)) := by
      ring
    rw [hdd, hrw]
    nlinarith [mul_le_mul_of_nonneg_right h6' hq.le, hfield4]
  · filter_upwards [Filter.eventually_ge_atTop 1] with N hN1
    have hNpos : (0:ℝ) < N := by exact_mod_cast hN1
    have hq : (0:ℝ) < π / (4 * N) := by positivity
    have hfield4 : (N:ℝ) * (π / (4 * N)) = π / 4 := by field_simp
    have h6 : 2 * (N / 2) ≤ N := by omega
    have h6' : (2:ℝ) * (↑(N / 2) : ℝ) ≤ (N:ℝ) := by exact_mod_cast h6
    have hrw : (↑(N / 2) : ℝ) * π / (2 * N)
        = (2 * (↑(N / 2) : ℝ)) * (π / (4 * N)) := by
      ring
    rw [hrw]
    nlinarith [mul_le_mul_of_nonneg_right h6' hq.le, hfield4]

end QOU.Knot.FigureEightVolume
