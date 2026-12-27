import QOU.Transcendental.MathlibExt.MedianSum.Binom.RemRay

/-!
# The binomial series of `(1 - x)^p` and its remainder: `differentiableAt_rem`

A step of `Binom`.

Archimedean step: T2 differentiableAt_rem
-/

set_option autoImplicit false

open Complex Set Filter Topology

namespace MathlibExt.MedianSum

theorem differentiableAt_rem (p : ℝ) (ℓ : ℕ) {x : ℂ} (hx : 1 - x ∈ slitPlane) :
    DifferentiableAt ℂ (rem p ℓ) x := by
  have h2 : DifferentiableAt ℂ (fun x : ℂ => 1 - x) x := by fun_prop
  exact (h2.cpow_const hx).sub (by fun_prop)

end MathlibExt.MedianSum
