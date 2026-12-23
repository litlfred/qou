/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.CurveSample
import Mathlib.Analysis.Calculus.Deriv.Shift

/-!
# Regular closed curves

`IsRegularLoop γ`: `γ : ℝ → E` has period `1`, is differentiable with continuous nowhere-zero
derivative, and is injective on `[0, 1)`. `IsRegularLoop.periodic_deriv`: its derivative has
period `1` too.

The modules `RegularLoopLip`, `RegularLoopDerivLower`, `RegularLoopDerivClose`,
`RegularLoopWindow`, `RegularLoopFar` and `RegularLoopKnotType` derive the data of
`FineData` from these hypotheses, one estimate each, and conclude that a regular closed curve has
exactly one knot type.

Archimedean step: T3 IsRegularLoop.periodic_deriv

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open Set Function

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- **A regular closed curve of period `1`.** -/
structure IsRegularLoop (γ : ℝ → E) : Prop where
  periodic : Periodic γ 1
  differentiable : Differentiable ℝ γ
  continuous_deriv : Continuous (deriv γ)
  deriv_ne_zero : ∀ t, deriv γ t ≠ 0
  injOn : InjOn γ (Ico 0 1)

/-- The derivative of a regular closed curve has period `1`. -/
theorem IsRegularLoop.periodic_deriv {γ : ℝ → E} (hγ : IsRegularLoop γ) :
    Periodic (deriv γ) 1 := fun t => by
  rw [← deriv_comp_add_const]
  congr 1; funext x; exact hγ.periodic x

end QOU.MathlibExt.PL
