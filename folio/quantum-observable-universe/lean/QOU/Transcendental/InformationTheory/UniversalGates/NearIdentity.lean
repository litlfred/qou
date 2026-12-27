import QOU.Transcendental.InformationTheory.UniversalGates.ManyWires
import QOU.Transcendental.InformationTheory.UniversalGates.OpenGroup

/-!
# Operators near the identity

Y. Shi, Both Toffoli and controlled-NOT need little help to do universal quantum computation,
Quantum Inf. Comput. 3 (2003), 84–92, arXiv:quant-ph/0205115v2.

Archimedean step: T3 `exists_ball`
-/

set_option autoImplicit false

open scoped BigOperators

open MathlibExt.RealKernel

namespace QOU.InformationTheory.ToffoliHadamard.Universal

variable {k n : ℕ}

/-- On enough wires, the closed group contains every operator near the identity. -/
theorem exists_ball {G : Set (RealGate ℝ)} (hG : ∀ g ∈ G, IsOrthogonal g.kernel) {l : ℕ}
    (hl : 2 ≤ l) (hln : l ≤ n) (h : ∀ κ : BitVec l → BitVec l → ℝ, (∀ x y, κ x y = -κ y x) →
      κ ∈ tangentKernels (circuitGroup hG l)) :
    ∃ r : ℝ, 0 < r ∧ ∀ u : unitary (WireOp n), ‖(u : WireOp n) - 1‖ ≤ r →
      u ∈ circuitGroup hG n := by
  refine exists_ball_of_tangent (Subgroup.isClosed_topologicalClosure _) fun X hX => ?_
  have := full_of_few hG hl hln h (κ := op.symm X) (by
    intro x y
    have h1 : op (fun x y => op.symm X y x) = op ((-1 : ℝ) • op.symm X) := by
      rw [← star_op, map_smul, op.apply_symm_apply, hX, neg_one_smul]
    have := congrFun (congrFun (op.injective h1) y) x
    simpa using this)
  change op (op.symm X) ∈ tangentSpace (circuitGroup hG n) at this
  rw [op.apply_symm_apply] at this
  exact this

end QOU.InformationTheory.ToffoliHadamard.Universal
