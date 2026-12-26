import QOU.FluidDynamics.TwistedQuantumPressure
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.LinearCombination

/-!
# Which traces of the twisted Laplacian see the connection

Ref: [leitner2026] `prop:twisted-discrete-quantum-pressure` (the twisted Laplacian),
`prop:qou-canonical-action` (the action stops at the square of the operator) and
`prop:dirac-power-expansion` (its traced powers).

The connection on a graph is a twist `U` with `U_AB U_BA = 1`. Everything is over a commutative ring.

* `kernel_apply`: `kernel κ U` is the kernel of the twisted Laplacian `tlap κ U`.
* `trace_sq_twist`: the trace of its square does not depend on `U`, on any finite graph. So an action
  of order two has no field energy of the connection.
* On a square with edge weights `κ_i`, twists `U_i`, inverses `V_i` and holonomy
  `H = U₀U₁U₂U₃`: the traces of the first three powers do not depend on the twist
  (`square_trace_one`, `square_trace_two`, `square_trace_three`), and the trace of the fourth is its
  untwisted value plus `4 κ₀κ₁κ₂κ₃ (H + H⁻¹ − 2)` (`square_trace_four`).
* `holonomy_defect`: `H + H⁻¹ − 2 = (H − 1)² H⁻¹`, exactly quadratic in the curvature `H − 1`.
* `square_action`: for an action `f₁ tr D + f₂ tr D² + f₃ tr D³ + f₄ tr D⁴` the coefficient of the squared
  curvature is `4 f₄ κ₀κ₁κ₂κ₃`. The choice of `f₄` is the choice of the strength, and `f₄ = 0`
  gives none.

* `trace_sq_module_twist`: for the categorical Dirac operator of a module, a one-form `a` shifts the
  operator by `h r`, with `r` the right multiplication by its contraction. The trace of the square then
  has the terms `2h t(D r) + h² t(r²)`. They depend on `a` at a point, not on its curvature.

Scope: the graph statements are for `tlap`, where the twist is a free variable. The operator read from the
frame coaction has no free connection, so there is nothing there to vary.

Not claimed: a rule that selects `f₄`. The definitions of the paper use `f₂` only.
-/

namespace QOU.Electromagnetism.HolonomyInTraces

open Finset QOU.FluidDynamics.TwistedQuantumPressure

variable {K : Type*} [CommRing K]

section Graph

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- The kernel of the twisted Laplacian. -/
def kernel (κ U : V → V → K) (A B : V) : K := κ A B * U A B - if A = B then ∑ C, κ A C else 0

/-- `kernel κ U` represents `tlap κ U`. -/
theorem kernel_apply (κ U : V → V → K) (a : V → K) (A : V) :
    tlap κ U a A = ∑ B, kernel κ U A B * a B := by
  simp only [tlap, kernel, mul_sub, sub_mul, sum_sub_distrib, ite_mul, zero_mul, sum_ite_eq,
    mem_univ, if_true, sum_mul, mul_assoc]

/-- **The traced square does not see the connection.** A closed walk of two steps retraces its edge,
so the twist cancels. -/
theorem trace_sq_twist (κ U : V → V → K) (h1 : ∀ A, U A A = 1) (hU : ∀ A B, U A B * U B A = 1) :
    ∑ A, ∑ B, kernel κ U A B * kernel κ U B A
      = ∑ A, ∑ B, kernel κ (fun _ _ => 1) A B * kernel κ (fun _ _ => 1) B A := by
  refine sum_congr rfl fun A _ => sum_congr rfl fun B _ => ?_
  by_cases h : A = B
  · subst h; simp [kernel, h1]
  · simp only [kernel, h, Ne.symm h, if_false]
    linear_combination κ A B * κ B A * hU A B

end Graph

/-- **The twist of a module enters the traced square without its curvature.** Here `t` is a linear
cyclic trace on the operators and `D + h r` is the twisted Dirac operator with the same representative
(`prop:module-connection-twist`, item 4). -/
theorem trace_sq_module_twist {E : Type*} [Ring E] [Algebra K E] (t : E →+ K)
    (hs : ∀ (c : K) x, t (c • x) = c * t x) (ht : ∀ x y, t (x * y) = t (y * x)) (D r : E) (h : K) :
    t ((D + h • r) ^ 2) = t (D ^ 2) + 2 * h * t (D * r) + h ^ 2 * t (r ^ 2) := by
  simp only [sq, add_mul, mul_add, map_add, smul_mul_assoc, mul_smul_comm, hs, ht r D]
  ring

/-! ## The square -/

/-- The operator on a square: diagonal `d`, forward steps `κ_i U_i`, backward steps `κ_i V_i`. -/
def sq (d κ U W : Fin 4 → K) (A B : Fin 4) : K :=
  if A = B then d A else if B = A + 1 then κ A * U A else if A = B + 1 then κ B * W B else 0

/-- The product of two kernels. -/
def comp (S T : Fin 4 → Fin 4 → K) (A B : Fin 4) : K := ∑ C, S A C * T C B

/-- The trace of a kernel. -/
def tr (S : Fin 4 → Fin 4 → K) : K := ∑ A, S A A

variable (d κ U W : Fin 4 → K)

/-- The trace does not see the twist. -/
theorem square_trace_one : tr (sq d κ U W) = tr (sq d κ 1 1) := by simp [tr, sq]

/-- The traced square does not see the twist. -/
theorem square_trace_two (h : ∀ i, U i * W i = 1) :
    tr (comp (sq d κ U W) (sq d κ U W)) = tr (comp (sq d κ 1 1) (sq d κ 1 1)) := by
  simp [tr, comp, sq, Fin.sum_univ_four]
  linear_combination 2 * κ 0 ^ 2 * h 0 + 2 * κ 1 ^ 2 * h 1 + 2 * κ 2 ^ 2 * h 2 + 2 * κ 3 ^ 2 * h 3

/-- The traced cube does not see the twist. -/
theorem square_trace_three (h : ∀ i, U i * W i = 1) :
    tr (comp (comp (sq d κ U W) (sq d κ U W)) (sq d κ U W))
      = tr (comp (comp (sq d κ 1 1) (sq d κ 1 1)) (sq d κ 1 1)) := by
  simp [tr, comp, sq, Fin.sum_univ_four]
  linear_combination 3 * (d 0 + d 1) * κ 0 ^ 2 * h 0 + 3 * (d 1 + d 2) * κ 1 ^ 2 * h 1
    + 3 * (d 2 + d 3) * κ 2 ^ 2 * h 2 + 3 * (d 3 + d 0) * κ 3 ^ 2 * h 3

/-- The traced fourth power, in the products `p_i` of the two weights on each edge and the two loops
around the square. -/
theorem square_trace_four_expand (p : Fin 4 → K) (h : ∀ i, κ i * U i * (κ i * W i) = p i) :
    tr (comp (comp (sq d κ U W) (sq d κ U W)) (comp (sq d κ U W) (sq d κ U W)))
      = (d 0 ^ 2 + p 0 + p 3) ^ 2 + (d 1 ^ 2 + p 1 + p 0) ^ 2 + (d 2 ^ 2 + p 2 + p 1) ^ 2
        + (d 3 ^ 2 + p 3 + p 2) ^ 2
        + 2 * ((d 0 + d 1) ^ 2 * p 0 + (d 1 + d 2) ^ 2 * p 1 + (d 2 + d 3) ^ 2 * p 2
          + (d 3 + d 0) ^ 2 * p 3)
        + 2 * (p 0 * p 1 + p 2 * p 3 + p 1 * p 2 + p 3 * p 0)
        + 4 * (κ 0 * κ 1 * κ 2 * κ 3) * (U 0 * U 1 * U 2 * U 3 + W 0 * W 1 * W 2 * W 3) := by
  simp only [← h]
  simp [tr, comp, sq, Fin.sum_univ_four]
  ring

/-- **The traced fourth power sees the holonomy**, and nothing else of the twist. -/
theorem square_trace_four (h : ∀ i, U i * W i = 1) :
    tr (comp (comp (sq d κ U W) (sq d κ U W)) (comp (sq d κ U W) (sq d κ U W)))
      = tr (comp (comp (sq d κ 1 1) (sq d κ 1 1)) (comp (sq d κ 1 1) (sq d κ 1 1)))
        + 4 * (κ 0 * κ 1 * κ 2 * κ 3) * (U 0 * U 1 * U 2 * U 3 + W 0 * W 1 * W 2 * W 3 - 2) := by
  rw [square_trace_four_expand d κ U W (fun i => κ i ^ 2) fun i => by
      linear_combination κ i ^ 2 * h i,
    square_trace_four_expand d κ 1 1 (fun i => κ i ^ 2) fun i => by simp only [Pi.one_apply]; ring]
  simp only [Pi.one_apply]
  ring

/-- **The holonomy term is quadratic in the curvature** `H − 1`. -/
theorem holonomy_defect {H H' : K} (h : H * H' = 1) : H + H' - 2 = (H - 1) ^ 2 * H' := by
  linear_combination (2 - H) * h

/-- An action of order four in the operator, with free coefficients `f`. -/
def actionFour (f : Fin 4 → K) (S : Fin 4 → Fin 4 → K) : K :=
  f 0 * tr S + f 1 * tr (comp S S) + f 2 * tr (comp (comp S S) S)
    + f 3 * tr (comp (comp S S) (comp S S))

/-- **The strength is the free coefficient of the fourth power.** On the square, every action of order
four is its untwisted value plus `4 f₄ κ₀κ₁κ₂κ₃ (H − 1)² H⁻¹`. The coefficients of the lower powers
do not enter. -/
theorem square_action (f : Fin 4 → K) (h : ∀ i, U i * W i = 1) :
    actionFour f (sq d κ U W) = actionFour f (sq d κ 1 1)
      + 4 * f 3 * (κ 0 * κ 1 * κ 2 * κ 3)
        * ((U 0 * U 1 * U 2 * U 3 - 1) ^ 2 * (W 0 * W 1 * W 2 * W 3)) := by
  have hH : U 0 * U 1 * U 2 * U 3 * (W 0 * W 1 * W 2 * W 3) = 1 := by
    rw [show U 0 * U 1 * U 2 * U 3 * (W 0 * W 1 * W 2 * W 3)
        = U 0 * W 0 * (U 1 * W 1) * (U 2 * W 2) * (U 3 * W 3) by ring, h, h, h, h]
    ring
  rw [← holonomy_defect hH]
  simp only [actionFour, square_trace_one d κ U W, square_trace_two d κ U W h,
    square_trace_three d κ U W h, square_trace_four d κ U W h]
  ring

end QOU.Electromagnetism.HolonomyInTraces
