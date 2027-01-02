import QOU.Transcendental.BraidKnotOctonion.KashaevConstant
import QOU.Transcendental.Observations.HbarSlope

/-!
# The slope in `ħ` for the figure-eight knot tends to its volume

Archimedean step: T2 tendsto_figureEight_slope

LaTeX label: `conj:hbar-derivative-reading`
-/

set_option autoImplicit false

open Filter Topology Real

namespace QOU.Observations.HbarSlope

/-- **The figure-eight knot.** With the factor `N^(3/2)` stripped, the chord slope in `ħ = 2π/N` of the
logarithm of Kashaev's invariant, times `-ħ²`, tends to the volume. -/
theorem tendsto_figureEight_slope :
    Tendsto (fun N : ℕ => -(2 * π / N) ^ 2 * chordSlope (2 * π)
      (fun N => Real.log (QOU.Knot.FigureEightVolume.kashaev N) - 3 / 2 * Real.log N) N)
      atTop (𝓝 QOU.Knot.FigureEightVolume.VOL_4_1) :=
  tendsto_neg_sq_mul_chordSlope (by positivity)
    (QOU.Knot.FigureEightVolume.tendsto_log_kashaev_constant.congr fun N => by ring)

end QOU.Observations.HbarSlope
