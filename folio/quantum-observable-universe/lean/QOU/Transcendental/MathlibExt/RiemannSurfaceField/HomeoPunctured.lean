/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.MdifferentiableOfOrd
import Mathlib.Geometry.Manifold.MFDeriv.Atlas
import Mathlib.Geometry.Manifold.MFDeriv.SpecificFunctions
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Topology.Homeomorph.Lemmas

set_option autoImplicit false

/-!
# Biholomorphic maps and the field of meromorphic functions: `homeo_punctured`

Archimedean step: T3 `homeo_punctured`
-/

open Filter Topology RiemannRoch

open scoped Manifold

namespace RiemannSurfaceField

section pull

variable {X Y : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [TopologicalSpace Y] [ChartedSpace ℂ Y]

omit [ChartedSpace ℂ X] [ChartedSpace ℂ Y] in
theorem homeo_punctured (φ : X ≃ₜ Y) (p : X) : Tendsto φ (𝓝[≠] p) (𝓝[≠] (φ p)) :=
  tendsto_nhdsWithin_iff.2 ⟨φ.continuous.continuousAt.tendsto.mono_left nhdsWithin_le_nhds,
    eventually_mem_nhdsWithin.mono fun _ hx e => hx (φ.injective e)⟩

end pull

end RiemannSurfaceField
