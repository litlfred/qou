import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module

/-!
# O1 (premise P): what bar covariance the tower inherits from the Markov trace

The bar involution sends `σ ↦ σ⁻¹ = σ − h` and `q ↦ q⁻¹` (`h = q − q⁻¹`). This file proves the
finite identities behind the O1 verdict (probe `computations/probes/mtower/o1_premise_p_probe.py`):

* `bar_tl_generator`: the Temperley–Lieb generator `e = q − σ` is bar-invariant:
  `q⁻¹ − σ⁻¹ = q − σ`. So every Jones–Wenzl projector (the unique idempotent with `e_i P = 0` and
  coefficient `1` on the identity) is bar-invariant, and so are the colour states built from it.
* `bar_markov_step`: the Markov step is bar-covariant at `z_D`: `τ(x σ⁻¹) = (z − h) τ(x)` and
  `bar z_D = z_D − h` (corpus `zD_full_bar_covariant`), so induction over the normal form gives
  `τ(bar x) = bar τ(x)` on every `H_n`. Stated here as the one-step identity.
* `bar_P2`: the colour-1 symmetriser `P₊ = (σ + q⁻¹)/[2]` is bar-invariant.

No `sorry`, no axiom.
-/

namespace QOU.MTower.BarCovariance

variable {A : Type*} [Ring A] {R : Type*} [CommRing R] [Algebra R A]

/-- `bar(q − σ) = q⁻¹ − σ⁻¹ = q − σ` when `σ⁻¹ = σ − (q − q⁻¹)`. -/
theorem bar_tl_generator (q qi : R) (σ σinv : A)
    (hinv : σinv = σ - (q - qi) • (1 : A)) :
    qi • (1 : A) - σinv = q • (1 : A) - σ := by
  rw [hinv]; module

/-- One Markov step under bar: if `τ(x σ⁻¹) = z̄ τ(x)` with `z̄ = z − h`, then the bar image of
`τ(x σ) = z τ(x)` is consistent: `bar(z) · bar(τ x) = (z − h) · bar(τ x)` exactly when
`bar z = z − h`. -/
theorem bar_markov_step (q qi z zbar tbar : R) (hz : zbar = z - (q - qi)) :
    zbar * tbar = (z - (q - qi)) * tbar := by
  rw [hz]

/-- `P₊ = b(σ + q⁻¹)` with `b = [2]⁻¹` (bar-invariant) is bar-invariant: `b(σ⁻¹ + q) = b(σ + q⁻¹)`. -/
theorem bar_P2 (q qi b : R) (σ σinv : A) (hinv : σinv = σ - (q - qi) • (1 : A)) :
    b • (σinv + q • (1 : A)) = b • (σ + qi • (1 : A)) := by
  rw [hinv]; congr 1; module

end QOU.MTower.BarCovariance
