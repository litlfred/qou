import QOU.Transcendental.MathlibExt.EisensteinHalf.Reflect.HasSumJump

/-!
# The jump of the double series: `lam_eq`

A step of `Reflect`.

Archimedean step: T2 lam_eq
-/

set_option autoImplicit false

open Complex Set Filter Topology

namespace MathlibExt.EisensteinHalf

/-- The Lambert series `Σ d(n) e^{-nt}`. -/
noncomputable def lam (t : ℂ) : ℂ :=
  MedianSum.qser (fun n => (ArithmeticFunction.sigma 0 n : ℂ)) 0 (I * t / (2 * Real.pi))

theorem lam_eq (t : ℂ) :
    lam t = ∑' n : ℕ, (ArithmeticFunction.sigma 0 n : ℂ) * exp (-(n * t)) := by
  have hpi : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  refine tsum_congr fun n => ?_
  have h1 : 2 * Real.pi * I * n * (I * t / (2 * Real.pi)) = -(n * t) := by
    field_simp; linear_combination (n * t : ℂ) * I_sq
  rw [h1]; simp

end MathlibExt.EisensteinHalf
