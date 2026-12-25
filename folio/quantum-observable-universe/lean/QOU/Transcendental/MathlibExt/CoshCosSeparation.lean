import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# QOU.MathlibExt.CoshCosSeparation — `cosh` and `cos` ratios land on opposite sides of `1`

## What this is for

`docs/canonical-derivation-cheat-sheet.md` §5 records the categorical Weinberg-angle
identity

    `P_W / P_Z = cosh(5 η₀) / cosh(7 η₀) = 0.890836`   against   `cos θ_W = 0.8814`,

a `+1.07 %` deviation, and until 2026-08-30 explained that deviation as *"the
cosh-vs-cos discrepancy"* — the idea being that `q₀` is close enough to `1` that the
hyperbolic ratio is a small perturbation of the trigonometric one.

**That explanation is false, and this file is the reason stated as a theorem rather
than as arithmetic at one point.** For *every* admissible `η` — not just the substrate
value — the two ratios sit on **opposite sides of `1`**:

    `cosh(aη)/cosh(bη) < 1 < cos(aη)/cos(bη)`     for `0 < aη < bη < π/2`.

So swapping `cosh` for `cos` does not perturb the answer by a percent; it moves it
across `1`, in the direction *away* from the SM value `0.8814 < 1`. A residual below
`1` cannot be "the cost of using `cosh`", because `cos` is worse. Measured at the
substrate point, the `cosh ↔ cos` difference is `30.6 %`, against the `1.07 %` being
explained.

The mechanism is the sign of the quadratic term: `cosh x = 1 + x²/2 + …` and
`cos x = 1 − x²/2 + …` disagree at *second* order, so their difference **grows** like
`x²` instead of shrinking. `cos_le_one_le_cosh` below is that fact in the form Mathlib
supports directly.

## What is deliberately not here

The specific decimals — `0.890836`, `1.163849`, `30.6 %`, the `5.11 %` shift in `η₀`
that would make the `cosh` form exact — are numerics at one point, checked at 30
digits with `mpmath`. They are not restated here as Lean theorems: proving a decimal
expansion of `cosh` at a substrate constant needs interval arithmetic and would add no
confidence to the claim that actually does the work, which is the *structural*
separation below. That one holds for the whole admissible range and is what makes the
refutation independent of the value of `q₀`.

Archimedean (ℝ).

Archimedean step: T3 `cosh_div_cosh_lt_one`. The remaining 4 statement(s) of this file are one per module in the `CoshCosSeparation/` chain; import `QOU.Transcendental.MathlibExt.CoshCosSeparation.CosLeOneLeCosh` for all of them.

-/

namespace MathlibExt

open Real

/-- A ratio of `cosh` at increasing nonnegative arguments is below `1`.

Stated with `|a| < |b|` because that is the form `Real.cosh_lt_cosh` takes — `cosh` is
even, so it is the magnitudes that order it. -/
theorem cosh_div_cosh_lt_one {a b : ℝ} (hab : |a| < |b|) :
    Real.cosh a / Real.cosh b < 1 := by
  rw [div_lt_one (Real.cosh_pos b)]
  exact Real.cosh_lt_cosh.mpr hab


end MathlibExt
