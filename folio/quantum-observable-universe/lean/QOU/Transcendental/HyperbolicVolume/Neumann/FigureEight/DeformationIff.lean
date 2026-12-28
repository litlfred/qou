/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.HyperbolicVolume.Neumann.FigureEight.SimplicialSumEq

/-!
# The deformations of the figure-eight knot complement near the complete structure

Archimedean step: T3 `eventually_deformation_iff`
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex Filter Topology QOU.Core.AngledGluing QOU.Core.NeumannGluing
open QOU.Core.FigureEightComplement QOU.Core.RileyIdealTriangulations
open MathlibExt.MurakamiYokota (shapeOne shapeTwo eventually_shapes)

/-- **The deformations of the figure-eight knot complement.** For each `u` near `0` there is exactly
one deformation of the hyperbolic structure with the holonomy `u` of the meridian. Its two ideal
tetrahedra have the shapes `e^{-u-φ}` and `1 - e^{φ-u}`, with `cosh φ = cosh u - 1/2`. -/
theorem eventually_deformation_iff : ∀ᶠ u : ℂ in 𝓝 0, ∀ z : Fin 2 → ℂ,
    (z ∈ deformations figGluing ∧ meridian z = u) ↔ z = ![shapeOne u, shapeTwo u] := by
  filter_upwards [eventually_simplicialSum_eq, eventually_shapes] with u h hs z
  refine ⟨fun hz => (h z hz.1 hz.2).1, ?_⟩
  rintro rfl
  obtain ⟨-, h1, h2, h3, h4, h5⟩ := hs
  refine ⟨⟨fun i => ?_, fun φ hφ => ?_⟩, ?_⟩
  · fin_cases i
    · exact h1
    · exact h2
  · refine edgeSum_fig_eq (Real.pi * I : ℂ) (fun i => log ((![shapeOne u, shapeTwo u] : _) i))
      (fun i => log (1 - (![shapeOne u, shapeTwo u] : _) i)) ?_ hφ
    show 2 * log (shapeTwo u) + 2 * log (1 - shapeOne u) =
      log (shapeOne u) + log (1 - shapeTwo u)
    linear_combination 2 * h5 - h3 - h4
  · refine (cuspL_eval (Real.pi * I : ℂ) (fun i => log ((![shapeOne u, shapeTwo u] : _) i))
      (fun i => log (1 - (![shapeOne u, shapeTwo u] : _) i))).trans ?_
    show log (1 - shapeOne u) - log (shapeOne u) - (log (1 - shapeTwo u) - log (shapeTwo u)) = u
    linear_combination h5 - h3 - h4

end QOU.HyperbolicVolume.Neumann
