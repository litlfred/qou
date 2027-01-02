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

The single theorem `rydberg_shape` states, as one archimedean step:

* `E*' = a e^(−a)` and `E*'' = (1 − a) e^(−a)` (as `deriv` identities);
* `E*(0) = −1`, `E*'(0) = 0`, `E*''(0) = 1`, `E*''(1) = 0`;
* `E*(a) ≥ −1` for every real `a`, with equality exactly at `a = 0`.

So the well depth is `1`, the equilibrium is `a = 0`, the curvature there is `1`, and the
inflection point (largest restoring force) is `a = 1`. The polynomial shadows of the two
derivative identities are `QOU.Core.RydbergBindingShape.expShift_rydberg` and `expShift_X`.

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

/-- **The shape of the Rydberg binding curve** (one archimedean step, `Real.add_one_le_exp`). -/
theorem rydberg_shape :
    deriv rydberg = rydbergSlope ∧ deriv rydbergSlope = rydbergCurv ∧
    rydberg 0 = -1 ∧ rydbergSlope 0 = 0 ∧ rydbergCurv 0 = 1 ∧ rydbergCurv 1 = 0 ∧
    (∀ a : ℝ, -1 ≤ rydberg a) ∧ (∀ a : ℝ, rydberg a = -1 ↔ a = 0) := by
  have hexp : ∀ a : ℝ, HasDerivAt (fun x => exp (-x)) (-exp (-a)) a := fun a => by
    simpa using (hasDerivAt_neg a).exp
  have hd1 : ∀ a : ℝ, HasDerivAt rydberg (rydbergSlope a) a := fun a => by
    have h1 : HasDerivAt (fun x : ℝ => -(1 + x)) (-1) a :=
      ((hasDerivAt_id' a).const_add 1).neg
    have h := h1.mul (hexp a)
    convert h using 1
    · funext x; simp only [rydberg, Pi.mul_apply] <;> ring
    · simp only [rydbergSlope]; ring
  have hd2 : ∀ a : ℝ, HasDerivAt rydbergSlope (rydbergCurv a) a := fun a => by
    have h := (hasDerivAt_id a).mul (hexp a)
    convert h using 1
    · funext x; simp only [rydbergSlope, Pi.mul_apply, id_eq] <;> ring
    · simp only [rydbergCurv, id_eq]; ring
  have hz : rydberg 0 = -1 := by simp [rydberg]
  have hle : ∀ a : ℝ, -1 ≤ rydberg a := fun a => by
    have hpos : 0 < exp (-a) := exp_pos _
    have h : (1 + a) * exp (-a) ≤ 1 := by
      have h1 : 1 + a ≤ exp a := by linarith [add_one_le_exp a]
      calc (1 + a) * exp (-a) ≤ exp a * exp (-a) := mul_le_mul_of_nonneg_right h1 hpos.le
        _ = 1 := by rw [← exp_add]; simp
    simp only [rydberg, neg_mul]
    linarith
  have hiff : ∀ a : ℝ, rydberg a = -1 ↔ a = 0 := fun a => by
    constructor
    · intro h
      have h' : (1 + a) * exp (-a) = 1 := by
        simp only [rydberg, neg_mul] at h; linarith
      have h2 : 1 + a = exp a := by
        have := congrArg (· * exp a) h'
        simp only [mul_assoc, ← exp_add, neg_add_cancel, exp_zero, mul_one, one_mul] at this
        exact this
      by_contra hne
      have := add_one_lt_exp hne
      linarith
    · rintro rfl; exact hz
  exact ⟨funext fun a => (hd1 a).deriv, funext fun a => (hd2 a).deriv, hz,
    by simp [rydbergSlope], by simp [rydbergCurv], by simp [rydbergCurv], hle, hiff⟩

end QOU.Transcendental.Molecular.RydbergBindingCurve
