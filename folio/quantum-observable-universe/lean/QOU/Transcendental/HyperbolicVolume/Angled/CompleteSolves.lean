import QOU.Transcendental.HyperbolicVolume.Angled.CuspWeightsSolve

/-!
# A complete metric solves the completeness equations

One half of Futer–Guéritaud, Proposition 2.5. Let the tetrahedra be placed in `ℍ³` so that the
hypotheses of Poincaré's theorem hold. For a side of a vertex link, with ideal vertices `v` of the
link and `a, b` of the side, let `ω = [a, b] ψ v / ([v, a] [v, b])`, where `ψ v` is the size of the
horosphere at `v`. The two copies of a side have opposite values of `ω`, and the ratios of `ω` in a
triangle are the shape parameters. So the shape parameters along a closed curve multiply to `1`.

Archimedean step: T3 completenessEquations_of_conditions

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Proposition 2.5.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Archimedean.IdealPoincare

/-- **The shapes of a complete metric solve the completeness equations.**
Cited result: angled-survey#proposition:2.5 (part; missing: that solutions of the equations give a
complete metric; the whole proposition is
`futer_gueritaud_proposition_2_5`) -/
theorem completenessEquations_of_conditions {n : ℕ} [NeZero n] (D : PlacedIdealGluing n)
    (hC : D.Conditions) : CompletenessEquations D.toGluing (shape D.angleOf) :=
  completenessEquations_of_cuspWeights D hC.faces hC.cusp

end QOU.HyperbolicVolume.Angled
