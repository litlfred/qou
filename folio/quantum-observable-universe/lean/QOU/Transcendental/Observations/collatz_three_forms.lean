import Mathlib.Tactic
import QOU.Core.collatz_three_forms

/-!
# The three faces of the `q`-Collatz conjecture (Tier C, C12): the archimedean step

The algebraic part of this module lives in `QOU.Core.collatz_three_forms` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `one_lt_contactThreshold` (kept with it, because their statements or proofs are analytic or use it: `contactThreshold`, `contactThreshold_lt_two`, `contactThreshold_mem_Ioo`, `expected_halvings_eq_two`, `classical_limit_is_critical`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 one_lt_contactThreshold

Archimedean step: T3 `one_lt_contactThreshold`. The remaining 4 statement(s) of this file are one per module in the `collatz_three_forms/` chain; import `QOU.Transcendental.Observations.collatz_three_forms.ClassicalLimitIsCritical` for all of them.

-/

namespace QOU.AppendixSurreals.CollatzThreeForms

/-- The real contact threshold `v* = log [3]_q / log [2]_q`. -/
noncomputable def contactThreshold (q : ℝ) : ℝ :=
  Real.log (q ^ 2 + q + 1) / Real.log (q + 1)

/-- **`1 < v*` — the half `QOU.Substrate.contact_threshold_lt_two` claims in its
    docstring and does not prove.** Without it, `v = 1` is not ruled out and the
    remark's *"the integer threshold is exactly 2"* has no support. -/
theorem one_lt_contactThreshold (q : ℝ) (hq : 0 < q) : 1 < contactThreshold q := by
  have h2pos : (0 : ℝ) < q + 1 := by linarith
  have h2gt1 : (1 : ℝ) < q + 1 := by linarith
  have hlog2 : 0 < Real.log (q + 1) := Real.log_pos h2gt1
  have hlt : Real.log (q + 1) < Real.log (q ^ 2 + q + 1) :=
    Real.log_lt_log h2pos (qi2_lt_qi3 q hq)
  rw [contactThreshold, lt_div_iff₀ hlog2, one_mul]
  exact hlt


end QOU.AppendixSurreals.CollatzThreeForms
