/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MassTheory.KnotComplementPoincare.FiveTwoVolume
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PoincareInstance

/-!
# `Vol(5₂)`, unconditional

`quotientVolume_fiveTwo_of_poincare` assumed the named hypothesis `IdealPoincarePolyhedron`;
its instance `QOU.Archimedean.IdealPoincareGlobalStep.idealPoincarePolyhedron` (milestone P5 of
`docs/audits/2026-12-14-hyperbolic-3-space-library-plan.md`) discharges it. So the volume of
the hyperbolic structure on the complement of `5₂`, computed from Riley's group as the
`MeasureTheory` volume of a fundamental domain, is `VOL_5_2` with no hypothesis left.

Archimedean step: T3 quotientVolume_fiveTwo_proved

-- Ref: [riley1972]; [thurston1978] Ch. 4
-/

namespace QOU.Archimedean.KnotComplementPoincare

open QOU.Archimedean.HyperbolicManifoldVolume QOU.Archimedean.KnotComplementVolume
open QOU.Core.RileyParabolicRepresentation QOU.Archimedean.IdealPoincareGlobalStep

/-- **`Vol(5₂)` with no hypothesis**: the `MeasureTheory` volume of `ℍ³` modulo Riley's group is
`VOL_5_2`. -/
theorem quotientVolume_fiveTwo_proved :
    quotientVolume (rileyGroup₅₂ hu₀) = ENNReal.ofReal QOU.Knot.FiveTwoVolume.VOL_5_2 :=
  quotientVolume_fiveTwo_of_poincare

end QOU.Archimedean.KnotComplementPoincare
