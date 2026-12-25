import QOU.Transcendental.MathlibExt.CompactSurface.CauchyTransform
import QOU.Transcendental.MathlibExt.CompactSurface.DiscCover

/-!
# Solving `∂̄ u = Ω` up to an integral operator: `dzbar_mul`

One step towards `exists_dbar`; see `Correction.lean`.

Archimedean step: T3 dzbar_mul
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology Metric Dolbeault
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] {ι : Type*} [Fintype ι]

/-- The product rule for `∂̄`. -/
theorem dzbar_mul {f g : ℂ → ℂ} {z : ℂ} (hf : DifferentiableAt ℝ f z)
    (hg : DifferentiableAt ℝ g z) :
    dzbar (fun w => f w * g w) z = dzbar f z * g z + f z * dzbar g z := by
  simp only [dzbar, fderiv_fun_mul hf hg, ContinuousLinearMap.add_apply,
    ContinuousLinearMap.smul_apply, smul_eq_mul]
  ring

end CompactSurface
