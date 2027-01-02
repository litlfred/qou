/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Geometry.Manifold.ChartedSpace
import QOU.Transcendental.MathlibExt.RiemannSphere.ContinuousInv

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The two coordinates of the Riemann sphere

The coordinate `z` is defined away from `∞` and the coordinate `1/z` away from `0`; `1/z` is the
coordinate `z` after inversion. Together they make the sphere a space with charts in `ℂ`.

Archimedean step: T1 charts
-/

set_option autoImplicit false

namespace MathlibExt.RiemannSphere

open Set Topology Filter OnePoint

/-- Inversion as a homeomorphism. -/
noncomputable def inversionHomeo : Sphere ≃ₜ Sphere where
  toFun := inversion
  invFun := inversion
  left_inv := inversion_involutive
  right_inv := inversion_involutive
  continuous_toFun := continuous_inv
  continuous_invFun := continuous_inv

/-- The coordinate `z`, away from `∞`. -/
noncomputable def chartZero : OpenPartialHomeomorph Sphere ℂ :=
  ((OnePoint.isOpenEmbedding_coe (X := ℂ)).toOpenPartialHomeomorph _).symm

/-- The coordinate `1/z`, away from `0`. -/
noncomputable def chartInfinity : OpenPartialHomeomorph Sphere ℂ :=
  inversionHomeo.toOpenPartialHomeomorph.trans chartZero

/-- The domains and ranges of the two coordinates: `z` is defined off `∞` and `1/z` off `0`, both
take every value, and the coordinate `z` of the point `w` of the plane is `w`. -/
theorem charts : chartZero.source = {infinity}ᶜ ∧ (∀ w : ℂ, chartZero (ofPlane w) = w) ∧
    (∀ z, z ∈ chartInfinity.source ↔ inversion z ≠ (∞ : OnePoint ℂ)) ∧
      chartInfinity.target = univ := by
  have h1 : chartZero.source = {infinity}ᶜ := by
    refine ((OnePoint.isOpenEmbedding_coe (X := ℂ)).toOpenPartialHomeomorph_target _).trans ?_
    exact (compl_compl _).symm.trans (congrArg _ OnePoint.compl_range_coe)
  have h2 : chartZero.target = univ := rfl
  refine ⟨h1, fun w => chartZero.right_inv (mem_univ w), fun z => ?_, ?_⟩
  · simp [chartInfinity, h1, inversionHomeo, infinity]
  · simp [chartInfinity, h2]

noncomputable instance : ChartedSpace ℂ Sphere where
  atlas := {chartZero, chartInfinity}
  chartAt z := OnePoint.elim z chartInfinity fun _ => chartZero
  mem_chart_source z := by
    induction z using OnePoint.rec with
    | infty => exact (charts.2.2.1 _).2 (OnePoint.coe_ne_infty _)
    | coe w =>
      change ofPlane w ∈ chartZero.source
      rw [charts.1]; exact OnePoint.coe_ne_infty w
  chart_mem_atlas z := by
    induction z using OnePoint.rec with
    | infty => exact .inr rfl
    | coe w => exact .inl rfl

end MathlibExt.RiemannSphere
