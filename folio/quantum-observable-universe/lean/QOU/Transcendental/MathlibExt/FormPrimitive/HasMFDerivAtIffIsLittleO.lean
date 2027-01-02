/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Analysis.Calculus.Deriv.Inverse
import Mathlib.Analysis.Complex.Basic
import QOU.Transcendental.MathlibExt.FormPrimitive.Along

/-!
# The derivative in the chart

Archimedean step: T2 `hasMFDerivAt_iff_isLittleO`
-/

set_option autoImplicit false

open Filter Topology ComplexConjugate Asymptotics

open scoped Manifold

namespace MathlibExt.FormPrimitive

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- The derivative in the chart. -/
theorem hasMFDerivAt_iff_isLittleO {W : X → ℂ} {x : X} {A : ℂ} :
    HasMFDerivAt 𝓘(ℂ) 𝓘(ℂ) W x (A • ContinuousLinearMap.id ℂ ℂ : ℂ →L[ℂ] ℂ) ↔
      ContinuousAt W x ∧ (fun y => W y - W x - A * (chartAt ℂ x y - chartAt ℂ x x)) =o[𝓝 x]
        fun y => chartAt ℂ x y - chartAt ℂ x x := by
  have hx := mem_chart_source ℂ x
  have h1 : 𝓝 (chartAt ℂ x x) = map (chartAt ℂ x) (𝓝 x) := ((chartAt ℂ x).map_nhds_eq hx).symm
  have h2 : ∀ᶠ y in 𝓝 x, (chartAt ℂ x).symm (chartAt ℂ x y) = y :=
    (chartAt ℂ x).eventually_left_inverse hx
  refine and_congr Iff.rfl ?_
  have h3 : HasFDerivWithinAt (writtenInExtChartAt 𝓘(ℂ) 𝓘(ℂ) x W)
      (A • ContinuousLinearMap.id ℂ ℂ : ℂ →L[ℂ] ℂ) (Set.range 𝓘(ℂ)) (extChartAt 𝓘(ℂ) x x) ↔
      HasFDerivAt (W ∘ (chartAt ℂ x).symm) (A • ContinuousLinearMap.id ℂ ℂ : ℂ →L[ℂ] ℂ)
        (chartAt ℂ x x) := by
    simp only [writtenInExtChartAt, extChartAt, mfld_simps, hasFDerivWithinAt_univ]
  refine Iff.trans h3 ?_
  rw [hasFDerivAt_iff_isLittleO, h1, isLittleO_map]
  refine isLittleO_congr ?_ EventuallyEq.rfl
  filter_upwards [h2] with y hy
  simp only [Function.comp_apply, hy, (chartAt ℂ x).left_inv hx, _root_.smul_apply,
    ContinuousLinearMap.id_apply, smul_eq_mul]

end MathlibExt.FormPrimitive
