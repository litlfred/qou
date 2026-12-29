/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.Deriv

set_option autoImplicit false

/-!
# Values of meromorphic functions

A meromorphic function `g` has the value `c` at `p` when `g - c` is zero or has order at least `1` at `p`. This is a statement about the
field and its valuations, and `hasValue_ofMap` says that it is the limit of the function at `p`.

Archimedean step: T3 `hasValue_ofMap`
-/

open Filter Topology

open scoped Manifold

namespace RiemannSurfaceField

section value

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [T1Space X] [ConnectedSpace X]

/-- The meromorphic function `g` has the value `c` at `p`. -/
def HasValue (p : X) (g : MeroFun X) (c : ℂ) : Prop :=
  g - algebraMap ℂ (MeroFun X) c = 0 ∨ 1 ≤ MeroFun.ordAt p (g - algebraMap ℂ (MeroFun X) c)

theorem hasValue_ofMap {f : X → ℂ} {hf} {p : X} {c : ℂ} : HasValue p (MeroFun.ofMap f hf) c ↔ Tendsto f (𝓝[≠] p) (𝓝 c) := by
  have hm := fun p => mero_sub (hf p) (mero_const c p)
  have h1 : Tendsto (f - fun _ => c) (𝓝[≠] p) (𝓝 0) ↔ Tendsto f (𝓝[≠] p) (𝓝 c) := by
    constructor <;> intro ht
    · simpa using ht.add_const c
    · have h2 := ht.sub_const c
      rw [sub_self] at h2
      exact h2
  rw [← h1]
  change MeroFun.ofMap (f - fun _ => c) hm = 0 ∨ 1 ≤ MeroFun.ordAt p (MeroFun.ofMap (f - fun _ => c) hm) ↔ _
  constructor
  · rintro (h0 | h2)
    · exact tendsto_const_nhds.congr' ((MeroFun.ofMap_eq_zero.1 h0 p).mono fun x hx => hx.symm)
    · have hne : MeroFun.ofMap (f - fun _ => c) hm ≠ 0 := fun e => by
        rw [e, MeroFun.ordAt_zero] at h2
        exact absurd h2 (by decide)
      refine (orderAt_pos (hm p)).1 ?_
      rw [← MeroFun.coe_ordAt hne]
      exact_mod_cast h2
  · intro ht
    refine or_iff_not_imp_left.2 fun hne => ?_
    have := (orderAt_pos (hm p)).2 ht
    rw [← MeroFun.coe_ordAt hne] at this
    exact_mod_cast this

end value

end RiemannSurfaceField
