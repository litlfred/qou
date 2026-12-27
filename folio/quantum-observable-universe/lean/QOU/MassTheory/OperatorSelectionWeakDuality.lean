/-
Weak duality and complementary slackness for the operator-selection LP
(bean qou-skf0; sketch `prf:frobenius-self-duality-forces-lp-dual-extraction`,
Steps 3–4).

The primal, with functionals `V → K` into an ordered commutative ring (the sketch takes
`V = TL_n(q)` and the functionals `x ↦ τ(a · x)`). The statements need no linearity
and no structure on `V`, so they hold for linear functionals on a module in particular:
  minimise `cost x` subject to `one x = n` and `g i x ≥ 0` for each block `i`.
A dual point is `(u₀, u)` with `u ≥ 0` and
  `cost = u₀ • one + Σ u i • g i + s`,
where the slack functional `s` is nonnegative on primal-feasible points
(the sketch's `u₀ 1 + Σ u_λ π_λ ≼_τ Θ`).

Proved here: weak duality `n u₀ ≤ cost x`, and the characterisation of equality
by complementary slackness, which is the shadow-price reading of `u`.
Strong duality (existence of a dual point attaining the primal optimum) is not
proved: Mathlib at this pin has the geometric Farkas lemma for cones in Hilbert
space, not finite-dimensional LP strong duality.
-/
import Mathlib.Algebra.BigOperators.Pi
import Mathlib.Algebra.Group.Action.Pi
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith

namespace QOU.MassTheory.OperatorSelectionWeakDuality

open Finset

variable {K V ι : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [Fintype ι]

/-- Primal feasibility. -/
def PrimalFeasible (one : V → K) (g : ι → V → K) (n : K) (x : V) : Prop :=
  one x = n ∧ ∀ i, 0 ≤ g i x

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- The cost evaluated at a point, split along a dual decomposition. -/
theorem cost_eq (cost one s : V → K) (g : ι → V → K) (u₀ : K) (u : ι → K)
    (hdual : cost = u₀ • one + ∑ i, u i • g i + s) (x : V) :
    cost x = u₀ * one x + ∑ i, u i * g i x + s x := by
  rw [hdual]
  simp [Finset.sum_apply, smul_eq_mul]

/-- **Weak duality.** -/
theorem weak_duality (cost one s : V → K) (g : ι → V → K) (n u₀ : K) (u : ι → K)
    (hu : ∀ i, 0 ≤ u i) (hdual : cost = u₀ • one + ∑ i, u i • g i + s)
    {x : V} (hx : PrimalFeasible one g n x) (hs : 0 ≤ s x) :
    n * u₀ ≤ cost x := by
  rw [cost_eq cost one s g u₀ u hdual x, hx.1]
  have : 0 ≤ ∑ i, u i * g i x := sum_nonneg fun i _ => mul_nonneg (hu i) (hx.2 i)
  linarith [mul_comm n u₀]

/-- **Complementary slackness.** At a primal-feasible `x` with zero slack, the
primal and dual objectives agree exactly when every active price `u i` sits on
a tight constraint: `u i * g i x = 0` for all `i`. -/
theorem eq_iff_complementary_slackness (cost one s : V → K) (g : ι → V → K)
    (n u₀ : K) (u : ι → K) (hu : ∀ i, 0 ≤ u i)
    (hdual : cost = u₀ • one + ∑ i, u i • g i + s)
    {x : V} (hx : PrimalFeasible one g n x) (hs : s x = 0) :
    cost x = n * u₀ ↔ ∀ i, u i * g i x = 0 := by
  rw [cost_eq cost one s g u₀ u hdual x, hx.1, hs, add_zero, mul_comm u₀ n]
  have hnn : ∀ i ∈ (univ : Finset ι), 0 ≤ u i * g i x :=
    fun i _ => mul_nonneg (hu i) (hx.2 i)
  constructor
  · intro h i
    have h0 : ∑ i, u i * g i x = 0 := by linarith
    exact (sum_eq_zero_iff_of_nonneg hnn).mp h0 i (mem_univ i)
  · intro h
    rw [sum_eq_zero fun i _ => h i]
    rw [add_zero]

/-- A feasible pair with equal objectives is optimal on both sides. -/
theorem optimal_of_eq (cost one s : V → K) (g : ι → V → K) (n u₀ : K) (u : ι → K)
    (hu : ∀ i, 0 ≤ u i) (hdual : cost = u₀ • one + ∑ i, u i • g i + s)
    (hsnn : ∀ y, PrimalFeasible one g n y → 0 ≤ s y)
    {x : V} (heq : cost x = n * u₀) :
    ∀ y, PrimalFeasible one g n y → cost x ≤ cost y := fun y hy =>
  heq ▸ weak_duality cost one s g n u₀ u hu hdual hy (hsnn y hy)

end QOU.MassTheory.OperatorSelectionWeakDuality
