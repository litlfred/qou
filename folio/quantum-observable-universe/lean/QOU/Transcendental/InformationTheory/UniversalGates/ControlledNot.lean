import QOU.Transcendental.InformationTheory.UniversalGates.TwoWireGroup
import QOU.Transcendental.InformationTheory.UniversalGates.EnoughDirections
import QOU.Transcendental.InformationTheory.UniversalGates.Universal

/-!
# Controlled NOT with a real gate

Y. Shi, Both Toffoli and controlled-NOT need little help to do universal quantum computation,
Quantum Inf. Comput. 3 (2003), 84–92, arXiv:quant-ph/0205115v2.

Archimedean step: T3 `shi_theorem_1_2`
-/

set_option autoImplicit false

open scoped BigOperators

open MathlibExt.RealKernel

namespace QOU.InformationTheory.ToffoliHadamard.Universal

/-- **Shi, Theorem 1.2**, in the form of the source. Let `T` be a real gate on one qubit whose
square does not preserve the computational basis. Then the controlled NOT and `T` are universal for
quantum computing.

Cited result: arxiv-quant-ph-0205115v2#theorem:1.2 -/
theorem shi_theorem_1_2 {T : Bool → Bool → ℝ} (hT : IsRealGate T)
    (h : ¬ PreservesBasis (sq T)) : UniversalGates {cnotGate, oneGate T} := by
  obtain ⟨c, s, hcs, rfl, hc, hs, hne⟩ := rot_of_sq hT h
  exact (isUniversal_of_full (isOrthogonal_of_pair isOrthogonal_cnot hT) le_rfl
    fun κ hκ => full_two_wires _ (Or.inl rfl) (Or.inr rfl) hcs hc hs hne hκ).universalGates

end QOU.InformationTheory.ToffoliHadamard.Universal
