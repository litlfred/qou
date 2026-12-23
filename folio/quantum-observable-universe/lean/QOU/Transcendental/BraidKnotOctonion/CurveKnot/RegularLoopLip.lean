/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.CurveKnot.RegularLoop
import Mathlib.Analysis.Calculus.MeanValue

/-!
# A regular closed curve is Lipschitz

`IsRegularLoop.exists_lip`: `‖γ t - γ s‖ ≤ M |t - s|`, with `M` a bound on `‖γ'‖` over one period
(compactness), extended to all times by periodicity, and the mean value inequality.

Archimedean step: T3 IsRegularLoop.exists_lip

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open Set Function

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

namespace IsRegularLoop

variable {γ : ℝ → E}

/-- **A regular closed curve is Lipschitz.** -/
theorem exists_lip (hγ : IsRegularLoop γ) :
    ∃ M, 0 ≤ M ∧ ∀ s t, ‖γ t - γ s‖ ≤ M * |t - s| := by
  obtain ⟨C, hC⟩ := (isCompact_Icc (a := (0 : ℝ)) (b := 1)).exists_bound_of_continuousOn
    hγ.continuous_deriv.continuousOn
  have hb : ∀ x, ‖deriv γ x‖ ≤ max C 0 := fun x => by
    have e : deriv γ x = deriv γ (Int.fract x) := by
      rw [Int.fract, ← hγ.periodic_deriv.sub_int_mul_eq ⌊x⌋, mul_one]
    rw [e]
    exact (hC _ ⟨Int.fract_nonneg x, (Int.fract_lt_one x).le⟩).trans (le_max_left _ _)
  refine ⟨max C 0, le_max_right _ _, fun s t => ?_⟩
  have := convex_univ.norm_image_sub_le_of_norm_deriv_le (fun x _ => hγ.differentiable x)
    (fun x _ => hb x) (mem_univ s) (mem_univ t)
  rwa [Real.norm_eq_abs] at this

end IsRegularLoop

end QOU.MathlibExt.PL
