import QOU.Transcendental.MassTheory.MassDerivationReal.SqrtSubstrateQLt

/-
  `Real.sqrt` bracket on `substrate_q`, split out of
  `QOU.MassTheory.MassDerivation`.  Same namespace, original names kept.

The earlier steps of this file are a chain of modules under `MassDerivationReal/`, one
archimedean step each (issue #12834).

Archimedean step: T3 sqrt_substrate_q_bracket
-/

namespace QOU.MassDerivation

/-- Two-sided bracket on `Real.sqrt substrate_q`. -/
lemma sqrt_substrate_q_bracket :
    (1.05341 : ℝ) < Real.sqrt substrate_q ∧
    Real.sqrt substrate_q < 1.05343 :=
  ⟨sqrt_substrate_q_gt, sqrt_substrate_q_lt⟩

end QOU.MassDerivation
