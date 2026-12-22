/-
# QOU.QBeta.N1FactorUniqueness

The three load-bearing steps of `qou-cds1` entries 10 / 10b / 10c, as theorems.

Bean `qou-cds1`.  **The mathematics here is not new** — it is the sibling
result landed in PR #6310 (`entry 10c: the functional equation settles
uniqueness — the phase shift is forced, the constant is free`), reached
symbolically there.  This file re-derives nothing; it converts the three steps
the argument rests on from CAS output into machine-checked statements, and one
of them is a step the CAS demonstrably could not perform.

## Why a proof assistant, and not a second CAS run

Entry 10 records that `sympy.simplify` does **not** reduce

    (cos A + cos B)/2 - cos((A+B)/2)·cos((A-B)/2)

to zero for these arguments — it returns a residual of two uncombined cosines —
and that the identity had to be confirmed numerically instead, at 60 dps, with
the entry noting the author was "one step from" reading the residual as a
refutation.  A non-simplification is not a refutation, and 60-dps agreement is
not a proof.  `barMidpoint_eq` below is that identity, exactly.

## What is forced and what is not

The arc's conditions on the `N = 1` factor are: (i) bar-invariance, where bar
acts as `a ↦ δ - a` with `δ = h²/2`; (ii) the log-separable form
`F = φ(a - c(δ))·K(δ)`; (iii) the convention-C limit `F(a, 0) = cos a`, which
fixes `φ = cos` and `c(0) = 0`.

  * `phase_forced` — (i) forces `c ≡ δ/2` modulo `π`.  Stated as an **iff**, so
    it also records that every such `c` genuinely works; the continuity
    argument that picks `k = 0` from `c(0) = 0` is the arc's, not Lean's.
  * `const_free` — for an **arbitrary** `K`, `cos(a - δ/2)·K` is bar-invariant.
    So the residual freedom is real: it is a theorem that the three conditions
    do not pin the constant, not a failure to find the constraint that would.
    PR #6310 measures that freedom at 59694 ppb against a 7.797 ppb target.

What selects `K = cos(δ/2)` is the arc's entry-2 bar-midpoint rule — parsimony,
not derivation.  Nothing here changes that, and `barMidpoint_eq` is exactly the
statement that the rule's output has the forced phase.

## Base ring (§7c)

`ℝ` throughout, and genuinely so: every statement is about `Real.cos` and the
`2π`-periodicity of the reals.  There is no generic-ring content to separate.

Archimedean step: T3 `barMidpoint_eq`. The remaining 7 statement(s) of this file are one per module in the `N1FactorUniqueness/` chain; import `QOU.Transcendental.Nuclear.N1FactorUniqueness.CRuleIsVacuous` for all of them.
-/
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Tactic

namespace QOU.QBeta.N1FactorUniqueness

open Real

/-- The bar action on the D-frame phase: `a ↦ δ - a`, a reflection about `δ/2`.
Under convention C, `δ = 0` and this is the familiar `a ↦ -a`. -/
def barPhase (δ a : ℝ) : ℝ := δ - a

/-- The candidate `N = 1` factor in the log-separable form the arc requires:
a cosine re-centred by `c`, times a phase-independent constant. -/
noncomputable def candidate (c K a : ℝ) : ℝ := Real.cos (a - c) * K

/-- Bar-invariance of a candidate, as a proposition in `a`. -/
def BarInvariant (δ c K : ℝ) : Prop := ∀ a : ℝ, candidate c K (barPhase δ a) = candidate c K a

/-- **The bar-midpoint identity — the step `sympy.simplify` would not do.**

`(cos a + cos(δ - a))/2 = cos(a - δ/2) · cos(δ/2)`, exactly, for all real `a`
and `δ`.  Entry 10 verified this at 60 dps after the CAS returned a non-zero
residual; it is an identity, and this is the proof. -/
theorem barMidpoint_eq (δ a : ℝ) :
    (Real.cos a + Real.cos (barPhase δ a)) / 2 = Real.cos (a - δ / 2) * Real.cos (δ / 2) := by
  unfold barPhase
  rw [Real.cos_add_cos]
  have h1 : (a + (δ - a)) / 2 = δ / 2 := by ring
  have h2 : (a - (δ - a)) / 2 = a - δ / 2 := by ring
  rw [h1, h2]
  ring

end QOU.QBeta.N1FactorUniqueness
