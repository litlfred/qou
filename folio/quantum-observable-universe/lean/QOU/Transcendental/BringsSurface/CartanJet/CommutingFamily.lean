import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.Mul

/-!
# The exponential of a commuting family of directions along a path

Let `E i` be pairwise commuting elements of a complex Banach algebra and `F i` differentiable
functions. Then `exp (∑ F i (t) E i)` solves the linear equation with coefficient
`∑ F i' (t) E i`.

Archimedean step: T3 hasDerivWithinAt_exp_sum

## References
- [leitner2026] brings-surface/mi-sw-abelianisation
-/

set_option autoImplicit false

open NormedSpace

namespace QOU.Transcendental.BringsSurface

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]

/-- **The derivative of the exponential in commuting directions.** -/
-- Ref: [leitner2026] brings-surface/mi-sw-abelianisation
theorem hasDerivWithinAt_exp_sum {ι : Type*} (I : Finset ι) (E : ι → A)
    (hE : ∀ i ∈ I, ∀ j ∈ I, Commute (E i) (E j)) (F : ι → ℝ → ℂ) (F' : ι → ℂ) {s : Set ℝ} {t : ℝ}
    (hF : ∀ i ∈ I, HasDerivWithinAt (F i) (F' i) s t) :
    HasDerivWithinAt (fun r => exp (∑ i ∈ I, F i r • E i))
      ((∑ i ∈ I, F' i • E i) * exp (∑ i ∈ I, F i t • E i)) s t := by
  induction I using Finset.cons_induction with
  | empty => simpa using hasDerivWithinAt_const t s (1 : A)
  | cons i J hi ih =>
    have hJ := ih (fun a ha b hb => hE a (Finset.mem_cons_of_mem ha) b
        (Finset.mem_cons_of_mem hb))
      fun a ha => hF a (Finset.mem_cons_of_mem ha)
    have hc : ∀ c : ι → ℂ, Commute (E i) (∑ j ∈ J, c j • E j) := fun c =>
      Commute.sum_right _ _ _ fun j hj => (hE i (Finset.mem_cons_self i J) j
        (Finset.mem_cons_of_mem hj)).smul_right _
    have hsplit : ∀ r, exp (∑ j ∈ Finset.cons i J hi, F j r • E j) =
        exp (F i r • E i) * exp (∑ j ∈ J, F j r • E j) := fun r => by
      rw [Finset.sum_cons, exp_add_of_commute_of_mem_ball (𝕂 := ℂ) ((hc fun j => F j r).smul_left _) (by rw [NormedSpace.expSeries_radius_eq_top]; exact edist_lt_top _ _) (by rw [NormedSpace.expSeries_radius_eq_top]; exact edist_lt_top _ _)]
    have h1 := HasDerivAt.scomp_hasDerivWithinAt t
      (hasDerivAt_exp_smul_const' (𝕂 := ℂ) (E i) (F i t))
      (hF i (Finset.mem_cons_self i J))
    have h2 := h1.mul hJ
    simp only [hsplit]
    refine h2.congr_deriv ?_
    have h3 : Commute (exp (F i t • E i)) (∑ j ∈ J, F' j • E j) :=
      ((hc F').smul_left (F i t)).exp_left
    simp only [Function.comp_apply]
    rw [Finset.sum_cons, add_mul, ← mul_assoc (exp _) _ _, h3.eq]
    simp only [smul_mul_assoc, mul_assoc]

end QOU.Transcendental.BringsSurface
