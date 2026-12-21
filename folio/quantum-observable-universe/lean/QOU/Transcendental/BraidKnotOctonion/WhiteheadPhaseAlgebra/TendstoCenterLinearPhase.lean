import QOU.Transcendental.BraidKnotOctonion.WhiteheadPhaseAlgebra.TendstoCenterLinearArg
import QOU.Transcendental.BraidKnotOctonion.WhiteheadPhaseAlgebra

/-! Chain step of `QOU.Transcendental.BraidKnotOctonion.WhiteheadPhaseAlgebra`: `tendsto_center_linear_phase`. Statement and proof unchanged. -/

namespace QOU.Knot.FigureEightVolume
open Real

/-- The central linear phase itself: `exp(⌊N/2⌋πi/(2N)) → e^{iπ/4}` —
    the constant vdV's `ψ = e^{(4a+3c−3d)πi/4}` absorbs at `Q_∞`
    assembly (Step 3). -/
theorem tendsto_center_linear_phase :
    Filter.Tendsto
      (fun N : ℕ => Complex.exp
        ((((↑(N / 2) : ℝ) * π / (2 * N) : ℝ) : ℂ) * Complex.I))
      Filter.atTop
      (nhds (Complex.exp (((π / 4 : ℝ) : ℂ) * Complex.I))) := by
  have hcont : Continuous (fun θ : ℝ => Complex.exp ((θ : ℂ) * Complex.I)) :=
    Complex.continuous_exp.comp (Complex.continuous_ofReal.mul continuous_const)
  exact (hcont.tendsto (π / 4)).comp tendsto_center_linear_arg

end QOU.Knot.FigureEightVolume
