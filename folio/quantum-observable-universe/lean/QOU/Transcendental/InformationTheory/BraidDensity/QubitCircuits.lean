import QOU.Transcendental.InformationTheory.BraidDensity.QubitCircuits.ExistsNeighbourGate

/-!
# Circuits of two-qubit gates, and circuits on neighbouring qubits

`act i j U` is the unitary `U` of two qubits placed on the qubits `i` and `j` of a register. A gate
on two distant qubits is a product of at most `2 m` gates on neighbouring qubits, because exchanges
of neighbours bring the two qubits together (`exists_neighbour_circuit`).

Archimedean step: T3 `exists_neighbour_circuit`
-/

namespace QOU.InformationTheory

open Finset Function

/-- **Gates on neighbouring qubits are enough.** A circuit on `m + 2` qubits is a circuit of gates on
neighbouring qubits with at most `2 (m + 2)` times as many gates. -/
theorem exists_neighbour_circuit {m : ℕ} (G : List (QGate (m + 2))) :
    ∃ G' : List (Fin (m + 1) × unitary (Two →L[ℂ] Two)),
      G'.length ≤ 2 * ((m + 2) * G.length) ∧ ∀ ψ, runN G' ψ = run G ψ := by
  induction G with
  | nil => exact ⟨[], by simp, fun _ => rfl⟩
  | cons g G ih =>
    obtain ⟨G', h1, h2⟩ := ih
    obtain ⟨G₁, h3, h4⟩ : ∃ G₁ : List (Fin (m + 1) × unitary (Two →L[ℂ] Two)),
        G₁.length ≤ 2 * (m + 2) ∧ ∀ ψ, runN G₁ ψ = act g.fst g.snd g.op ψ := by
      obtain ⟨i, j, hij, U⟩ := g
      rcases lt_or_gt_of_ne hij with h | h
      · obtain ⟨G₁, h3, h4⟩ := exists_neighbour_gate (j - i - 1) i j (by
          have : i.val < j.val := h
          omega) U
        exact ⟨G₁, by omega, h4⟩
      · obtain ⟨G₁, h3, h4⟩ := exists_neighbour_gate (i - j - 1) j i (by
          have : j.val < i.val := h
          omega) (exch * U * exch)
        exact ⟨G₁, by omega, fun ψ => by rw [h4, act_symm hij.symm]⟩
    refine ⟨G₁ ++ G', ?_, fun ψ => ?_⟩
    · rw [List.length_append, List.length_cons]
      calc _ ≤ 2 * (m + 2) + 2 * ((m + 2) * G.length) := add_le_add h3 h1
        _ = _ := by ring
    · show runN (G₁ ++ G') ψ = run G (act g.fst g.snd g.op ψ)
      rw [← h2, ← h4]; exact List.foldl_append

end QOU.InformationTheory
