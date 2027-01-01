import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import QOU.Core.HeckeTowerRates

/-!
# The heat equation on the blocks of a Hecke algebra: a solution without weights

Bean `qou-zljf`. Let `e i` be finitely many orthogonal idempotents with sum `1` in a normed algebra, such as
the block projections of `H_n(q)`, and let `Δ = ∑ μ i • e i`. Then `u t = ∑ exp (-(t μ i)) • (e i * u₀)` solves
`u' = -Δ u` and has `u 0 = u₀`.

So the decomposition of `conj:q-heat-kernel-spectral-decomposition` holds on `H_n(q)` for every `n`, with
the weight `1` in place of `d_λ(q)`. By `HeckeTowerRates.weights_are_one` no other weight is possible.

Archimedean step: T1 heat_solution
-/

set_option autoImplicit false

namespace QOU.Core.HeckeTowerRates

open Finset Real

variable {B ι : Type*} [NormedRing B] [NormedAlgebra ℝ B] [Fintype ι] [DecidableEq ι]

/-- The solution. -/
noncomputable def heat (μ : ι → ℝ) (e : ι → B) (u₀ : B) (t : ℝ) : B :=
  ∑ i, exp (-(t * μ i)) • (e i * u₀)

/-- **It solves the heat equation, and starts at `u₀`.** -/
theorem heat_solution (μ : ι → ℝ) (e : ι → B) (ho : ∀ i j, e i * e j = if i = j then e i else 0)
    (h1 : ∑ i, e i = 1) (u₀ : B) :
    heat μ e u₀ 0 = u₀ ∧ ∀ t, HasDerivAt (heat μ e u₀) (-(blockOp μ e * heat μ e u₀ t)) t := by
  constructor
  · simp [heat, ← sum_mul, h1]
  · intro t
    have d : ∀ i ∈ (univ : Finset ι), HasDerivAt (fun t : ℝ => exp (-(t * μ i)) • (e i * u₀))
        ((exp (-(t * μ i)) * -(1 * μ i)) • (e i * u₀)) t := fun i _ =>
      (((hasDerivAt_id t).mul_const (μ i)).neg.exp).smul_const _
    have s := HasDerivAt.fun_sum d
    refine s.congr_deriv (Eq.symm ?_)
    rw [heat, mul_sum, ← sum_neg_distrib]
    refine sum_congr rfl fun i _ => ?_
    rw [mul_smul_comm, ← mul_assoc, blockOp_mul_idem μ e ho, smul_mul_assoc, smul_smul, ← neg_smul]
    congr 1
    ring

#print axioms heat_solution
end QOU.Core.HeckeTowerRates
