import QOU.Core.FiveTwoAngleStructure
import QOU.Transcendental.HyperbolicVolume.Angled.CriticalComplete
import QOU.Transcendental.HyperbolicVolume.Angled.CriticalStrictMax
import QOU.Transcendental.MassTheory.KnotComplementPoincare.FiveTwoConditions

/-!
# The hyperbolic structure of `5₂` is the strict maximum of the volume

`D52` places the three tetrahedra of the complement of `5₂` so that the hypotheses of Poincaré's
theorem hold. Its dihedral angles lie in the polytope of `QOU.Core.FiveTwoAngleStructure`, and every
other point of the polytope has smaller volume.

Archimedean step: T3 fiveTwo_volume_lt

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Theorem 1.2.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.FiveTwoAngleStructure
open QOU.Core.RileyIdealTriangulations QOU.Archimedean.KnotComplementPoincare

/-- **The angles of the complete hyperbolic structure of `5₂` are an angle structure, and every
other angle structure has smaller volume.** -/
theorem fiveTwo_volume_lt : IsAngled ftGluing Real.pi D52.angleOf ∧
    ∀ q, IsAngled ftGluing Real.pi q → q ≠ D52.angleOf → volume q < volume D52.angleOf := by
  have hC := D52_conditions
  have hp : IsAngled ftGluing Real.pi D52.angleOf := by
    refine ⟨fun i c => ?_, fun i => ?_, ?_⟩
    · fin_cases c
      · exact hC.α_pos i
      · exact hC.β_pos i
      · exact hC.γ_pos i
    · rw [Fin.sum_univ_three]
      exact hC.angle_sum i
    · intro φ hφ
      obtain ⟨N, hN⟩ := hC.edge φ hφ
      exact edgeSum_eq_of_cycleCond hN
  have hH := completenessEquations_of_conditions D52 hC
  have hcrit : IsCritical ftGluing D52.angleOf :=
    (volumeMaximization 3 ftGluing ftGluing_wellFormed noReversedEdge_ftGluing _ hp).2
      ⟨edgeEquations_of_completenessEquations ftGluing_wellFormed hp hH, hH⟩
  exact ⟨hp, fun q hq hne => volume_lt_of_isCritical hp hcrit hq hne⟩

end QOU.HyperbolicVolume.Angled
