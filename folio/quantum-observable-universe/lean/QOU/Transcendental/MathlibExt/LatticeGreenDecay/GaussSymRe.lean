import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Defs
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousDot
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousSq
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.Complex.Trigonometric

/-!
# `gaussSym_re`

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 gaussSym_re
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open Real

variable {ι : Type*} [Fintype ι]

/-- The real part of the quadratic part. -/
theorem gaussSym_re (S : Finset (ι → ℤ)) (w : (ι → ℤ) → ℝ) (k η : ι → ℝ) :
    (gaussSym S w k η).re = 2 * π ^ 2 * (∑ e ∈ S, w e * dot e k ^ 2 - ∑ e ∈ S, w e * dot e η ^ 2) := by
  rw [gaussSym, Complex.re_sum, ← Finset.sum_sub_distrib, Finset.mul_sum]
  refine Finset.sum_congr rfl fun e _ => ?_
  have : freq e k η ^ 2 / 2 = ((2 * π ^ 2 * (dot e k ^ 2 - dot e η ^ 2) : ℝ) : ℂ)
      + ((4 * π ^ 2 * (dot e k * dot e η) : ℝ) : ℂ) * Complex.I := by
    rw [freq]; push_cast
    linear_combination (2 * (π : ℂ) ^ 2 * (((dot e η : ℝ) : ℂ) : ℂ) ^ 2) * Complex.I_sq
  rw [this, Complex.re_ofReal_mul, Complex.add_re, Complex.ofReal_re, Complex.re_ofReal_mul,
    Complex.I_re]
  ring

end LatticeGreenDecay
