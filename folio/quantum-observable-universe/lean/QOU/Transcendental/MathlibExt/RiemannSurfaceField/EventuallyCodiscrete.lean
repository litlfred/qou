/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.EventuallyNeZero
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Ring.Subring.Defs
import Mathlib.Algebra.Order.WithTop.Untop0

set_option autoImplicit false

/-!
# The field of meromorphic functions on a Riemann surface: `eventually_codiscrete`

Archimedean step: T3 `eventually_codiscrete`
-/

open Filter Topology

namespace RiemannSurfaceField

variable (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X]

theorem eventually_codiscrete {X : Type*} [TopologicalSpace X] {Q : X → Prop} :
    (∀ᶠ x in codiscrete X, Q x) ↔ ∀ p, ∀ᶠ x in 𝓝[≠] p, Q x := by
  refine mem_codiscreteWithin_iff_forall_mem_nhdsNE.trans ?_
  simp only [Set.mem_univ, forall_true_left, Set.compl_univ, Set.union_empty]
  rfl

end RiemannSurfaceField
