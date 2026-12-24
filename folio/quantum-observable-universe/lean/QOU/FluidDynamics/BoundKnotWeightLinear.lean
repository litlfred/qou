import QOU.FluidDynamics.BoundKnotEquilibriumDerivatives
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Polynomial.Eval.Defs

/-!
# Place 1: the simplest bound weight W = X - μ, and its equilibrium volume

Issue (new, diatomic bound weight). Generic commutative ring, no measured value.
Class `DiatomicWeightIsChannelSum` (OPEN, no instance): the weight `W` of a bonded strand pair is
the Hecke-channel sum. This file proves only what a one-parameter weight `W = X - C μ` implies:
the equilibrium volume is `(n+1) μ / (n+2)`, a pure number times `μ`, with no atom-dependent
input other than the strand count `n`. So a channel-only weight gives ONE molecule-independent
length per strand count.
-/

set_option autoImplicit false

open Polynomial QOU.FluidDynamics.BoundKnotEquilibriumDerivatives

namespace QOU.FluidDynamics.BoundKnotWeightLinear

variable {R : Type*} [CommRing R]

/-- For `W = X - μ`, `B n W = (n+2) X - (n+1) μ`. -/
theorem B_linear (n : ℕ) (μ : R) (v : R) :
    eval v (B n (X - C μ)) = ((n : R) + 2) * v - ((n : R) + 1) * μ := by
  unfold B
  simp only [eval_add, eval_mul, eval_sub, eval_X, eval_C, derivative_sub, derivative_X,
    derivative_C, eval_one, sub_zero]
  push_cast
  ring

/-- Equilibrium volume of the linear weight. -/
theorem equilibrium_linear (n : ℕ) (μ v : R) (h : ((n : R) + 2) * v = ((n : R) + 1) * μ) :
    eval v (B n (X - C μ)) = 0 := by
  rw [B_linear]; linear_combination h

/-- OPEN CONJECTURE (no instance): the weight of a bonded strand pair is the Hecke-channel sum
with weights built from `q` alone. -/
class DiatomicWeightIsChannelSum (R : Type*) [CommRing R] (q : R) where
  W : R[X]
  channel_form : ∃ μ : R, W = X - C μ

end QOU.FluidDynamics.BoundKnotWeightLinear
