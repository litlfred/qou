/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Algebra.Order.Ring.Defs

/-!
# The Rydberg binding curve: its polynomial shape over a commutative ring

The universal binding-energy relation of Ferrante, Smith and Rose (`ferrante1981tm`,
NASA TM-82706; `ferrante1984tm`) writes a scaled binding energy as

    E*(a) = −(1 + a) e^(−a),

the Rydberg function (scaled separation `a`, scaled energy `E*`; the fitted length scale is
absorbed into `a` and plays no part here). A function of the form `p(a) e^(−a)` with `p` a
polynomial differentiates to `(p' − p)(a) e^(−a)`, so every derivative of `E*` is again a
polynomial times `e^(−a)`. All the shape of the curve therefore lives in the polynomial part,
and this file proves it over any commutative ring, with no exponential in sight:

* `expShift p = p' − p` is the polynomial part of `d/da (p · e^(−a))`;
* `expShift_rydberg`: for `p = −(1 + X)` it is `X` (the slope factor);
* `expShift_X`: applied again it gives `1 − X` (the curvature factor);
* `rydberg_eval_zero`, `slope_eval_zero`, `curvature_eval_zero`, `curvature_eval_one`: at
  `a = 0` the value factor is `−1`, the slope factor `0` and the curvature factor `1`; the
  curvature factor vanishes at `a = 1`;
* `slope_eval`: the slope factor at `a` is `a` (so it has the sign of `a`);
* `curvature_sign`: over an ordered commutative ring the curvature factor is positive below `a = 1` and negative above it.

The analytic reading (the factor `e^(−a)` is positive, so these are the signs of `E*'` and
`E*''`; the minimum is `−1` at `0`, the curvature there is `1`, the inflection is at `1`) is
`QOU.Transcendental.Molecular.RydbergBindingCurve`.

No measured value enters this file. Owner tap 2026-12-11 ("Yes, add to Transcendental").
-/

set_option autoImplicit false

namespace QOU.Core.RydbergBindingShape

open Polynomial

variable {R : Type*} [CommRing R]

/-- The polynomial part of `d/da (p(a) e^(−a))`: `p' − p`. -/
noncomputable def expShift (p : R[X]) : R[X] := derivative p - p

/-- The polynomial part of the Rydberg function `−(1 + a) e^(−a)`. -/
noncomputable def rydbergPoly : R[X] := -(1 + X)

/-- The slope factor: `d/da (−(1 + a) e^(−a)) = a e^(−a)`. -/
theorem expShift_rydberg : expShift (rydbergPoly : R[X]) = X := by
  simp [expShift, rydbergPoly]

/-- The curvature factor: `d/da (a e^(−a)) = (1 − a) e^(−a)`. -/
theorem expShift_X : expShift (X : R[X]) = 1 - X := by
  simp [expShift]

/-- Second derivative of the Rydberg function, polynomial part: `1 − a`. -/
theorem expShift_expShift_rydberg :
    expShift (expShift (rydbergPoly : R[X])) = 1 - X := by
  rw [expShift_rydberg, expShift_X]

/-- The well depth: the value factor at `a = 0` is `−1`. -/
theorem rydberg_eval_zero : (rydbergPoly : R[X]).eval 0 = -1 := by
  simp [rydbergPoly]

/-- The slope factor vanishes at `a = 0`: the equilibrium. -/
theorem slope_eval_zero : (expShift (rydbergPoly : R[X])).eval 0 = 0 := by
  simp [expShift_rydberg]

/-- The curvature factor at the equilibrium is `1`. -/
theorem curvature_eval_zero : (expShift (expShift (rydbergPoly : R[X]))).eval 0 = 1 := by
  simp [expShift_expShift_rydberg]

/-- The curvature factor vanishes at `a = 1`: the inflection point. -/
theorem curvature_eval_one : (expShift (expShift (rydbergPoly : R[X]))).eval 1 = 0 := by
  simp [expShift_expShift_rydberg]

/-- The slope factor at `a` is `a` itself, so over an ordered ring it has the sign of `a`:
negative inside the equilibrium, positive outside. -/
theorem slope_eval (a : R) : (expShift (rydbergPoly : R[X])).eval a = a := by
  simp [expShift_rydberg]

section Ordered

variable {S : Type*} [CommRing S] [PartialOrder S] [IsStrictOrderedRing S]

/-- The curvature factor is positive for `a < 1` (convex well) and negative for `a > 1`
(concave tail). -/
theorem curvature_sign (a : S) :
    (a < 1 → 0 < (expShift (expShift (rydbergPoly : S[X]))).eval a) ∧
    (1 < a → (expShift (expShift (rydbergPoly : S[X]))).eval a < 0) := by
  simp only [expShift_expShift_rydberg, eval_sub, eval_one, eval_X]
  exact ⟨fun h => sub_pos.mpr h, fun h => sub_neg.mpr h⟩

end Ordered

end QOU.Core.RydbergBindingShape
