/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.CurveKnot.RegularLoop

/-!
# The speed of a regular closed curve is bounded below

`IsRegularLoop.exists_deriv_lower`: `‖γ'‖` attains a minimum over one period (compactness), which
is positive, and bounds `‖γ'‖` everywhere by periodicity.

Archimedean step: T3 IsRegularLoop.exists_deriv_lower

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open Set Function

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

namespace IsRegularLoop

variable {γ : ℝ → E}

/-- **The speed of a regular closed curve is bounded below.** -/
theorem exists_deriv_lower (hγ : IsRegularLoop γ) : ∃ m, 0 < m ∧ ∀ x, m ≤ ‖deriv γ x‖ := by
  obtain ⟨x₀, hx₀, hmin⟩ := (isCompact_Icc (a := (0 : ℝ)) (b := 1)).exists_isMinOn
    (nonempty_Icc.mpr zero_le_one) hγ.continuous_deriv.norm.continuousOn
  refine ⟨‖deriv γ x₀‖, norm_pos_iff.mpr (hγ.deriv_ne_zero x₀), fun x => ?_⟩
  have e : deriv γ x = deriv γ (Int.fract x) := by
    rw [Int.fract, ← hγ.periodic_deriv.sub_int_mul_eq ⌊x⌋, mul_one]
  rw [e]
  exact hmin ⟨Int.fract_nonneg x, (Int.fract_lt_one x).le⟩

end IsRegularLoop

end QOU.MathlibExt.PL
