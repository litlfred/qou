import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.Defs

/-!
# The end of a lift determines the degrees of the loop: `exists_conj_ui`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.EndClass`.

Archimedean step: T2 `exists_conj_ui`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- Every unit imaginary quaternion is conjugate to `i`. -/
lemma exists_conj_ui {g : ℍ[ℝ]} (h : IsUI g) : ∃ v : UQ, (v : ℍ[ℝ]) * ui = g * v := by
  by_cases h0 : 1 - g * ui = 0
  · have : g = -ui := by
      have e : g * ui = 1 := (sub_eq_zero.1 h0).symm
      have := congrArg (· * ui) e
      simp only [mul_assoc, isUI_ui.sq, one_mul, mul_neg, mul_one] at this
      rw [← this, neg_neg]
    refine ⟨toUQ uk isUI_uk.unit, ?_⟩
    show uk * ui = g * uk
    rw [this]; ext <;> simp [uk, ui]
  · exact ⟨toUQ (rotTo ui g) (norm_nrmQ h0), rotTo_mul isUI_ui.sq h.sq⟩

end QOU.TripleLinking
