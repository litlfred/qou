import QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic.BoundedOnKzSolution
import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Normed.Ring.InfiniteSum

/-!
# The analytic local solution `G(t) = H(t) · t^A`

Third brick of Step 1 of `docs/audits/2026-10-11-drinfeld-kohno-sl2-via-emvz.md`. From the formal
solution of `QOU.KZ.FuchsianFormal` and the bound of `QOU.KZ.FuchsianConvergence` we build the
**actual solution** of the ODE on an interval `(0, r)`:

  `G(t) = H(t) · exp(log t · A)`,   `H(t) = ∑ t^k H_k`,

and prove `G'(t) = t⁻¹ M(t) G(t)` (`hasDerivAt_solution`), where `M(t) = ∑ t^k M_k`.

## How

* `H(t)` is differentiable termwise on `|t| < r` (`hasDerivAt_series`), by Mathlib's
  `hasDerivAt_tsum_of_isPreconnected` with the dominating series `∑ n s^{n-1} ‖H_n‖`.
* `t H'(t) + H(t) A = M(t) H(t)` (`gauge_series`) is the coefficient identity summed against
  `t^n`, using the Cauchy product in a complete normed algebra.
* `d/dt exp(log t · A) = t⁻¹ A exp(log t · A)`. Note that `A` lands on the **left** of the
  exponential, so `H · (A · E) = (H A) · E` needs no commutation, and the product rule closes.

For the three-point KZ system `M(t) = A − (t/(1−t)) B` (`series_kzM0`), so on `(0,1)`

  `G'(t) = (A/t + B/(t−1)) G(t)`   (`kz_hasDerivAt`),

with `G = H · t^A` normalised at `0`. By the symmetry `t ↦ 1 − t` (swap `A ↔ B`) the same theorem
gives the solution normalised at `1`. These two solutions are the input to the associator
`Φ_KZ = G₁(t)⁻¹ G₀(t)`.

## Not here

Invertibility of `G`, `t`-independence of `G₁⁻¹ G₀` (hence `Φ_KZ`), hexagon and pentagon.
Base: complete normed `ℝ`-algebra (archimedean by necessity: this is the analytic step). Sorry-free.

-- Ref: [leitner2026] docs/audits/2026-10-11-drinfeld-kohno-sl2-via-emvz.md §2 Step 1, §5

This file is split into a chain under `FuchsianAnalytic/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; the steps after it import it, so import the chain end for the whole file.
Names and namespaces are unchanged.

-/

namespace QOU.KZ.FuchsianAnalytic

open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence

variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

/-- The sum `H(t) = ∑ t^k H_k`. -/
noncomputable def series (H : ℕ → R) (t : ℝ) : R := ∑' k, t ^ k • H k
end QOU.KZ.FuchsianAnalytic
  · simp [kzM0]
