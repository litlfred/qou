import QOU.Transcendental.InformationTheory.UniversalGates.CircuitGroup

/-!
# A controlled NOT between two wires

Y. Shi, Both Toffoli and controlled-NOT need little help to do universal quantum computation,
Quantum Inf. Comput. 3 (2003), 84–92, arXiv:quant-ph/0205115v2.

Archimedean step: T3 `exists_cnot_mem`
-/

set_option autoImplicit false

open scoped BigOperators

open MathlibExt.RealKernel

namespace QOU.InformationTheory.ToffoliHadamard.Universal

variable {n : ℕ} {G : Set (RealGate ℝ)}

/-- A controlled NOT between any two wires belongs to the closed group. -/
lemma exists_cnot_mem (hG : ∀ g ∈ G, IsOrthogonal g.kernel) (hc : cnotGate ∈ G) {i j : Fin n}
    (hij : i ≠ j) :
    ∃ u ∈ circuitGroup hG n, (u : WireOp n) = op (permKernel (cnotPerm i j)) := by
  have hσ : Function.Injective fun x : Fin 2 => if x = 0 then i else j := by
    intro x y h
    fin_cases x <;> fin_cases y <;> simp_all [hij.symm]
  exact ⟨_, gateU'_mem hG ⟨cnotGate, hc, ⟨_, hσ⟩⟩, congrArg op (place_cnot hσ)⟩

end QOU.InformationTheory.ToffoliHadamard.Universal
