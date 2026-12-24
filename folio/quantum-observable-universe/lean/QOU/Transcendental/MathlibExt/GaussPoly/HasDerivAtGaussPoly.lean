/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.Calculus.Deriv.Polynomial

/-!
# Polynomial times Gaussian: the derivative tower

`gaussPoly a p x = p(x) · e^{−a x²}` for a real polynomial `p`.  Its derivative is again of the
same shape, `gaussPoly a (gaussD a p)`, with the algebraic operator
`gaussD a p = p′ − 2a·X·p` on `ℝ[X]`.  So every derivative of a polynomial-times-Gaussian is
computed inside `ℝ[X]`; the only analytic input is the derivative of `exp`.

This is stage 3 of the 4₁ `1/N` fixed-order cut
(`docs/audits/2026-12-18-fourone-one-over-n-cut-plan.md`): the discrete Gaussian moment sums
`∑ (n−c)^m e^{−a(n−c)²}` are compared with their integrals by composite Euler–Maclaurin, which
needs four derivatives of `x^m e^{−a x²}`.

Archimedean step: T3 hasDerivAt_gaussPoly
-/

namespace MathlibExt

open Real Polynomial

/-- `p(x) · e^{−a x²}`. -/
noncomputable def gaussPoly (a : ℝ) (p : ℝ[X]) (x : ℝ) : ℝ :=
  p.eval x * Real.exp (-a * x ^ 2)

/-- The algebraic derivative operator `p ↦ p′ − 2a·X·p` on `ℝ[X]`. -/
noncomputable def gaussD (a : ℝ) (p : ℝ[X]) : ℝ[X] :=
  derivative p - C (2 * a) * X * p

/-- `(p e^{−a x²})′ = (p′ − 2a x p) e^{−a x²}`. -/
theorem hasDerivAt_gaussPoly (a : ℝ) (p : ℝ[X]) (x : ℝ) :
    HasDerivAt (gaussPoly a p) (gaussPoly a (gaussD a p) x) x := by
  have hq : HasDerivAt (fun y : ℝ => -a * y ^ 2) (-a * (2 * x)) x := by
    have := ((hasDerivAt_id x).pow 2).const_mul (-a)
    simpa using this
  have h := (p.hasDerivAt x).mul hq.exp
  unfold gaussPoly gaussD
  convert h using 1
  simp only [eval_sub, eval_mul, eval_C, eval_X]
  ring

/-- The `k`-th iterate of `gaussD`. -/
noncomputable def gaussDIter (a : ℝ) (p : ℝ[X]) : ℕ → ℝ[X]
  | 0 => p
  | k + 1 => gaussD a (gaussDIter a p k)


end MathlibExt
