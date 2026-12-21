import QOU.Nuclear.BarEvenJet
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Add

/-!
# The real instance of `FixedPointJet` (archimedean half of `BarEvenJet`, split per §7c)

The analysis is exactly two facts: the product rule, so that `f ↦ f(1) + f'(1) ε` is a ring
map, and `(q⁻¹)′(1) = −1`, so that the bar involution acts on the tangent by `−1`.

Archimedean step: T3 `hasDerivAt_inv_one`. The remaining 2 statement(s) of this file are one per module in the `BarEvenJetArchimedean/` chain; import `QOU.Transcendental.Nuclear.BarEvenJetArchimedean.DerivAtOneEqZeroOfBarEvenPrime` for all of them.

-/

namespace QOU.QBeta.BarEvenJet

open DualNumber TrivSqZeroExt


/-- Real functions differentiable at `1`, as a subring of `ℝ → ℝ`. -/
def diffAtOne : Subring (ℝ → ℝ) where
  carrier := {f | DifferentiableAt ℝ f 1}
  mul_mem' := fun ha hb => ha.mul hb
  one_mem' := differentiableAt_const _
  add_mem' := fun ha hb => ha.add hb
  zero_mem' := differentiableAt_const _
  neg_mem' := fun ha => ha.neg

theorem hasDerivAt_inv_one : HasDerivAt (fun x : ℝ => x⁻¹) (-1) 1 := by
  simpa using hasDerivAt_inv (one_ne_zero (α := ℝ))


end QOU.QBeta.BarEvenJet
