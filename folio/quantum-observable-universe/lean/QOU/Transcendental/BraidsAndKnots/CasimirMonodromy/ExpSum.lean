import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.Mul

/-!
# The exponential of a combination of commuting elements solves the linear equation

Archimedean step: T3 `hasDerivWithinAt_exp_sum` (derivative of the exponential).
-/

set_option autoImplicit false

open Set

namespace KZHolonomy

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]

theorem hasDerivWithinAt_exp_sum {P : Type*} [DecidableEq P] (s : Finset P) (v : P → A)
    (hv : ∀ p q, Commute (v p) (v q)) {c : P → ℝ → ℂ} {c' : P → ℂ} {I : Set ℝ} {t : ℝ}
    (hc : ∀ p, HasDerivWithinAt (c p) (c' p) I t) :
    HasDerivWithinAt (fun t => NormedSpace.exp (∑ p ∈ s, c p t • v p))
      ((∑ p ∈ s, c' p • v p) * NormedSpace.exp (∑ p ∈ s, c p t • v p)) I t := by
  induction s using Finset.induction_on with
  | empty => simpa using hasDerivWithinAt_const t I (1 : A)
  | insert q s hq ih =>
    have hcomm : ∀ u, Commute (c q u • v q) (∑ p ∈ s, c p u • v p) := fun u =>
      Commute.sum_right _ _ _ fun p _ => ((hv q p).smul_left _).smul_right _
    have hq' := (hasDerivAt_exp_smul_const' (𝕂 := ℂ) (v q) (c q t)).scomp_hasDerivWithinAt t (hc q)
    have h := hq'.mul ih
    simp only [Finset.sum_insert hq]
    letI : NormedAlgebra ℚ A := NormedAlgebra.restrictScalars ℚ ℂ A
    have e : ∀ u, NormedSpace.exp (c q u • v q + ∑ p ∈ s, c p u • v p) =
        NormedSpace.exp (c q u • v q) * NormedSpace.exp (∑ p ∈ s, c p u • v p) :=
      fun u => NormedSpace.exp_add_of_commute (hcomm u)
    simp only [e]
    refine h.congr_deriv ?_
    have hx : Commute (NormedSpace.exp (c q t • v q)) (∑ p ∈ s, c' p • v p) :=
      ((Commute.sum_right _ _ _ fun p _ =>
        ((hv q p).smul_left (c q t)).smul_right (c' p))).exp_left
    simp only [Function.comp_apply]
    rw [← mul_assoc (NormedSpace.exp (c q t • v q)), hx.eq, add_mul, smul_mul_assoc,
      smul_mul_assoc]
    simp only [mul_assoc]

end KZHolonomy
