import QOU.Core.NewtonDifference
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.Normed.Field.Basic
import Mathlib.Analysis.Complex.Basic

/-!
# `PolyGrowth f C i`: `‖Δ_n f‖ ≤ C (n+1)^i` for all `n`

The hypothesis of the Hasse control results. With `i = 0` and `f k = (k+1)^{−s}` it is the uniform
Mellin bound `‖Δ_n(s)‖ ≤ Γ(Re s)/‖Γ(s)‖` (now in fsh-guts, `retired-lean/hasse-mellin-route-2026-12-07`).
Since 2026-12-07 neither the convergence of the Hasse series nor the continuation of `ζ` uses
it: both go through Sondow's bound and Euler's transform. These modules remain valid results.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Core.HasseControl

open QOU.Core.NewtonDifference Finset

/-- Polynomial growth of the forward differences of `f`. -/
def PolyGrowth (f : ℕ → ℂ) (C : ℝ) (i : ℕ) : Prop :=
  ∀ n : ℕ, ‖fwdDiff n f‖ ≤ C * ((n : ℝ) + 1) ^ i


end QOU.Transcendental.Core.HasseControl
