import QOU.MassTheory.DiagonalInsertionExpansionCommRing

namespace QOU.MassTheory.Blocks

/-- Proof-companion alias for `prop:diagonal-insertion-trace-expansion`:
division-free $\varepsilon \leftrightarrow \hbar_q$ cubic jet conversion and quotient-shift reconciliation. -/
theorem prop_diagonal_insertion_trace_expansion_hbar_jet
    {R : Type*} [CommRing R] (ε ħ a0 a1 a2 a3 : R)
    (hrel : (1 - ħ) * (1 + ε) = 1) :
    ∃ rem : R,
      (a0 + a1 * ε + a2 * ε ^ 2 + a3 * ε ^ 3) -
        (a0 + a1 * ħ + (a1 + a2) * ħ ^ 2 + (a1 + 2 * a2 + a3) * ħ ^ 3) =
        ħ ^ 4 * rem :=
  QOU.MassTheory.hbar_jet_cubic_from_eps ε ħ a0 a1 a2 a3 hrel

end QOU.MassTheory.Blocks
