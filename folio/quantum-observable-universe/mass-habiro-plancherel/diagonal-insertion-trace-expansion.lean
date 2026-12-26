import QOU.MassTheory.DiagonalInsertionExpansionCommRing

namespace QOU.MassTheory.Blocks

/-- Block witness alias for `prop:diagonal-insertion-trace-expansion`:
the $\varepsilon$-adic subset-deletion trace truncation over arbitrary commutative rings. -/
theorem prop_diagonal_insertion_trace_expansion
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    {L : ℕ} (τ : A →ₗ[R] R) (K : A) (P D' : Fin L → A) (ε : R) (k : ℕ) :
    ∃ rem : R,
      τ (K * ((List.finRange L).map fun j => P j + ε • D' j).prod) -
        ∑ S ∈ (Finset.univ : Finset (Finset (Fin L))).filter (fun S => S.card ≤ k),
          (ε ^ S.card) * τ (K * QOU.MassTheory.insertionWord P D' S) =
        ε ^ (k + 1) * rem :=
  QOU.MassTheory.trace_insertion_truncation_mod_eps_pow τ K P D' ε k

end QOU.MassTheory.Blocks
