import QOU.Transcendental.Zeta.NegativeIntegerAlgebraic
import Mathlib.NumberTheory.LSeries.HurwitzZetaValues
import MathlibExt.NegativePolylogRational

/-!
# `NegativeIntegerAlgebraic`, step 2 of 4: `riemannZeta_neg_nat_eq_constTerm_complex`

Split from `QOU.Transcendental.Zeta.NegativeIntegerAlgebraic` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `NegativeIntegerAlgebraic.lean`, which holds step 1.

Archimedean step: T2 riemannZeta_neg_nat_eq_constTerm_complex
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.NegativeIntegerAlgebraic
open PowerSeries NegativePolylog

/-- The same comparison read in `ℂ⟦h⟧`: `riemannZeta (−k) = coeff_{k+1}(tower ℂ k)`. -/
theorem riemannZeta_neg_nat_eq_constTerm_complex (k : ℕ) :
    riemannZeta (-k) = coeff (k + 1) (tower ℂ k) := by
  rw [tower_constTerm, riemannZeta_neg_nat_eq_bernoulli]

end QOU.Transcendental.Zeta.NegativeIntegerAlgebraic
