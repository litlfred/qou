import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.CuspSetup.LogIntMul

/-!
# The function `G(t) = f(-d/c + t)` and its second expansion: `intCast_mul_cpow`

A step of `CuspSetup`.

Archimedean step: T2 intCast_mul_cpow
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.MedianSum
open scoped Real
open MathlibExt.SLTwoEntries (det_eq)

variable {N m : ℕ} (F : HalfIntegralCuspForm N m)

theorem intCast_mul_cpow {c : ℤ} (hc : c ≠ 0) (s : ℝ) {ζ : ℂ} (h0 : 0 < ζ.im) (h1 : ζ.im < π) :
    ((c : ℂ) * exp ζ) ^ (-(s : ℂ)) = cutPow c s * exp (-(s * ζ)) := by
  have hne : (c : ℂ) * exp ζ ≠ 0 := mul_ne_zero (by exact_mod_cast hc) (exp_ne_zero _)
  rw [cpow_def_of_ne_zero hne, log_int_mul hc h0 h1, cutPow, ← exp_add]; congr 1; ring

end QOU.MassTheory.McSpiritRolenModularResurgence
