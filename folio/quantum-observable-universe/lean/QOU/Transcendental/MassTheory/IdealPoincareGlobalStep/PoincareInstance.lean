/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedFundamentalDomain

/-!
# Poincaré's polyhedron theorem, ideal tetrahedral form, is proved

Milestone P5 of `docs/audits/2026-12-14-hyperbolic-3-space-library-plan.md`. The named
hypothesis `IdealPoincarePolyhedron` (a `Prop`-valued class) now has an instance:
for every placed ideal gluing satisfying `PlacedIdealGluing.Conditions`, its tetrahedra are
pairwise a.e. disjoint and their union is a fundamental domain for the pairing group with the
hyperbolic volume. This is `placed_fundamental_domain`. Every result stated with
`[IdealPoincarePolyhedron]` is therefore unconditional.

Archimedean step: T3 idealPoincarePolyhedron

-- Ref: [ratcliffe] §11.2; [thurston1978] Ch. 4; [epstein-petronio1994]
-/

namespace QOU.Archimedean.IdealPoincareGlobalStep

open QOU.Archimedean.IdealPoincare

/-- **Poincaré's polyhedron theorem, ideal tetrahedral form**, proved: the instance of
`IdealPoincarePolyhedron` (its `MeasureTheory.IsFundamentalDomain` conclusion is
`placed_fundamental_domain`). -/
instance idealPoincarePolyhedron : IdealPoincarePolyhedron where
  tiles D hC := placed_fundamental_domain D hC

end QOU.Archimedean.IdealPoincareGlobalStep
