import QOU.Transcendental.InformationTheory.UniversalGates.CircuitGroup

/-!
# A gate on one wire

Y. Shi, Both Toffoli and controlled-NOT need little help to do universal quantum computation,
Quantum Inf. Comput. 3 (2003), 84–92, arXiv:quant-ph/0205115v2.

Archimedean step: T3 `exists_wire_mem`
-/

set_option autoImplicit false

open scoped BigOperators

open MathlibExt.RealKernel

namespace QOU.InformationTheory.ToffoliHadamard.Universal

variable {n : ℕ} {G : Set (RealGate ℝ)}

/-- A gate on one wire of a circuit belongs to the closed group. -/
lemma exists_wire_mem (hG : ∀ g ∈ G, IsOrthogonal g.kernel) {S : Bool → Bool → ℝ}
    (hS : oneGate S ∈ G) (i : Fin n) :
    ∃ u ∈ circuitGroup hG n, (u : WireOp n) = op (wireKernel S i) :=
  ⟨_, gateU'_mem hG ⟨oneGate S, hS, ⟨fun _ => i, fun _ _ _ => Subsingleton.elim (α := Fin 1) _ _⟩⟩,
    congrArg op (place_one S fun _ => i)⟩

end QOU.InformationTheory.ToffoliHadamard.Universal
