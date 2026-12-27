import QOU.Transcendental.MassTheory.CrewPartialTheta.CosineTransform.EvenPeriodicHasSumClasses

/-!
# `hasSum_nat_of_int`

A step of `CosineTransform`.

Archimedean step: T2 hasSum_nat_of_int
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- A sum over the integers of an even function with value zero at `0`. -/
theorem hasSum_nat_of_int {F : ℤ → ℂ} (he : ∀ n, F (-n) = F n) (h0 : F 0 = 0) {S : ℂ}
    (h : HasSum F S) : HasSum (fun n : ℕ => F n) (S / 2) := by
  have h1 := h.nat_add_neg
  rw [h0, add_zero] at h1
  refine (h1.div_const 2).congr_fun fun n => ?_
  rw [he]; ring

end MathlibExt.PartialTheta
