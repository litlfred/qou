import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# `WeinbergPeriodFiniteLimit`, archimedean step 1 of 2: `sweedler_unbounded`

Split from `QOU.StandardModel.WeinbergPeriodFiniteLimit` so that the algebraic step stays over an
ordered commutative ring and each module here carries one archimedean step (`qou-lean-rules` §7e).
The overview is in `QOU/StandardModel/WeinbergPeriodFiniteLimit.lean`.

Archimedean step: T3 sweedler_unbounded
-/

namespace QOU.StandardModel.WeinbergPeriodFiniteLimit

/-- The Sweedler period as a function of `Q = q²`. -/
noncomputable def tS (Q : ℝ) : ℝ := 2 * Real.log (1 / (Q - 1)) / Real.pi

/-- `t_S` is unbounded on every interval `(1, Q₀)`. -/
theorem sweedler_unbounded (M Q0 : ℝ) (hQ0 : 1 < Q0) :
    ∃ Q, 1 < Q ∧ Q < Q0 ∧ M < tS Q := by
  set L : ℝ := |M| * Real.pi / 2 + 1 with hL
  set ε : ℝ := min ((Q0 - 1) / 2) (Real.exp (-L)) with hε
  have hε0 : 0 < ε := lt_min (by linarith) (Real.exp_pos _)
  have hεQ : ε < Q0 - 1 := lt_of_le_of_lt (min_le_left _ _) (by linarith)
  have hεe : ε ≤ Real.exp (-L) := min_le_right _ _
  refine ⟨1 + ε, by linarith, by linarith, ?_⟩
  have hsub : (1 + ε) - 1 = ε := by ring
  have hlog : L ≤ Real.log (1 / ε) := by
    rw [one_div, Real.log_inv]
    have : Real.log ε ≤ -L := by
      calc Real.log ε ≤ Real.log (Real.exp (-L)) := Real.log_le_log hε0 hεe
        _ = -L := Real.log_exp _
    linarith
  have hpi : 0 < Real.pi := Real.pi_pos
  unfold tS
  rw [hsub, lt_div_iff₀ hpi]
  have hM : M * Real.pi ≤ |M| * Real.pi := mul_le_mul_of_nonneg_right (le_abs_self M) hpi.le
  nlinarith [hlog, hM]

end QOU.StandardModel.WeinbergPeriodFiniteLimit
