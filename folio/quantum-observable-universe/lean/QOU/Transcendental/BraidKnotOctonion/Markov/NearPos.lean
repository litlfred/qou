/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Order.OrderClosed

set_option autoImplicit false

/-!
# A positive continuous function stays positive

A continuous function that is positive at `0` is positive for all small positive numbers.

Archimedean step: T3 ev_pos

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Topology

/-- A continuous function that is positive at `0` is positive close to it. -/
theorem ev_pos {f : ℝ → ℝ} (hf : Continuous f) (h : 0 < f 0) : ∀ᶠ ε in 𝓝[>] (0 : ℝ), 0 < f ε :=
  (hf.continuousAt.eventually (lt_mem_nhds h)).filter_mono nhdsWithin_le_nhds

end QOU.MathlibExt.PL
