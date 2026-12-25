import QOU.Transcendental.Zeta.IntegerFunctionalEquation
import MathlibExt.ZetaInvolutionParity
import Mathlib.NumberTheory.LSeries.HurwitzZetaValues

/-!
# `IntegerFunctionalEquation`, step 2 of 4: `riemannZeta_one_sub_two_mul`

Split from `QOU.Transcendental.Zeta.IntegerFunctionalEquation` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `IntegerFunctionalEquation.lean`, which holds step 1.

Archimedean step: T2 riemannZeta_one_sub_two_mul
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.IntegerFunctionalEquation
open Complex Nat Real ZetaInvolutionParity

/-- `ζ(1 − 2m)` for `m ≥ 1` is the rational number `−B_{2m}/(2m)`. -/
theorem riemannZeta_one_sub_two_mul (n : ℕ) :
    riemannZeta (1 - 2 * ((n + 1 : ℕ) : ℂ)) = (zetaOneSubTwoMul (n + 1) : ℂ) := by
  have h : (1 : ℂ) - 2 * ((n + 1 : ℕ) : ℂ) = -((2 * n + 1 : ℕ) : ℂ) := by push_cast; ring
  rw [h, riemannZeta_neg_nat_eq_bernoulli, zetaOneSubTwoMul]
  have h2 : 2 * n + 1 + 1 = 2 * (n + 1) := by ring
  rw [h2, pow_succ, pow_mul]
  push_cast
  have : ((n : ℂ) + 1) ≠ 0 := by exact_mod_cast Nat.succ_ne_zero n
  have h3 : (2 * (n : ℂ) + 1 + 1) = 2 * ((n : ℂ) + 1) := by ring
  rw [h3]
  field_simp
  simp

end QOU.Transcendental.Zeta.IntegerFunctionalEquation
