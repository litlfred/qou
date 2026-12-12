import QOU.Transcendental.Zeta.IntegerFunctionalEquation.RiemannZetaTwoMulEqFormalPeriod
import MathlibExt.ZetaInvolutionParity
import Mathlib.NumberTheory.LSeries.HurwitzZetaValues

/-!
# `IntegerFunctionalEquation`, step 4 of 4: `riemannZeta_two_mul_eq_formalZetaEven`

Split from `QOU.Transcendental.Zeta.IntegerFunctionalEquation` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `IntegerFunctionalEquation.lean`, which holds step 1.

Archimedean step: T2 riemannZeta_two_mul_eq_formalZetaEven
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.IntegerFunctionalEquation
open Complex Nat Real ZetaInvolutionParity

/-- **Mathlib's `ζ(2m)` is the formal even value at `P = 2πi`.** -/
theorem riemannZeta_two_mul_eq_formalZetaEven (n : ℕ) :
    riemannZeta (2 * ((n + 1 : ℕ) : ℂ)) = formalZetaEven (2 * π * I) (n + 1) := by
  rw [riemannZeta_two_mul_eq_formalPeriod, riemannZeta_one_sub_two_mul, formalZetaEven_eq]
  simp only [map_div₀, map_mul, map_natCast, map_ofNat, eq_ratCast]
  rw [mul_div_right_comm]

end QOU.Transcendental.Zeta.IntegerFunctionalEquation
