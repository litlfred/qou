/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.Exp

/-!
# The exponential `ℂ → ℂˣ` as a continuous homomorphism

Archimedean step: T3 continuous_expUnits

## References
- [yekutieli2010] Theorem 4.17
- [leitner2026] lifting-and-descent/yekutieli-lifting
-/

set_option autoImplicit false

namespace QOU.Transcendental.LiftingDescent

/-- The exponential `ℂ → ℂˣ`, as an additive homomorphism. -/
noncomputable def expUnits : ℂ →+ Additive ℂˣ where
  toFun z := Additive.ofMul (Units.mk0 (Complex.exp z) (Complex.exp_ne_zero z))
  map_zero' := by apply Additive.toMul.injective; ext; simp
  map_add' x y := by apply Additive.toMul.injective; ext; simp [Complex.exp_add]

lemma continuous_expUnits : Continuous expUnits := by
  refine continuous_ofMul.comp (Units.continuous_iff.mpr ⟨Complex.continuous_exp, ?_⟩)
  exact (Complex.continuous_exp.inv₀ Complex.exp_ne_zero).congr fun z => by simp

end QOU.Transcendental.LiftingDescent
