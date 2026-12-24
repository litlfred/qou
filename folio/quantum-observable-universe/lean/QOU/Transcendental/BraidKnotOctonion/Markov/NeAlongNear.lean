/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Topology.Compactness.Compact
import Mathlib.Topology.Separation.Hausdorff

set_option autoImplicit false

/-!
# Two families that stay apart along a compact set stay apart nearby

Let `f` and `g` be continuous in `(x, t)`, and let `f (x₀, t) ≠ g (x₀, t)` for every `t` in a compact
set. Then this holds for all `x` near `x₀`.

Archimedean step: T3 eventually_ne_along

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Topology

/-- **Two families that differ along a compact set at `x₀` differ along it near `x₀`.** -/
theorem eventually_ne_along {X S Y : Type*} [TopologicalSpace X] [TopologicalSpace S]
    [TopologicalSpace Y] [T2Space Y] {f g : X × S → Y} (hf : Continuous f) (hg : Continuous g)
    {K : Set S} (hK : IsCompact K) {x₀ : X} (h : ∀ t ∈ K, f (x₀, t) ≠ g (x₀, t)) :
    ∀ᶠ x in 𝓝 x₀, ∀ t ∈ K, f (x, t) ≠ g (x, t) :=
  hK.eventually_forall_of_forall_eventually (P := fun x t => f (x, t) ≠ g (x, t)) fun t ht =>
    (isOpen_ne_fun hf hg).mem_nhds (h t ht)

end QOU.MathlibExt.PL
