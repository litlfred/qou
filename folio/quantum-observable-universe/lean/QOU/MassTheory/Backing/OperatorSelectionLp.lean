import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Partial backing for `prop:operator-selection-lp`

**Partial.** The program: minimise `t·x` subject to `Σ xᵢ = N`, `(Gx)ᵢ ≥ 0`,
`xᵢ ≥ −M`. The only structural input is that the basis contains the identity,
`b₀ = 1`, so the first row of the Gram matrix is the cost vector:
`G 0 j = t j`. Proved here, over any ordered commutative ring:

1. every feasible `x` has `t·x ≥ 0` (the objective is bounded below by its own
   `i = 0` constraint);
2. weak duality: for `y₀` free, `y, w ≥ 0` with `y₀ + Σᵢ Gᵢⱼ yᵢ + wⱼ = tⱼ`,
   every feasible `x` has `N·y₀ − M·Σ w ≤ t·x`;
3. `(y₀, y, w) = (0, e₀, 0)` is dual-feasible with value `0`;
4. if some feasible `x*` has `t·x* = 0`, it is a minimiser, the primal optimum
   equals the dual value `0` of the certificate in 3, and every dual-feasible
   point with `w = 0` has `N·y₀ ≤ 0`.

NOT proved: that a feasible point with `t·x = 0` exists (the statement's
"optimal value is identically zero whenever feasible"), the general LP strong
duality theorem, and the `n = 3` vertex count.
-/

namespace QOU.MassTheory.Backing.OperatorSelectionLp

open Finset

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {d : ℕ}

/-- Primal feasibility. -/
def Feasible (G : Fin (d + 1) → Fin (d + 1) → R) (N M : R) (x : Fin (d + 1) → R) : Prop :=
  (∑ i, x i = N) ∧ (∀ i, 0 ≤ ∑ j, G i j * x j) ∧ (∀ i, -M ≤ x i)

/-- Dual feasibility (equality form, since `x` is free apart from the box). -/
def DualFeasible (G : Fin (d + 1) → Fin (d + 1) → R) (t : Fin (d + 1) → R)
    (y0 : R) (y w : Fin (d + 1) → R) : Prop :=
  (∀ i, 0 ≤ y i) ∧ (∀ j, 0 ≤ w j) ∧ (∀ j, y0 + ∑ i, G i j * y i + w j = t j)

/-- **Partial `prop:operator-selection-lp`** (see the module docstring). -/
-- Ref: [leitner2026] quantum-observable-universe/mass-habiro-plancherel/operator-selection-lp.md
theorem operator_selection_lp_partial (G : Fin (d + 1) → Fin (d + 1) → R)
    (t : Fin (d + 1) → R) (N M : R) (hrow : ∀ j, G 0 j = t j) :
    (∀ x, Feasible G N M x → 0 ≤ ∑ j, t j * x j) ∧
    (∀ y0 y w x, DualFeasible G t y0 y w → Feasible G N M x →
      N * y0 - M * ∑ j, w j ≤ ∑ j, t j * x j) ∧
    (DualFeasible G t 0 (Pi.single 0 1) 0 ∧ N * 0 - M * ∑ j, (0 : Fin (d + 1) → R) j = 0) ∧
    (∀ xs, Feasible G N M xs → ∑ j, t j * xs j = 0 →
      (∀ x, Feasible G N M x → ∑ j, t j * xs j ≤ ∑ j, t j * x j) ∧
      (∀ y0 y, DualFeasible G t y0 y 0 → N * y0 ≤ 0)) := by
  have hobj : ∀ x, Feasible G N M x → 0 ≤ ∑ j, t j * x j := by
    intro x hx
    simpa [hrow] using hx.2.1 0
  have hweak : ∀ y0 y w x, DualFeasible G t y0 y w → Feasible G N M x →
      N * y0 - M * ∑ j, w j ≤ ∑ j, t j * x j := by
    intro y0 y w x ⟨hy, hw, heq⟩ ⟨hsum, hG, hbox⟩
    have expand : ∑ j, t j * x j
        = y0 * ∑ j, x j + ∑ i, y i * ∑ j, G i j * x j + ∑ j, w j * x j := by
      simp_rw [← heq, add_mul, Finset.sum_add_distrib, Finset.mul_sum, Finset.sum_mul]
      rw [Finset.sum_comm (f := fun j i => G i j * y i * x j)]
      congr 1
      · congr 1
        refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring
    have h1 : 0 ≤ ∑ i, y i * ∑ j, G i j * x j :=
      Finset.sum_nonneg fun i _ => mul_nonneg (hy i) (hG i)
    have h2 : -M * ∑ j, w j ≤ ∑ j, w j * x j := by
      rw [Finset.mul_sum]
      exact Finset.sum_le_sum fun j _ => by nlinarith [hw j, hbox j]
    rw [expand, hsum]
    nlinarith
  refine ⟨hobj, hweak, ⟨⟨?_, fun _ => le_rfl, ?_⟩, by simp⟩, ?_⟩
  · intro i
    by_cases h : i = 0
    · subst h; simp
    · simp [h]
  · intro j
    simp [Pi.single_apply, hrow]
  · intro xs hxs h0
    refine ⟨fun x hx => h0 ▸ hobj x hx, fun y0 y hd => ?_⟩
    have := hweak y0 y 0 xs hd hxs
    simpa [h0] using this

end QOU.MassTheory.Backing.OperatorSelectionLp
