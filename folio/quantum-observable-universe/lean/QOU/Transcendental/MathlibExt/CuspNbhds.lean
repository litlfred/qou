/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Topology.Algebra.ConstMulAction

/-!
# Neighbourhoods of the cusps of a group action

Let a group `Γ` act on a space `Y`. *Cusp neighbourhoods* are disjoint open subsets `B c` of `Y`, one for each element `c` of
a `Γ`-set `S`, that `Γ` permutes, such that the part of `Y` outside them is compact modulo `Γ`. The example is the universal
cover of the interior of a compact manifold: `S` is the set of the boundary components of the cover, and `B c` lies over a
collar of the boundary. The horoballs of a hyperbolic manifold of finite volume are another example. No metric is used.

This file holds the definition. If the action is free, there is a map `Y → S` that commutes with `Γ` and takes `B c` to `c`
(`exists_cuspMap` in `MathlibExt.CuspChains.CuspMap`).
-/

set_option autoImplicit false

namespace MathlibExt.CuspChains

open Set

variable {Γ S Y : Type*} [Group Γ] [MulAction Γ S] [MulAction Γ Y]

variable (Γ) in
/-- **Cusp neighbourhoods**: disjoint open sets, permuted by `Γ`, with a complement that is compact modulo `Γ`. -/
structure CuspNbhds [TopologicalSpace Y] (B : S → Set Y) : Prop where
  isOpen : ∀ c, IsOpen (B c)
  smul_mem : ∀ (γ : Γ) {c y}, y ∈ B c → γ • y ∈ B (γ • c)
  eq_of_mem : ∀ {c c' y}, y ∈ B c → y ∈ B c' → c = c'
  thick : ∃ A : Set Y, IsCompact A ∧ ∀ y, (∀ c, y ∉ B c) → ∃ γ : Γ, γ • y ∈ A

end MathlibExt.CuspChains
