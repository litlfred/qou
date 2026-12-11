import QOU.Transcendental.BraidKnotOctonion.KashaevConstant.TendstoTiltSqDivGaussCoeff

/-!
# `KashaevConstant`, step 9 of 37: `tendsto_sqrt_pi_div_gaussCoeff`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevConstant` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevConstant.lean`.

Archimedean step: T2 tendsto_sqrt_pi_div_gaussCoeff
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

/-- `√(π/a_N)/√N → 3^{−1/4}` (written `1/√√3`). -/
theorem tendsto_sqrt_pi_div_gaussCoeff :
    Tendsto (fun N : ℕ => Real.sqrt (π / kashaevGaussCoeff N (5 * N / 6)) / Real.sqrt N)
      atTop (𝓝 (1 / Real.sqrt (Real.sqrt 3))) := by
  have hpi := Real.pi_pos
  have h3 : 0 < Real.sqrt 3 := by positivity
  have h := ((tendsto_N_mul_gaussCoeff.inv₀ (by positivity)).const_mul π).sqrt
  have hv : Real.sqrt (π * (π * Real.sqrt 3)⁻¹) = 1 / Real.sqrt (Real.sqrt 3) := by
    rw [show π * (π * Real.sqrt 3)⁻¹ = 1 / Real.sqrt 3 by field_simp, Real.sqrt_div' 1 h3.le,
      Real.sqrt_one]
  rw [hv] at h
  refine h.congr' ?_
  filter_upwards [eventually_ge_atTop 6] with N hN
  have ha := gaussCoeff_pos hN
  have hNR : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  rw [← Real.sqrt_div' _ hNR.le]
  congr 1
  field_simp

end QOU.Knot.FigureEightVolume
