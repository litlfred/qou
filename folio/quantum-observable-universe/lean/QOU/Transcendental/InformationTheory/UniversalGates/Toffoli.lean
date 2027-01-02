import QOU.Transcendental.InformationTheory.UniversalGates.TwoWireGroup
import QOU.Transcendental.InformationTheory.UniversalGates.ThreeWireGroup
import QOU.Transcendental.InformationTheory.UniversalGates.EnoughDirections
import QOU.Transcendental.InformationTheory.UniversalGates.Universal

/-!
# The Toffoli gate with a real gate

Y. Shi, Both Toffoli and controlled-NOT need little help to do universal quantum computation,
Quantum Inf. Comput. 3 (2003), 84–92, arXiv:quant-ph/0205115v2.

Archimedean step: T3 `shi_theorem_1_1`
-/

set_option autoImplicit false

open scoped BigOperators

open MathlibExt.RealKernel

namespace QOU.InformationTheory.ToffoliHadamard.Universal

/-- **Shi, Theorem 1.1**, in the form of the source. The Toffoli gate and any real gate on one
qubit that changes the computational basis are universal for quantum computing.

Cited result: arxiv-quant-ph-0205115v2#theorem:1.1 -/
theorem shi_theorem_1_1 {S : Bool → Bool → ℝ} (hS : IsRealGate S) (h : ¬ PreservesBasis S) :
    UniversalGates {toffoliGate, oneGate S} := by
  refine IsUniversal.universalGates ?_
  obtain ⟨c, s, hcs, hc, hs, hsim⟩ := exists_rot hS h
  by_cases hne : c ^ 2 = s ^ 2
  · obtain ⟨r, hr, hH⟩ := exists_hadamard (Or.inl rfl) hcs hne hsim
    have hG := isOrthogonal_of_pair isOrthogonal_toffoli
      (isRealGate_refl (show r ^ 2 + r ^ 2 = 1 by linarith))
    refine (isUniversal_of_full hG (l := 3) (by norm_num) fun κ hκ =>
      full_three_wires hG hr (Or.inl rfl) (Or.inr rfl) hκ).of_simulated ?_
    rintro g (rfl | rfl)
    · exact simulated_self (Or.inl rfl)
    · exact hH
  · have hG := isOrthogonal_of_pair isOrthogonal_cnot (isRealGate_rot hcs)
    refine (isUniversal_of_full hG le_rfl fun κ hκ =>
      full_two_wires hG (Or.inl rfl) (Or.inr rfl) hcs hc hs hne hκ).of_simulated ?_
    rintro g (rfl | rfl)
    · exact simulated_cnot (Or.inl rfl)
    · exact hsim

end QOU.InformationTheory.ToffoliHadamard.Universal
