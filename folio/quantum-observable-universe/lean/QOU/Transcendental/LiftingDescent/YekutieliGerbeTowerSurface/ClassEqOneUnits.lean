/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.LiftingDescent.CechH2ContinuousBand
import QOU.Transcendental.LiftingDescent.YekutieliGerbeTowerSurface.ContinuousExpUnits
import Mathlib.Topology.Algebra.Group.Units

/-!
# Čech `H²` with band `C(-, ℂˣ)` vanishes on a cover of dimension two

The case `e = exp : ℂ → ℂˣ` of `CechBand.class_eq_one`: no four distinct members of
the cover meet, and nowhere-zero continuous functions on triple intersections have continuous
logarithms.

Archimedean step: T3 class_eq_one_units

## References
- [yekutieli2010] Theorem 4.17
- [leitner2026] lifting-and-descent/yekutieli-lifting
-/

set_option autoImplicit false

open TopologicalSpace CentralExtension.Cech

namespace QOU.Transcendental.LiftingDescent

variable {X I : Type} [LinearOrder I] [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] {U : I → Opens X}

/-- **`Ȟ²(U, C(-, ℂˣ)) = 0`** on a cover of dimension two whose triple intersections carry
continuous logarithms. -/
theorem class_eq_one_units (hU : ∀ x, ∃ i, x ∈ U i)
    (h4 : ∀ m i j k x, x ∈ U m → x ∈ U i → x ∈ U j → x ∈ U k →
      m = i ∨ m = j ∨ m = k ∨ i = j ∨ j = k ∨ i = k)
    (hlog : ∀ i j k, i ≠ j → j ≠ k → i ≠ k → ∀ f : X → ℂ,
      ContinuousOn f {x | x ∈ U i ∧ x ∈ U j ∧ x ∈ U k} →
      (∀ x, x ∈ U i ∧ x ∈ U j ∧ x ∈ U k → f x ≠ 0) →
      ∃ L : X → ℂ, ContinuousOn L {x | x ∈ U i ∧ x ∈ U j ∧ x ∈ U k} ∧
        ∀ x, x ∈ U i ∧ x ∈ U j ∧ x ∈ U k → Complex.exp (L x) = f x)
    (c : CentralExtension.CechGerbe.TwoCocycle U (contPresheaf X ℂˣ)) : c.class = 1 := by
  refine CechBand.class_eq_one hU h4 expUnits continuous_expUnits (fun i j k h h' h'' f hf => ?_) c
  obtain ⟨L, h1, h2⟩ := hlog i j k h h' h'' (fun x => ((f x).toMul : ℂˣ))
    (Units.continuous_val.comp_continuousOn (continuous_toMul.comp_continuousOn hf))
    fun x _ => Units.ne_zero _
  exact ⟨L, h1, fun x hx => Additive.toMul.injective (Units.ext (h2 x hx))⟩

end QOU.Transcendental.LiftingDescent
