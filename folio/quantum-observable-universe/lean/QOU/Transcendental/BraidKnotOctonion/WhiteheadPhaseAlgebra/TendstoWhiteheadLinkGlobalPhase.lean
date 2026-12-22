import QOU.Transcendental.BraidKnotOctonion.WhiteheadPhaseAlgebra.WhiteheadLinkPhaseDecomp
import QOU.Transcendental.BraidKnotOctonion.WhiteheadPhaseAlgebra

/-! Chain step of `QOU.Transcendental.BraidKnotOctonion.WhiteheadPhaseAlgebra`: `tendsto_whiteheadLink_globalPhase`. Statement and proof unchanged. -/

namespace QOU.Knot.FigureEightVolume
open Real

/-- The Whitehead-link global phase `φ_N = e^{(N−1)πi/N}` tends to
    `e^{(c−d)πi} = −1` (vdV Step 3, `c − d = 1`). -/
theorem tendsto_whiteheadLink_globalPhase :
    Filter.Tendsto
      (fun N : ℕ => Complex.exp
        (((((N:ℝ) - 1) * π / N : ℝ) : ℂ) * Complex.I))
      Filter.atTop (nhds (-1)) := by
  have hpi := Real.pi_pos
  -- the real argument (N−1)π/N → π
  have harg : Filter.Tendsto (fun N : ℕ => ((N:ℝ) - 1) * π / N)
      Filter.atTop (nhds π) := by
    have h0 := tendsto_const_div_atTop_nhds_zero_nat π
    have h1 := Filter.Tendsto.const_sub π h0
    rw [sub_zero] at h1
    refine h1.congr' ?_
    filter_upwards [Filter.eventually_ge_atTop 1] with N hN1
    have hN' : (N:ℝ) ≠ 0 := by
      have : (0:ℝ) < N := by exact_mod_cast hN1
      exact ne_of_gt this
    field_simp
  -- compose with the continuous map θ ↦ exp(θ·I)
  have hcont : Continuous (fun θ : ℝ => Complex.exp ((θ : ℂ) * Complex.I)) :=
    Complex.continuous_exp.comp (Complex.continuous_ofReal.mul continuous_const)
  have h := (hcont.tendsto π).comp harg
  rw [show Complex.exp ((π : ℂ) * Complex.I) = -1 from Complex.exp_pi_mul_I] at h
  exact h

end QOU.Knot.FigureEightVolume
