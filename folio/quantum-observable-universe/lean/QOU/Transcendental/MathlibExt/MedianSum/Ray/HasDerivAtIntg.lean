import QOU.Transcendental.MathlibExt.MedianSum.Ray.IntegrableIntg

/-!
# The ray integrals `∫ G(t) (t - w)^p dt`: `hasDerivAt_intg`

A step of `Ray`.

Archimedean step: T2 hasDerivAt_intg
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

theorem hasDerivAt_intg (G : ℂ → ℂ) (a p : ℝ) {w ζ : ℂ} (h : 1 - w * exp (-ζ) ∈ slitPlane) :
    HasDerivAt (fun w => intg G a p w ζ) (-p * intg G (a - 1) (p - 1) w ζ) w := by
  have h1 : HasDerivAt (fun w : ℂ => 1 - w * exp (-ζ)) (-exp (-ζ)) w := by
    simpa using ((hasDerivAt_id w).mul_const (exp (-ζ))).const_sub 1
  have h2 := (h1.cpow_const (c := (p : ℂ)) h).const_mul (G (exp ζ) * exp (a * ζ))
  refine h2.congr_deriv ?_
  have h3 : exp (((a - 1 : ℝ) : ℂ) * ζ) = exp (a * ζ) * exp (-ζ) := by
    rw [← exp_add]; push_cast; ring_nf
  rw [intg, h3]
  push_cast
  ring

end MathlibExt.MedianSum
