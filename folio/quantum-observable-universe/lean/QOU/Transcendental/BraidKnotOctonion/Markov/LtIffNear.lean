/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Topology.Order.OrderClosed

set_option autoImplicit false

/-!
# The order of two different values is kept nearby

Two continuous functions with different values at a point are in the same order at all points near
it.

Archimedean step: T3 eventually_lt_iff

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Topology

/-- **The strict order of two different values is kept near a point.** -/
theorem eventually_lt_iff {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [LinearOrder Y]
    [OrderClosedTopology Y] {f g : X → Y} (hf : Continuous f) (hg : Continuous g) {x₀ : X}
    (hne : f x₀ ≠ g x₀) : ∀ᶠ x in 𝓝 x₀, (f x < g x ↔ f x₀ < g x₀) := by
  rcases lt_or_gt_of_ne hne with h | h
  · filter_upwards [hf.continuousAt.eventually_lt hg.continuousAt h] with x hx
    exact ⟨fun _ => h, fun _ => hx⟩
  · filter_upwards [hg.continuousAt.eventually_lt hf.continuousAt h] with x hx
    exact ⟨fun h' => absurd (h'.trans hx) (lt_irrefl _), fun h' => absurd (h'.trans h) (lt_irrefl _)⟩

end QOU.MathlibExt.PL
