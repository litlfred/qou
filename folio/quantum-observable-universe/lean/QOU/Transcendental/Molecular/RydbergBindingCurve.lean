/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Exponential
import QOU.Core.RydbergBindingShape

/-!
# The Rydberg binding curve `E*(a) = −(1 + a) e^(−a)` on the real line

Archimedean step: T2 Real.add_one_le_exp (the exponential tower read at a real point, through
Mathlib's `Real.exp`; used for the global bound and for the derivative of `e^(−a)`).

This is the analytic reading of `QOU.Core.RydbergBindingShape`, where every algebraic fact is
proved over a commutative ring. The scaled universal binding-energy relation of Ferrante,
Smith and Rose (`ferrante1981tm`, `ferrante1984tm`; the scaling itself is empirical and is
not formalised) is

    E*(a) = −(1 + a) e^(−a).

* `hasDerivAt_rydberg`: `E*'(a) = a e^(−a)`;
* `hasDerivAt_rydbergSlope`: `(a e^(−a))' = (1 − a) e^(−a)`, so `E*''(a) = (1 − a) e^(−a)`;
* `rydberg_zero`: `E*(0) = −1`;
* `neg_one_le_rydberg`: `E*(a) ≥ −1` for every real `a`, with equality only at `a = 0`
  (`rydberg_eq_neg_one_iff`): the well depth is `1` and the equilibrium is `a = 0`;
* `rydbergCurv_zero`, `rydbergCurv_one`: the curvature at the equilibrium is `1` and the
  curvature vanishes at `a = 1` (the inflection point, where the restoring force is largest).

These are properties of a function, not of any molecule: the claim that real binding curves
collapse onto it is the cited, empirical part and stays out of every proof. No measured value
enters this file. Owner tap 2026-12-11 ("Yes, add to Transcendental").
-/

set_option autoImplicit false

noncomputable section

namespace QOU.Transcendental.Molecular.RydbergBindingCurve

open Real

/-- The scaled Rydberg (UBER) binding curve `E*(a) = −(1 + a) e^(−a)`. -/
def rydberg (a : ℝ) : ℝ := -(1 + a) * exp (-a)

/-- Its derivative `a e^(−a)`. -/
def rydbergSlope (a : ℝ) : ℝ := a * exp (-a)

/-- Its second derivative `(1 − a) e^(−a)`. -/
def rydbergCurv (a : ℝ) : ℝ := (1 - a) * exp (-a)

theorem hasDerivAt_exp_neg (a : ℝ) : HasDerivAt (fun x => exp (-x)) (-exp (-a)) a := by
  simpa using (hasDerivAt_neg a).exp

/-- `E*'(a) = a e^(−a)`; its polynomial part is `QOU.Core.RydbergBindingShape.expShift_rydberg`. -/
theorem hasDerivAt_rydberg (a : ℝ) : HasDerivAt rydberg (rydbergSlope a) a := by
  have h1 : HasDerivAt (fun x : ℝ => -(1 + x)) (-1) a := by
    exact ((hasDerivAt_id' a).const_add 1).neg
  have h := h1.mul (hasDerivAt_exp_neg a)
  convert h using 1
  simp only [rydbergSlope]
  ring

/-- `(a e^(−a))' = (1 − a) e^(−a)`; polynomial part `QOU.Core.RydbergBindingShape.expShift_X`. -/
theorem hasDerivAt_rydbergSlope (a : ℝ) : HasDerivAt rydbergSlope (rydbergCurv a) a := by
  have h := (hasDerivAt_id a).mul (hasDerivAt_exp_neg a)
  convert h using 1
  simp only [rydbergCurv, id]
  ring

theorem deriv_rydberg : deriv rydberg = rydbergSlope :=
  funext fun a => (hasDerivAt_rydberg a).deriv

theorem deriv_rydbergSlope : deriv rydbergSlope = rydbergCurv :=
  funext fun a => (hasDerivAt_rydbergSlope a).deriv

/-- The well depth: `E*(0) = −1`. -/
theorem rydberg_zero : rydberg 0 = -1 := by
  simp [rydberg]

/-- The equilibrium: `E*'(0) = 0`. -/
theorem rydbergSlope_zero : rydbergSlope 0 = 0 := by
  simp [rydbergSlope]

/-- The curvature at the equilibrium is `1`. -/
theorem rydbergCurv_zero : rydbergCurv 0 = 1 := by
  simp [rydbergCurv]

/-- The inflection point: the curvature vanishes at `a = 1`. -/
theorem rydbergCurv_one : rydbergCurv 1 = 0 := by
  simp [rydbergCurv]

/-- `E*(a) ≥ −1` for all real `a`: since `e^a ≥ 1 + a`, `(1 + a) e^(−a) ≤ 1`. -/
theorem neg_one_le_rydberg (a : ℝ) : -1 ≤ rydberg a := by
  have hpos : 0 < exp (-a) := exp_pos _
  have h : (1 + a) * exp (-a) ≤ 1 := by
    have h1 : 1 + a ≤ exp a := by linarith [add_one_le_exp a]
    calc (1 + a) * exp (-a) ≤ exp a * exp (-a) := mul_le_mul_of_nonneg_right h1 hpos.le
      _ = 1 := by rw [← exp_add]; simp
  simp only [rydberg, neg_mul]
  linarith

/-- The minimum `−1` is attained only at `a = 0`. -/
theorem rydberg_eq_neg_one_iff (a : ℝ) : rydberg a = -1 ↔ a = 0 := by
  constructor
  · intro h
    have hpos : 0 < exp (-a) := exp_pos _
    have h' : (1 + a) * exp (-a) = 1 := by
      simp only [rydberg, neg_mul] at h; linarith
    have h2 : 1 + a = exp a := by
      have := congrArg (· * exp a) h'
      simp only [mul_assoc, ← exp_add, neg_add_cancel, exp_zero, mul_one, one_mul] at this
      exact this
    by_contra hne
    have := add_one_lt_exp hne
    linarith
  · rintro rfl; exact rydberg_zero

end QOU.Transcendental.Molecular.RydbergBindingCurve
