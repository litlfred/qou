import QOU.Transcendental.BraidsAndKnots.FuchsianParam.CoeffRec

/-!
# `FuchsianParam`, step 4 of 18: `differentiableOn_coeff`

Split from `QOU.Transcendental.BraidsAndKnots.FuchsianParam` so that each module carries one archimedean step.
The file's overview is in `FuchsianParam.lean`. Statement and proof unchanged.

Archimedean step: T3 differentiableOn_coeff
-/

namespace QOU.KZ.FuchsianParam
open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence QOU.KZ.FuchsianAnalytic
  QOU.KZ.KZComplex
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]
section Inverse
variable (E : R) (hE : NonResonant E) (M : ℕ → ℂ → R)

/-- **Holomorphy of the coefficients in the parameter.** -/
theorem differentiableOn_coeff {U : Set ℂ} (hM : ∀ j, 0 < j → DifferentiableOn ℂ (M j) U) (k : ℕ) :
    DifferentiableOn ℂ (coeff E hE M k) U := by
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    rcases Nat.eq_zero_or_pos k with rfl | hk
    · have : coeff E hE M 0 = fun _ => 1 := funext (coeff_zero E hE M)
      rw [this]; exact differentiableOn_const _
    · have : coeff E hE M k =
          (indInv E hE k hk) ∘ (fun s => ∑ j ∈ range k, M (k - j) s * coeff E hE M j s) :=
        funext (coeff_rec E hE M k hk)
      rw [this]
      refine (indInv E hE k hk).differentiable.comp_differentiableOn ?_
      refine DifferentiableOn.fun_sum fun j hj => ?_
      have hj := mem_range.1 hj
      exact (hM (k - j) (by omega)).mul (ih j hj)

end Inverse
end QOU.KZ.FuchsianParam
