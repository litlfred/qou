import QOU.Transcendental.HyperbolicVolume.Angled.CompleteOfEquations
import QOU.Transcendental.HyperbolicVolume.Angled.CompleteSolves
import QOU.Transcendental.MassTheory.IdealGluingDeveloped.ConditionsIff

/-!
# The completeness equations and the developing map

Archimedean step: T3 completenessEquations_iff_bijective_dev

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Proposition 2.5.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Archimedean.IdealPoincare
open QOU.Archimedean.IdealPoincareGlobalStep

/-- **The completeness equations hold exactly when the developing map is a bijection to `ℍ³`.**
Cited result: angled-survey#proposition:2.5 (part; missing: the hyperbolic structure; the
whole proposition is
`futer_gueritaud_proposition_2_5`) -/
theorem completenessEquations_iff_bijective_dev {n : ℕ} [NeZero n] {D : PlacedIdealGluing n}
    (hC : D.EdgeConditions) :
    CompletenessEquations D.toGluing (shape D.angleOf) ↔ Function.Bijective (dev D) :=
  ⟨fun h => (conditions_iff_bijective_dev hC).1 (conditions_of_completenessEquations D hC h),
    fun h => completenessEquations_of_conditions D ((conditions_iff_bijective_dev hC).2 h)⟩

end QOU.HyperbolicVolume.Angled
