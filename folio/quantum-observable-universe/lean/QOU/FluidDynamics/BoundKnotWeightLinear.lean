import QOU.FluidDynamics.HeckeGibbsVolumeFactor
import QOU.FluidDynamics.LatticeBondNoGo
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

/-- **Binding at zero pressure needs a negative weight**, every item of
`prop:bound-state-needs-negative-weight`. (a) The lattice pair weight `W(V) = 1 + (μ - 1) z V⁻¹`: the
condition `V W'(V) = -N W(V)`, and `μ < 0` when it holds. (b) Two Hecke channels `q` and `-q⁻¹`: the
second one is needed. (c) The equilibrium polynomial of the linear weight `X - μ`. -/
theorem bound_state_needs_negative_weight :
    (∀ (μ z N : R) (V : Rˣ),
      ((V : R) * (-(μ - 1) * z * ((V⁻¹ : Rˣ) : R) ^ 2) =
          -N * (1 + (μ - 1) * z * ((V⁻¹ : Rˣ) : R)) ↔ (1 - μ) * (N - 1) * z = N * V) ∧
      ∀ [LinearOrder R] [IsStrictOrderedRing R], 0 ≤ z → z ≤ (V : R) - 1 → 1 ≤ N →
        (V : R) * (-(μ - 1) * z * ((V⁻¹ : Rˣ) : R) ^ 2) =
          -N * (1 + (μ - 1) * z * ((V⁻¹ : Rˣ) : R)) → μ < 0) ∧
    (∀ [LinearOrder R] [IsStrictOrderedRing R] (q : Rˣ) (a b N : R) (k : ℕ), 1 < (q : R) → 0 ≤ a →
      0 ≤ b → a + b = 1 → 0 < N →
      (k : R) * ((a * (q : R) ^ (k + 1) + b * (-((q⁻¹ : Rˣ) : R)) ^ (k + 1)) -
          (a * (q : R) ^ k + b * (-((q⁻¹ : Rˣ) : R)) ^ k)) +
        N * (a * (q : R) ^ k + b * (-((q⁻¹ : Rˣ) : R)) ^ k) = 0 → 0 < b) ∧
    ∀ (n : ℕ) (μ v : R),
      eval v (C ((n + 1 : ℕ) : R) * (X - C μ) + X * derivative (X - C μ)) =
        ((n : R) + 2) * v - ((n : R) + 1) * μ := by
  refine ⟨fun μ z N V => ?_, ?_, B_linear⟩
  · have h := LatticeBondNoGo.bound_condition_iff μ z N (V : R) _ V.mul_inv
    exact ⟨h, fun hz hzV hN hb =>
      LatticeBondNoGo.bound_weight_negative μ z N V hz hzV hN (h.1 hb)⟩
  · intro _ _ q a b N k hq _ hb hab hN h
    refine lt_of_le_of_ne hb fun h0 => ?_
    subst h0
    rw [add_zero] at hab
    subst hab
    exact HeckeGibbsVolumeFactor.single_channel_no_bound_state 1 (q : R) _ N one_pos hq hN k h

end QOU.FluidDynamics.BoundKnotWeightLinear
