import QOU.Transcendental.MathlibExt.CompactSurface.Correction.DzbarMul

/-!
# Solving `∂̄ u = Ω` up to an integral operator: `dzbar_congr`

One step towards `exists_dbar`; see `Correction.lean`.

Archimedean step: T3 dzbar_congr
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology Metric Dolbeault
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] {ι : Type*} [Fintype ι]

theorem dzbar_congr {f g : ℂ → ℂ} {z : ℂ} (h : f =ᶠ[𝓝 z] g) : dzbar f z = dzbar g z := by
  rw [dzbar, dzbar, h.fderiv_eq]

end CompactSurface
