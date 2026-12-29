import QOU.Transcendental.MassTheory.CrewPartialTheta.CosineTransform.HasSumNatIffInt

/-!
# `hasSum_theta_dual`

A step of `CosineTransform`.

Archimedean step: T2 hasSum_theta_dual
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- The dual side: the sum over the classes of Jacobi's functions. -/
theorem hasSum_theta_dual (N : ℕ) (g : ℤ → ℂ) {τ : ℂ} (hτ : 0 < τ.im) :
    HasSum (fun l : ℤ => four N g l * exp (π * I * l ^ 2 * τ))
      (∑ m ∈ Finset.range N, g m * jacobiTheta₂ ((m : ℤ) / N) τ) := by
  have h1 : ∀ z : ℂ, HasSum (fun l : ℤ => cos (2 * π * l * z) * exp (π * I * l ^ 2 * τ))
      (jacobiTheta₂ z τ) := fun z => by
    have a1 := hasSum_jacobiTheta₂_term z hτ
    have a2 := hasSum_jacobiTheta₂_term (-z) hτ
    rw [jacobiTheta₂_neg_left] at a2
    have a3 := (a1.add a2).div_const 2
    rw [add_self_div_two] at a3
    refine a3.congr_fun fun l => ?_
    rw [jacobiTheta₂_term, jacobiTheta₂_term, exp_add, exp_add, cos]
    rw [show 2 * π * l * z * I = 2 * π * I * l * z by ring,
      show -(2 * π * l * z) * I = 2 * π * I * l * -z by ring]
    ring
  refine (hasSum_sum (s := Finset.range N) fun (m : ℕ) _ =>
    (h1 (((m : ℤ) : ℂ) / N)).mul_left (g m)).congr_fun fun l => ?_
  rw [four, Finset.sum_mul]
  refine Finset.sum_congr rfl fun m _ => ?_
  rw [show (2 * π * l * (((m : ℤ) : ℂ) / N) : ℂ) = 2 * π * m * l / N by push_cast; ring]
  ring

end MathlibExt.PartialTheta
