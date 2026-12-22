/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.Transcendental.MathlibExt.CechChernGoodCoverLift.ExistsContinuousRealLiftOfContractible

/-!
# Continuous complex logarithms on a contractible space

A nowhere-zero continuous complex function on a contractible space is `exp L` for a continuous
`L`. The modulus has the real logarithm, and the phase lifts by
`exists_continuous_realLift_of_contractible`.

Archimedean step: T3 exists_complexLog_of_contractible

## References
- [leitner2026] lifting-and-descent/yekutieli-lifting
-/

set_option autoImplicit false

namespace QOU.Transcendental.LiftingDescent

/-- A nowhere-zero continuous function on a contractible space has a continuous logarithm. -/
theorem exists_complexLog_of_contractible {Y : Type*} [TopologicalSpace Y] [ContractibleSpace Y]
    (f : C(Y, ℂ)) (hf : ∀ y, f y ≠ 0) : ∃ L : C(Y, ℂ), ∀ y, Complex.exp (L y) = f y := by
  have hn : ∀ y, (‖f y‖ : ℂ) ≠ 0 := fun y => by simpa using hf y
  have hu : ∀ y, f y / ‖f y‖ ∈ Submonoid.unitSphere ℂ := fun y => by
    rw [Submonoid.unitSphere, Submonoid.mem_mk, Subsemigroup.mem_mk, mem_sphere_zero_iff_norm,
      norm_div, Complex.norm_real, norm_norm, div_self (norm_ne_zero_iff.mpr (hf y))]
  let u : C(Y, Circle) := ⟨fun y => ⟨f y / ‖f y‖, hu y⟩,
    (f.continuous.div (Complex.continuous_ofReal.comp f.continuous.norm) hn).subtype_mk hu⟩
  obtain ⟨F, hF⟩ := CechChernGoodCoverLift.exists_continuous_realLift_of_contractible u
  refine ⟨⟨fun y => (Real.log ‖f y‖ : ℂ) + F y * Complex.I, ?_⟩, fun y => ?_⟩
  · exact (Complex.continuous_ofReal.comp
      (f.continuous.norm.log fun y => norm_ne_zero_iff.mpr (hf y))).add
      ((Complex.continuous_ofReal.comp F.continuous).mul continuous_const)
  · have h1 : Complex.exp (F y * Complex.I) = f y / ‖f y‖ := by
      rw [← Circle.coe_exp, hF]; rfl
    change Complex.exp ((Real.log ‖f y‖ : ℂ) + F y * Complex.I) = f y
    rw [Complex.exp_add, h1, ← Complex.ofReal_exp, Real.exp_log (norm_pos_iff.mpr (hf y)),
      mul_div_cancel₀ _ (hn y)]

end QOU.Transcendental.LiftingDescent
