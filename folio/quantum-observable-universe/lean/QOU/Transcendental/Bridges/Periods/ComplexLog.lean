import QOU.Core.ArgAtlas
import QOU.Transcendental.Bridges.Periods.Pi
import QOU.Transcendental.Realisation.AgreeRealisation
import Mathlib.Analysis.SpecialFunctions.Complex.Log

/-!
# QOU.Transcendental.Bridges.Periods.ComplexLog — `Complex.arg` names the argument atlas

Owner, 2026-12-04 (Carl, thread "Build transcendental naming bridges", 21:00Z:
"same infra for branch cuts?"): the imaginary part of `log` on `ℚ(i)ˣ` is the
cut atlas `QOU.Core.ArgAtlas.argAtlas`, with the branch cut `2π` as a jump.
This bridge identifies the right-half-plane patch with Mathlib's principal
argument.

Human statements:
* for rationals `m, s` and `y² < 1`, the tower `m·π + s·arctan y` has real
  value `m·π + s·arctan y` (`value_piArctan`);
* for real `a > 0`, `arg (a + bi) = arctan (b/a)` (`arg_eq_arctan_div`);
* for rationals `a > 0` and `b`, `arg (a + bi)` and `Im log (a + bi)` are the real
  value of the right-patch tower of the argument atlas (`arg_eq_value_right`,
  `log_im_eq_value_right`). At the real place this checks the sector formulas
  of the right patch against each other: `arctan (b/a) = π/2 − arctan (a/b)`
  for `0 < a < b` and `= −π/2 − arctan (a/b)` for `0 < a < −b`
  (`Real.arctan_inv_of_pos`, `Real.arctan_inv_of_neg`), and `arctan (±1) = ±π/4`;
* on the first and fourth quadrants the top and bottom patches agree with the
  right patch (winding `0`), so they too give `arg (a + bi)` there
  (`arg_eq_value_top_of_re_pos`, `arg_eq_value_bottom_of_re_pos`).

Not bridged here: the top, left and bottom patches at points with `a ≤ 0`
(where `Complex.arg` would be compared through the sector formulas of the
upper, left and lower sectors); in particular the left patch, whose value on
the third quadrant is `arg (a + bi) + 2π`, is not checked against Mathlib.

Archimedean step: T2 value_piArctan

No `sorry`, no axiom, no empirical input.

Archimedean step: T3 `value_piArctan`. The remaining 6 statement(s) of this file are one per module in the `ComplexLog/` chain; import `QOU.Transcendental.Bridges.Periods.ComplexLog.ArgEqValueBottomOfRePos` for all of them.

-/

namespace QOU.Transcendental.Bridges.Periods.ComplexLog

open QOU.Core.OddPowerStep QOU.Core.ArchimedeanStep QOU.Core.ArgAtlas
open QOU.Transcendental.Realisation.CutRealisation
open QOU.Transcendental.Realisation.AgreeRealisation
open QOU.Transcendental.Bridges.Periods.Arctan QOU.Transcendental.Bridges.Periods.Pi
open Filter Complex

/-- **Bridge.** For rationals `m, s` and `y² < 1`,
`value (piArctan m s y) = m·π + s·arctan y`. -/
theorem value_piArctan (m s y : ℚ) (hy : y ^ 2 < 1) :
    value (piArctan m s y hy) = m * Real.pi + s * Real.arctan y := by
  have hlim := ((tendsto_realise piStep).const_mul (m : ℝ)).add
    ((tendsto_realise (arctanStep y hy)).const_mul (s : ℝ))
  rw [← pi_eq_value, ← arctan_eq_value y hy] at hlim
  have h3 := tendsto_realise (piArctan m s y hy)
  have h4 : (fun n => ((piArctan m s y hy).realStage n : ℝ)) = fun n =>
      (m : ℝ) * (piStep.realStage n : ℝ) + (s : ℝ) * ((arctanStep y hy).realStage n : ℝ) := by
    funext n
    rw [piArctan_realStage]
    push_cast
    ring
  rw [h4] at h3
  exact tendsto_nhds_unique h3 hlim


end QOU.Transcendental.Bridges.Periods.ComplexLog
