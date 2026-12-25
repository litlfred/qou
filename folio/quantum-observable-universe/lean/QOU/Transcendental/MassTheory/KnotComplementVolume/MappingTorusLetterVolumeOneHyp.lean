import QOU.Transcendental.MassTheory.KnotComplementVolume.MappingTorusLetterVolume
import QOU.Transcendental.MassTheory.KnotComplementPoincare.FigureEightVolumeProved

/-!
# `Vol(M_V) = 2 · Vol(4₁)` assuming only a fundamental domain for `ΓV`

`quotientVolume_ΓVℂ` assumed fundamental domains for Riley's group of `4₁`
(`FigureEightFundamentalDomain`) and for `ΓVℂ` (`MappingTorusLetterFundamentalDomain`). The
first is now a theorem: `figureEightFundamentalDomain_of_poincare` derives it from Poincaré's
polyhedron theorem, whose instance `idealPoincarePolyhedron` is proved
(`IdealPoincareGlobalStep`). So only the `ΓVℂ` domain stays named.

Archimedean step: T3 quotientVolume_ΓVℂ_of_domain

-- Ref: [thurston1978] Ch. 4, 6; [ratcliffe] §11.2
-/

namespace QOU.Archimedean.KnotComplementVolume

open QOU.Archimedean.HyperbolicManifoldVolume QOU.Archimedean.KnotComplementPoincare
open QOU.Archimedean.IdealPoincareGlobalStep

/-- **`Vol(H³/ΓVℂ) = 2 · Vol(4₁)`**, assuming only that `ΓVℂ` has a fundamental domain. -/
theorem quotientVolume_ΓVℂ_of_domain [MappingTorusLetterFundamentalDomain] :
    quotientVolume ΓVℂ = 2 * ENNReal.ofReal QOU.Knot.FigureEightVolume.VOL_4_1 :=
  quotientVolume_ΓVℂ

end QOU.Archimedean.KnotComplementVolume
