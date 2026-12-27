/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Geometry.Manifold.IsManifold.Basic
import QOU.Transcendental.MathlibExt.RiemannSphere.ContinuousInv

/-!
# The Riemann sphere is a Riemann surface

The two coordinates are `z` away from `∞` and `1/z` away from `0`. They change by `z ↦ 1/z`, which is
holomorphic off `0` (`isManifold`).

Archimedean step: T1 isManifold
-/

set_option autoImplicit false

namespace MathlibExt.RiemannSphere

open Set Topology Filter OnePoint
open scoped Manifold

theorem inversion_coe {w : ℂ} (h : w ≠ 0) : inversion w = ((w⁻¹ : ℂ) : OnePoint ℂ) := if_neg h
theorem inversion_zero : inversion ((0 : ℂ) : OnePoint ℂ) = ∞ := if_pos rfl
theorem inversion_infty : inversion ∞ = ((0 : ℂ) : OnePoint ℂ) := rfl

theorem inversion_involutive : Function.Involutive inversion := fun z => by
  induction z using OnePoint.rec with
  | infty => rw [inversion_infty, inversion_zero]
  | coe w =>
    rcases eq_or_ne w 0 with rfl | hw
    · rw [inversion_zero, inversion_infty]
    · rw [inversion_coe hw, inversion_coe (inv_ne_zero hw), inv_inv]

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

theorem chartZero_symm (w : ℂ) : chartZero.symm w = ofPlane w := rfl
theorem chartZero_source : chartZero.source = {infinity}ᶜ := by
  refine ((OnePoint.isOpenEmbedding_coe (X := ℂ)).toOpenPartialHomeomorph_target _).trans ?_
  exact (compl_compl _).symm.trans (congrArg _ OnePoint.compl_range_coe)
theorem chartZero_target : chartZero.target = univ := rfl
theorem chartZero_ofPlane (w : ℂ) : chartZero (ofPlane w) = w :=
  chartZero.right_inv (mem_univ w)
theorem chartInfinity_symm (w : ℂ) : chartInfinity.symm w = inversion (w : OnePoint ℂ) := rfl
theorem chartInfinity_apply (z : Sphere) : chartInfinity z = chartZero (inversion z) := rfl
theorem chartInfinity_target : chartInfinity.target = univ := by
  simp [chartInfinity, chartZero_target]
theorem mem_chartInfinity_source {z : Sphere} :
    z ∈ chartInfinity.source ↔ inversion z ≠ (∞ : OnePoint ℂ) := by
  simp [chartInfinity, chartZero_source, inversionHomeo, infinity]

theorem infinity_ne_ofPlane (w : ℂ) : ofPlane w ≠ infinity := OnePoint.coe_ne_infty w

noncomputable instance : ChartedSpace ℂ Sphere where
  atlas := {chartZero, chartInfinity}
  chartAt z := OnePoint.elim z chartInfinity fun _ => chartZero
  mem_chart_source z := by
    induction z using OnePoint.rec with
    | infty => exact mem_chartInfinity_source.2 (OnePoint.coe_ne_infty _)
    | coe w =>
      change ofPlane w ∈ chartZero.source
      rw [chartZero_source]; exact infinity_ne_ofPlane w
  chart_mem_atlas z := by
    induction z using OnePoint.rec with
    | infty => exact .inr rfl
    | coe w => exact .inl rfl

theorem chartAt_infinity : chartAt ℂ infinity = chartInfinity := rfl
theorem chartAt_ofPlane (w : ℂ) : chartAt ℂ (ofPlane w) = chartZero := rfl

instance isManifold : IsManifold 𝓘(ℂ) ⊤ Sphere := by
  have hinv : ContDiffOn ℂ ⊤ (fun w : ℂ => w⁻¹) {0}ᶜ := fun w hw =>
    (contDiffAt_inv ℂ hw).contDiffWithinAt
  refine isManifold_of_contDiffOn _ _ _ fun e e' he he' => ?_
  rcases he with rfl | rfl <;> rcases he' with rfl | rfl
  · refine (contDiffOn_id (𝕜 := ℂ)).congr fun w hw => ?_
    exact chartZero_ofPlane w
  · refine (hinv.mono fun w hw => ?_).congr fun w hw => ?_
    · rintro rfl
      exact (mem_chartInfinity_source.1 hw.1.2) inversion_zero
    · have h0 : w ≠ 0 := by
        rintro rfl
        exact (mem_chartInfinity_source.1 hw.1.2) inversion_zero
      change chartZero (inversion (w : OnePoint ℂ)) = _
      rw [inversion_coe h0]
      exact chartZero_ofPlane _
  · refine (hinv.mono fun w hw => ?_).congr fun w hw => ?_
    · rintro rfl
      have := hw.1.2
      rw [mem_preimage, chartZero_source] at this
      exact this inversion_zero
    · have h0 : w ≠ 0 := by
        rintro rfl
        have := hw.1.2
        rw [mem_preimage, chartZero_source] at this
        exact this inversion_zero
      change chartZero (inversion (w : OnePoint ℂ)) = _
      rw [inversion_coe h0]
      exact chartZero_ofPlane _
  · refine (contDiffOn_id (𝕜 := ℂ)).congr fun w hw => ?_
    change chartZero (inversion (inversion (w : OnePoint ℂ))) = w
    rw [inversion_involutive]
    exact chartZero_ofPlane w

end MathlibExt.RiemannSphere
