/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.MeroFunOrdAtZero

set_option autoImplicit false

/-!
# The field of meromorphic functions on a Riemann surface: `ne_zero_of_ofMap`

Archimedean step: T3 `ne_zero_of_ofMap`
-/

open Filter Topology

namespace RiemannSurfaceField

variable (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X]

namespace MeroFun

variable {X}

variable [T1Space X] [ConnectedSpace X]

theorem ne_zero_of_ofMap {f : X → ℂ} {hf} (h : ofMap f hf ≠ 0) (p : X) : ∀ᶠ x in 𝓝[≠] p, f x ≠ 0 := by
  rw [Ne, ofMap_eq_zero] at h
  push_neg at h
  obtain ⟨q, hq⟩ := h
  exact eventually_ne_zero (fun p => (hf p).dichotomy) (fun h' => hq (h'.mono fun x hx hne => hne hx)) p

end MeroFun

end RiemannSurfaceField
