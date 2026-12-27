import QOU.Transcendental.HyperbolicVolume.Angled.CompleteOfEquations
import QOU.Transcendental.HyperbolicVolume.Angled.CompleteSolves
import QOU.Transcendental.HyperbolicVolume.Angled.PairingOfEquations

/-!
# The gluing equations describe the complete metrics

Futer–Guéritaud, Proposition 2.5, for positively oriented tetrahedra: shapes that solve the edge
equations come from a complete hyperbolic metric exactly when they solve the completeness equations.

Archimedean step: T3 gluingEquations

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Proposition 2.5.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

/-- **Futer–Guéritaud, Proposition 2.5**, the completeness criterion.
Cited result: angled-survey#proposition:2.5 (part; missing: the metric that the edge equations
alone give; the whole proposition is
`futer_gueritaud_proposition_2_5`) -/
theorem gluingEquations : GluingEquations := by
  intro n _ G h hc hr p hp hE
  constructor
  · rintro ⟨D, rfl, rfl, hD⟩
    exact completenessEquations_of_conditions D hD
  · intro hH
    obtain ⟨M, hM⟩ := exists_isPairing h hr hp hE
    obtain ⟨D, rfl, rfl, hD⟩ := edgeConditions_of_pairing h hc hp hM
    exact ⟨D, rfl, rfl, conditions_of_completenessEquations D hD hH⟩

end QOU.HyperbolicVolume.Angled
