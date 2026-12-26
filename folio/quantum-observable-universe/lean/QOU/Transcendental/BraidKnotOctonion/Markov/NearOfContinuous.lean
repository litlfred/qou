/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Topology.Basic
import Mathlib.Topology.Continuous

set_option autoImplicit false

/-!
# Nearby points have nearby images

A property that holds near `f x₀` holds at `f x` for all `x` near `x₀`, when `f` is continuous.

Archimedean step: T3 near_of_continuous

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Topology

/-- **What holds near `f x₀` holds at `f x`** for all `x` near `x₀`. -/
theorem near_of_continuous {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    {x₀ : X} {P : Y → Prop} (hf : Continuous f) (h : ∀ᶠ y in 𝓝 (f x₀), P y) :
    ∀ᶠ x in 𝓝 x₀, P (f x) := hf.continuousAt.eventually h

end QOU.MathlibExt.PL
