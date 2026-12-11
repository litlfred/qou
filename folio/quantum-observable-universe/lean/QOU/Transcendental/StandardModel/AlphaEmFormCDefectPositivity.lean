/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.PSeries
import Mathlib.Topology.Algebra.InfiniteSum.Order
import QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent

/-!
# The weight-three defect is positive for `q > 1`

Split out of `AlphaEmFormBFormCExclusive` by the per-theorem strangler (issue #12311), so that
each module carries one archimedean statement. For `q > 1` the defect
`deltaB3 q = ζ(3) − Li₃(q⁻²)` (`AlphaEmFormCConditionalContent`) is strictly positive: its first
term is `1 − q⁻² > 0` and every term is `≥ 0`. The archimedean step is positivity of a
convergent sum with a positive term (`Summable.tsum_pos`). No empirical value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.StandardModel.AlphaEmFormBFormCExclusive

open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3 deltaB3_summable deltaB3_term_nonneg)

/-- For `q > 1` the weight-3 defect `deltaB3 q = ζ(3) − Li₃(q⁻²)` is strictly positive: its first
term is `1 − q⁻² > 0` and every term is `≥ 0`. -/
theorem deltaB3_pos {q : ℝ} (hq : 1 < q) : 0 < deltaB3 q := by
  have h0 : 0 < (1 - (q ^ 2)⁻¹ ^ (0 + 1)) / ((0 + 1 : ℕ) : ℝ) ^ 3 := by
    have hq2 : 1 < q ^ 2 := one_lt_pow₀ hq (by norm_num)
    have : (q ^ 2)⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq2
    norm_num
    linarith
  exact (deltaB3_summable hq.le).tsum_pos (deltaB3_term_nonneg hq.le) 0 h0

end QOU.Transcendental.StandardModel.AlphaEmFormBFormCExclusive
