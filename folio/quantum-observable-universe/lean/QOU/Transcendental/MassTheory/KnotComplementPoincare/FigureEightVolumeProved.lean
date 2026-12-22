/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MassTheory.KnotComplementPoincare.FigureEightVolume
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PoincareInstance

/-!
# `Vol(4₁)`, unconditional

`quotientVolume_figureEight_of_poincare` assumed the named hypothesis `IdealPoincarePolyhedron`;
its instance `QOU.Archimedean.IdealPoincareGlobalStep.idealPoincarePolyhedron` (milestone P5 of
`docs/audits/2026-12-14-hyperbolic-3-space-library-plan.md`) discharges it. So the volume of
the hyperbolic structure on the complement of `4₁`, computed from Riley's group as the
`MeasureTheory` volume of a fundamental domain, is `VOL_4_1` with no hypothesis left.

Archimedean step: T3 quotientVolume_figureEight_proved

-- Ref: [riley1972]; [thurston1978] Ch. 4
-/

namespace QOU.Archimedean.KnotComplementPoincare

open QOU.Archimedean.HyperbolicManifoldVolume QOU.Archimedean.KnotComplementVolume
open QOU.Core.RileyParabolicRepresentation QOU.Archimedean.IdealPoincareGlobalStep

/-- **`Vol(4₁)` with no hypothesis**: the `MeasureTheory` volume of `ℍ³` modulo Riley's group is
`VOL_4_1`. -/
theorem quotientVolume_figureEight_proved :
    quotientVolume rileyGroup₄₁ = ENNReal.ofReal QOU.Knot.FigureEightVolume.VOL_4_1 :=
  quotientVolume_figureEight_of_poincare

end QOU.Archimedean.KnotComplementPoincare
