import QOU.Transcendental.InformationTheory.UniversalGates.CircuitGroup

/-!
# The group on fewer wires acts on more wires

Y. Shi, Both Toffoli and controlled-NOT need little help to do universal quantum computation,
Quantum Inf. Comput. 3 (2003), 84–92, arXiv:quant-ph/0205115v2.

Archimedean step: T3 `placeHom_mem`
-/

set_option autoImplicit false

open scoped BigOperators

open MathlibExt.RealKernel

namespace QOU.InformationTheory.ToffoliHadamard.Universal

variable {k n : ℕ}

/-- Placing an element of the group on chosen wires stays in the group. -/
lemma placeHom_mem {G : Set (RealGate ℝ)} (hG : ∀ g ∈ G, IsOrthogonal g.kernel)
    {σ : Fin k → Fin n} (hσ : Function.Injective σ) {u : unitary (WireOp k)}
    (hu : u ∈ circuitGroup hG k) : placeHom hσ u ∈ circuitGroup hG n := by
  have hc : Continuous (placeHom hσ) :=
    Continuous.subtype_mk ((LinearMap.continuous_of_finiteDimensional (placeOp σ)).comp
      continuous_subtype_val) _
  have h : circuitGroup hG k ≤ (circuitGroup hG n).comap (placeHom hσ) := by
    refine Subgroup.topologicalClosure_minimal _ ?_
      ((Subgroup.isClosed_topologicalClosure _).preimage hc)
    rw [Subgroup.closure_le]
    rintro _ ⟨g, rfl⟩
    have : placeHom hσ (gateU' hG g) =
        gateU' hG ⟨g.gate, g.mem, g.wires.trans ⟨σ, hσ⟩⟩ := by
      refine Subtype.ext ?_
      change placeOp σ (op g.kernel) = op _
      change op (placeKernel σ (op.symm (op _))) = _
      rw [op.symm_apply_apply]; congr 1
      exact placeKernel_comp hσ _ _
    change placeHom hσ _ ∈ circuitGroup hG n
    rw [this]; exact gateU'_mem hG _
  exact h hu

end QOU.InformationTheory.ToffoliHadamard.Universal
