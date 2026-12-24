/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.StabFamily
import Mathlib.Topology.UnitInterval

set_option autoImplicit false

/-!
# The lifting family of a stabilised braid moves continuously

`GenBraid.stabBraid w b t` (`QOU/BraidsAndKnots/GenBraid/StabFamily.lean`) has breakpoints that
do not depend on `t`, and strand positions and arc heights affine in `t`. So all three move
continuously in `t ∈ [0, 1]`: the hypotheses of the braid isotopy theorem with moving arcs.

## What is a THEOREM here

* `GenBraid.stabBraid_continuous` — breakpoints, positions and arc heights are continuous in `t`.

Archimedean step: T3 stabBraid_continuous
No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace GenBraid

open QOU.BraidKnot QOU.Knot.BraidClosure GeomBraid

variable {k : ℕ} (w : BraidWord (k + 1)) (b : Bool)

/-- **The lifting family moves continuously.** -/
theorem stabBraid_continuous :
    (∀ j, Continuous fun t : unitInterval => (stabBraid w b t.1 t.2).x j) ∧
    (∀ p j, Continuous fun t : unitInterval => (stabBraid w b t.1 t.2).pos p j) ∧
    (∀ r, Continuous fun t : unitInterval => (stabBraid w b t.1 t.2).ζ r) := by
  refine ⟨fun _ => continuous_const, fun p j => ?_, fun r => ?_⟩
  · show Continuous fun t : unitInterval => stabPos w b t.1 p j.val
    unfold stabPos; fun_prop
  · show Continuous fun t : unitInterval => if r = nN then t.1 * hgt w b else 0
    split_ifs <;> fun_prop

end GenBraid

end QOU.MathlibExt.PL
