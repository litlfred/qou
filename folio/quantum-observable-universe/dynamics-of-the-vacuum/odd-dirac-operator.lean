import MathlibExt.CategoryTheory.OddDirac

/-!
# Folio sibling: odd Dirac operator of a pair (`def:odd-dirac-operator`)

Links `def:odd-dirac-operator`
(`folio/quantum-observable-universe/quantum-observable-universes/odd-dirac-operator.ts`) to the
formalisation in `MathlibExt.OddDirac` (re-exported at stage `T2` by
`QOU.PreTranscription.T2OddDirac`): an odd pair
`x₊ : V₀ ⟶ V₁`, `x₋ : V₁ ⟶ V₀` in a preadditive category, a biproduct presentation passed as an
explicit `BinaryBicone`, the operator `oddDirac = b.fst ≫ x₊ ≫ b.inr + b.snd ≫ x₋ ≫ b.inl` and the
grading `b.fst ≫ b.inl − b.snd ≫ b.inr`.
-/

namespace QOU.Folio.QuantumObservableUniverses.OddDiracOperator

export MathlibExt.OddDirac (oddDirac grading oddDirac_sq oddDirac_anticomm_grading)

end QOU.Folio.QuantumObservableUniverses.OddDiracOperator
