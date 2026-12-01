/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.Normed.Group.FunctionSeries

/-!
# Shifted Inverse-Square Summability (`summable_one_div_succ_sq`)

Summability of `n ↦ 1 / (n + 1)²` over `ℕ`, derived directly from the `p`-series criterion at
`p = 2` with zero transcendental constants (`π`) or `HasSum` evaluations. The `π²/6` and
`−π²/12` `HasSum` evaluations live in `QOU/Transcendental/MathlibExt/AlternatingZetaTwoReal.lean`.

TODO upstream: `Mathlib.Analysis.PSeries` — shifted index `1 / (n + 1) ^ 2` summability helper.
-/

set_option autoImplicit false

namespace QOU.MathlibExt

/-- Summability of `n ↦ 1 / (n + 1)²` over `ℕ` (from the `p = 2 > 1` `p`-series). -/
theorem summable_one_div_succ_sq :
    Summable (fun n : ℕ => (1 : ℝ) / ((n : ℝ) + 1) ^ 2) := by
  have h : Summable (fun n : ℕ => (1 : ℝ) / (n : ℝ) ^ 2) := by
    simpa [one_div] using Real.summable_nat_pow_inv.mpr one_lt_two
  have h1 := (summable_nat_add_iff (f := fun n : ℕ => (1 : ℝ) / (n : ℝ) ^ 2) 1).mpr h
  simpa [Nat.cast_add, Nat.cast_one] using h1

end QOU.MathlibExt
