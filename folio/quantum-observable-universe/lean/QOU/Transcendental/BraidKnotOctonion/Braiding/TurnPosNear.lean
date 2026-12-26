/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braided
import QOU.Core.PL.LinkShape
import Mathlib.Topology.Algebra.Monoid
import Mathlib.Topology.Order.OrderClosed
import Mathlib.Topology.Instances.Real.Lemmas

set_option autoImplicit false

/-!
# Positive turns stay positive under small moves of the vertices

For vertex positions `W` of a link shape in `ℝ³`, every `W'` near enough to `W` turns positively
about the vertical axis on every edge on which `W` does: `turn (W' e) (W' (nx e))` is a polynomial
in the coordinates, hence continuous, and there are finitely many edges.

## What is a THEOREM here

* `Shape.eventually_turn_pos` — **positive turns persist near `W`.**

Archimedean step: T3 eventually_turn_pos

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set Topology Filter

namespace Shape

variable {σ : Shape}

/-- **Positive turns persist** under small moves of the vertices. -/
theorem eventually_turn_pos (W : σ.Slot → Fin 3 → ℝ) :
    ∀ᶠ W' in nhds W, ∀ e, 0 < turn (W e) (W (nx e)) → 0 < turn (W' e) (W' (nx e)) := by
  refine eventually_all.2 fun e => ?_
  by_cases h : 0 < turn (W e) (W (nx e))
  · have hc : Continuous fun W' : σ.Slot → Fin 3 → ℝ => turn (W' e) (W' (nx e)) := by
      unfold turn; fun_prop
    exact (hc.continuousAt.eventually (lt_mem_nhds h)).mono fun _ h' _ => h'
  · exact Eventually.of_forall fun _ h' => absurd h' h

end Shape

end QOU.MathlibExt.PL
