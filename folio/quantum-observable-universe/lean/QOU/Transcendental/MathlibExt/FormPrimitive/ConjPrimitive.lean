/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Analysis.Calculus.Deriv.Inverse
import Mathlib.Analysis.Complex.Basic
import QOU.Transcendental.MathlibExt.FormPrimitive.Along

/-!
# The complex conjugate of a function after an antiholomorphic map

Let `κ` be a map of a Riemann surface, and `q` a holomorphic function with nonzero derivative at
`κ x` such that `q ∘ κ` is the complex conjugate of `q` near `x`. If `W` has a derivative at `κ x`,
then the complex conjugate of `W ∘ κ` has a derivative at `x`.

Archimedean step: T2 `hasMFDerivAt_conj_comp`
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
  simp only [writtenInExtChartAt, extChartAt, mfld_simps, hasFDerivWithinAt_univ]
  rw [HasFDerivAt, hasFDerivAtFilter_iff_isLittleO, h1, isLittleO_map]
  refine isLittleO_congr ?_ EventuallyEq.rfl
  filter_upwards [h2] with y hy
  simp only [Function.comp_apply, hy, (chartAt ℂ x).left_inv hx, ContinuousLinearMap.smul_apply,
    ContinuousLinearMap.id_apply, smul_eq_mul]

theorem hasMFDerivAt_conj_comp {W q : X → ℂ} {κ : X → X} {x : X} {A D D' : ℂ}
    (hκ : ContinuousAt κ x)
    (hW : HasMFDerivAt 𝓘(ℂ) 𝓘(ℂ) W (κ x) (A • ContinuousLinearMap.id ℂ ℂ : ℂ →L[ℂ] ℂ))
    (hq : HasMFDerivAt 𝓘(ℂ) 𝓘(ℂ) q (κ x) (D • ContinuousLinearMap.id ℂ ℂ : ℂ →L[ℂ] ℂ)) (hD : D ≠ 0)
    (hq' : HasMFDerivAt 𝓘(ℂ) 𝓘(ℂ) q x (D' • ContinuousLinearMap.id ℂ ℂ : ℂ →L[ℂ] ℂ))
    (e : ∀ᶠ y in 𝓝 x, q (κ y) = conj (q y)) :
    HasMFDerivAt 𝓘(ℂ) 𝓘(ℂ) (fun y => conj (W (κ y))) x
      ((conj (A / D) * D') • ContinuousLinearMap.id ℂ ℂ : ℂ →L[ℂ] ℂ) := by
  rw [hasMFDerivAt_iff_isLittleO] at hW hq hq' ⊢
  refine ⟨Complex.continuous_conj.continuousAt.comp (hW.1.comp hκ), ?_⟩
  -- the increments of the chart are bounded by those of `q`
  have h1 : (fun y => chartAt ℂ (κ x) y - chartAt ℂ (κ x) (κ x)) =O[𝓝 (κ x)]
      fun y => q y - q (κ x) := by
    have h2 : (fun y => D * (chartAt ℂ (κ x) y - chartAt ℂ (κ x) (κ x))) ~[𝓝 (κ x)]
        fun y => q y - q (κ x) := by
      refine IsEquivalent.symm ?_
      exact hq.2.trans_isBigO (isBigO_self_const_mul hD _ _)
    exact (isBigO_self_const_mul hD _ _).trans h2.isBigO
  have h3 : (fun y => W y - W (κ x) - A / D * (q y - q (κ x))) =o[𝓝 (κ x)]
      fun y => q y - q (κ x) := by
    refine IsLittleO.congr_left ((hW.2.sub (hq.2.const_mul_left (A / D))).trans_isBigO h1)
        fun y => ?_
    field_simp
    ring
  have h4 := h3.comp_tendsto hκ
  have h5 : (fun y => conj (W (κ y)) - conj (W (κ x)) - conj (A / D) * (q y - q x)) =o[𝓝 x]
      fun y => q y - q x := by
    refine IsLittleO.of_norm_norm ((h4.norm_norm).congr' ?_ ?_)
    · filter_upwards [e] with y hy
      simp only [Function.comp_apply]
      rw [← Complex.norm_conj]
      simp only [map_sub, map_mul, hy, e.self_of_nhds, Complex.conj_conj]
    · filter_upwards [e] with y hy
      simp only [Function.comp_apply]
      rw [hy, e.self_of_nhds, ← map_sub, Complex.norm_conj]
  have h6 : (fun y => q y - q x) =O[𝓝 x] fun y => chartAt ℂ x y - chartAt ℂ x x := by
    have := hq'.2.isBigO.add (isBigO_const_mul_self D' (fun y =>
        chartAt ℂ x y - chartAt ℂ x x) (𝓝 x))
    simpa using this
  refine ((h5.trans_isBigO h6).add (hq'.2.const_mul_left (conj (A / D)))).congr_left fun y => ?_
  ring

end MathlibExt.FormPrimitive
