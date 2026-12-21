import Mathlib.Analysis.SpecialFunctions.Exp
import QOU.Nuclear.SpacingRoundTwo

/-!
# R2: the mean separation of two smeared nucleons always exceeds their site distance

Archimedean step: T3 `mean_separation_excess_pos`

Probe `computations/probes/spacing_principles_round2/probe.py` (T2, exact) gives the mean separation of
two nucleons, each smeared by `Y_a`, about sites `D` apart: `f(D) − D = a·e^{−x}(4(eˣ − 1) − x)/x` with
`x = D/a`. The numerator is positive for every `x > 0`, so `f(d) = d` has no solution.
-/

namespace QOU.Transcendental.Nuclear.SpacingRoundTwoReal

theorem mean_separation_excess_pos {x : ℝ} (hx : 0 < x) :
    0 < 4 * (Real.exp x - 1) - x :=
  QOU.Nuclear.SpacingRoundTwo.four_mul_sub_one_sub_pos hx (by linarith [Real.add_one_le_exp x])

end QOU.Transcendental.Nuclear.SpacingRoundTwoReal
