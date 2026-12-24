import QOU.Transcendental.MathlibExt.CompactSurface.Correction.DzbarCongr

/-!
# Solving `∂̄ u = Ω` up to an integral operator: `dzbar_contDiffAt`

One step towards `exists_dbar`; see `Correction.lean`.

Archimedean step: T3 dzbar_contDiffAt
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology Metric Dolbeault
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] {ι : Type*} [Fintype ι]

theorem dzbar_contDiffAt {f : ℂ → ℂ} {z : ℂ} (hf : ContDiffAt ℝ 2 f z) :
    ContDiffAt ℝ 1 (dzbar f) z := by
  have h : ContDiffAt ℝ 1 (fderiv ℝ f) z := hf.fderiv_right (by norm_num)
  have h1 : ∀ v : ℂ, ContDiffAt ℝ 1 (fun w => fderiv ℝ f w v) z := fun v =>
    h.clm_apply contDiffAt_const
  exact ((h1 1).add (contDiffAt_const.mul (h1 Complex.I))).div_const 2

end CompactSurface
