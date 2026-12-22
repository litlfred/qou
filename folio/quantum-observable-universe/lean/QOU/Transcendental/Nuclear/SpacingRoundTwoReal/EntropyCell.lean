import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# R3: the entropy-volume cell rule never gives `d = 3a`

Archimedean step: T3 `entropy_cell_ne_three`

Probe `computations/probes/spacing_principles_round2/probe.py` (T3, exact): cell volume `d³/√2` equal
to the entropy volume `8πe³a³` of the pair-folded density gives `(d/a)³ = 8√2·π·e³`. That exceeds `27`.
-/

namespace QOU.Transcendental.Nuclear.SpacingRoundTwoReal

theorem entropy_cell_ne_three : 8 * Real.sqrt 2 * Real.pi * Real.exp 3 ≠ 27 := by
  have h2 : 1 ≤ Real.sqrt 2 := by
    rw [show (1 : ℝ) = Real.sqrt 1 by simp]
    exact Real.sqrt_le_sqrt (by norm_num)
  have hpi : 3 < Real.pi := Real.pi_gt_three
  have he : 4 ≤ Real.exp 3 := by linarith [Real.add_one_le_exp (3 : ℝ)]
  have : 27 < 8 * Real.sqrt 2 * Real.pi * Real.exp 3 := by
    have h8 : (8 : ℝ) ≤ 8 * Real.sqrt 2 := by linarith
    have hA : (24 : ℝ) < 8 * Real.sqrt 2 * Real.pi := by nlinarith
    nlinarith
  exact ne_of_gt this

end QOU.Transcendental.Nuclear.SpacingRoundTwoReal
