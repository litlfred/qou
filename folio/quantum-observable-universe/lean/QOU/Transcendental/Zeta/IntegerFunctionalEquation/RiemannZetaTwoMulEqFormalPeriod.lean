import QOU.Transcendental.Zeta.IntegerFunctionalEquation.RiemannZetaOneSubTwoMul
import MathlibExt.ZetaInvolutionParity
import Mathlib.NumberTheory.LSeries.HurwitzZetaValues

/-!
# `IntegerFunctionalEquation`, step 3 of 4: `riemannZeta_two_mul_eq_formalPeriod`

Split from `QOU.Transcendental.Zeta.IntegerFunctionalEquation` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `IntegerFunctionalEquation.lean`, which holds step 1.

Archimedean step: T2 riemannZeta_two_mul_eq_formalPeriod
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.IntegerFunctionalEquation
open Complex Nat Real ZetaInvolutionParity

/-- **The integer functional equation.** For `m ≥ 1`,
`ζ(2m) = ζ(1 − 2m) · (2πi)^{2m} / (2 · (2m−1)!)`. -/
theorem riemannZeta_two_mul_eq_formalPeriod (n : ℕ) :
    riemannZeta (2 * ((n + 1 : ℕ) : ℂ)) =
      riemannZeta (1 - 2 * ((n + 1 : ℕ) : ℂ)) * (2 * π * I) ^ (2 * (n + 1))
        / (2 * ((2 * n + 1)! : ℂ)) := by
  rw [riemannZeta_one_sub_two_mul, riemannZeta_two_mul_nat (Nat.succ_ne_zero n),
    zetaOneSubTwoMul]
  have h1 : 2 * (n + 1) - 1 = 2 * n + 1 := by omega
  have h2 : (2 * (n + 1))! = (2 * n + 2) * (2 * n + 1)! := by
    rw [show 2 * (n + 1) = (2 * n + 1) + 1 by ring, factorial_succ]
  have hI : (2 * (π : ℂ) * I) ^ (2 * (n + 1)) = (-1) ^ (n + 1) * 2 * 2 ^ (2 * n + 1) * (π : ℂ) ^ (2 * (n + 1)) := by
    rw [mul_pow, mul_pow, pow_mul I, I_sq, show 2 * (n + 1) = (2 * n + 1) + 1 by ring, pow_succ]
    ring
  rw [hI, h1, h2]
  have hf : ((2 * n + 1)! : ℂ) ≠ 0 := by exact_mod_cast factorial_ne_zero _
  have hn : ((n : ℂ) + 1) ≠ 0 := by exact_mod_cast Nat.succ_ne_zero n
  push_cast
  rw [pow_succ (-1 : ℂ) (n + 1)]
  field_simp

end QOU.Transcendental.Zeta.IntegerFunctionalEquation
