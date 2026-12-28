import QOU.Transcendental.InformationTheory.UniversalGates.CircuitGroup

/-!
# The operator of a circuit

Y. Shi, Both Toffoli and controlled-NOT need little help to do universal quantum computation,
Quantum Inf. Comput. 3 (2003), 84–92, arXiv:quant-ph/0205115v2.

Archimedean step: T3 `prod_gateU'_apply`
-/

set_option autoImplicit false

open scoped BigOperators

open MathlibExt.RealKernel

namespace QOU.InformationTheory.ToffoliHadamard.Universal

variable {k n : ℕ}

/-- The product of the unitaries of a circuit, read backwards, is the circuit. -/
lemma prod_gateU'_apply {G : Set (RealGate ℝ)} (hG : ∀ g ∈ G, IsOrthogonal g.kernel)
    (C : Circuit G n) (v : WireSpace n) :
    ((C.reverse.map (gateU' hG)).prod : unitary (WireOp n)).1 v = C.eval v := by
  induction C generalizing v with
  | nil => rfl
  | cons g C ih =>
    rw [List.reverse_cons, List.map_append, List.prod_append, Circuit.eval_cons,
      show applyRealOp g.kernel v = op g.kernel v from rfl, ← ih]
    simp [gateU', opU]

end QOU.InformationTheory.ToffoliHadamard.Universal
