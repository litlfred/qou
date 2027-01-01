/-
  The trapezoid rule with its exact error term — bean `qou-mlgp` (A), gap 1.

  THE MATHLIB GAP.  Mathlib has no quadrature at all: grepping the whole library
  for `trapezoid`, `trapezium`, `quadrature` and Simpson's rule returns nothing.
  It has the fundamental theorem of calculus, integration by parts, and
  `Polynomial.bernoulli`, but no rule for approximating an integral by samples
  and no error estimate for one.  This file adds the first such rule.

  WHAT IS HERE.

    integral_weight                  ∫_a^b (x−a)(b−x) dx = (b−a)³/6
    integral_eq_trapezoid_sub        the EXACT error identity
    abs_trapezoid_sub_integral_le    |trapezoid − ∫| ≤ (b−a)³·M/12  for |f″| ≤ M
    hasDerivAt_log_two_sin           (log(2 sin))′ = cos/sin
    hasDerivAt_cos_div_sin           (cos/sin)′ = −1/sin²
    abs_trapezoid_sub_integral_log_two_sin_le    the instance (A) needs

  The identity is

      ∫_a^b f = ((b−a)/2)·(f(a) + f(b)) − ½·∫_a^b (x−a)(b−x)·f″(x) dx

  exact for every `f ∈ C²`, no asymptotics.  It is the Peano-kernel form of the
  trapezoid rule, with kernel `(x−a)(b−x) ≥ 0`, and the `O(h³)` bound follows by
  pulling `sup|f″|` out against `∫ (x−a)(b−x) = (b−a)³/6`.

  THE PROOF IS ONE APPLICATION OF THE FTC, not two integrations by parts.  With
  `w(x) = (x−a)(b−x)` (so `w(a) = w(b) = 0`, `w′ = a+b−2x`, `w″ = −2`), the
  function

      F := w·f′ − w′·f          satisfies      F′ = w·f″ + 2f

  because the two `w′f′` terms cancel.  So `∫ (w f″ + 2f) = F(b) − F(a)`, and
  `F(b) − F(a) = (b−a)·(f(a) + f(b))` since `w` vanishes at both ends.  Rearrange.

  WHY THIS CORPUS WANTS IT.  `QOU/Knot/KashaevReflectionTrapezoid.lean` proves
  that the reflection collapses `ε_k + ε_{N−1−k}` to exactly the trapezoid
  remainder of `log(2 sin)` on one cell `[θ, θ+h]`.  That identity is proved;
  the resulting `O(h²)` BOUND was asserted in its docstring and not proved,
  because nothing in Mathlib bounds a trapezoid remainder.  This file supplies
  the missing half, and `abs_trapezoid_sub_integral_log_two_sin_le` at the end
  applies it: with `f = log(2 sin)`, `f′ = cos/sin`, `f″ = −1/sin²`, the
  symmetric half of `qou-mlgp` (A)'s error is bounded by `(b−a)³·M/12` with
  `M = sup 1/sin²` on the cell — `O(h³)` per cell, hence `O(h²)` against the
  `1/h` of the expansion, one order better than the `O(1/N)` claimed.  That is
  what leaves all of (A)'s remaining difficulty in the antisymmetric half.

  Neither `(log(2 sin))′` nor `(cos/sin)′` is in Mathlib in this form either;
  both are proved here from the chain and quotient rules.

  -- Ref: [leitner2026] QOU/Knot/KashaevReflectionTrapezoid.lean  (what consumes this)
  -- Ref: [leitner2026] computations/probes/kashaev_reflection_probe.py

Archimedean step: T2 abs_trapezoid_sub_integral_le (the trapezoid rule error).
-/
import QOU.Transcendental.MathlibExt.TrapezoidRule.AbsTrapezoidSubIntegralLogTwoSinLe
import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

/-!

This file is split into a chain under `TrapezoidRule/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; it is the chain end.
Names and namespaces are unchanged.

-/
