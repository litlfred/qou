/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SimplePoles.SimplePoleMul

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `faddeevRecip_SimplePole`

Simple poles and their residues.

Archimedean step: T3 `faddeevRecip_SimplePole`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

/-- the residue of the continued reciprocal of `Φ` at `1 + τ` -/
noncomputable def resPh (τ : ℂ) : ℂ :=
  faddeevPhi 1 τ * (faddeevPhi ((1 + τ) / 2) τ ^ 2)⁻¹ * e (-(((1 + τ) / 2) ^ 2 / (2 * τ))) * (τ / (2 * Real.pi * I))

theorem faddeevRecip_SimplePole {τ : ℂ} (h : τ.im ≠ 0) : SimplePole (fun y => faddeevRecip y τ) (1 + τ) (resPh τ) := by
  have hs : τ ∈ slitPlane := Or.inr h
  have hτ0 := slitPlane_ne_zero hs
  set F : ℂ → ℂ := fun y => 1 - e ((1 + τ - y) / τ) with hF
  have hFa : ∀ y, AnalyticAt ℂ F y := fun y => analyticAt_const.sub ((analyticAt_e _).comp_of_eq
    ((analyticAt_const.sub analyticAt_id).div analyticAt_const hτ0) rfl)
  have hF0 : F (1 + τ) = 0 := by simp [hF, show e 0 = 1 by simpa using e_int 0]
  have hd : HasDerivAt F (2 * Real.pi * I / τ) (1 + τ) := by
    simp only [hF]
    unfold QOU.QCalculus.GaroufalidisWheelerSlash.e
    have h1 : HasDerivAt (fun y : ℂ => 2 * (Real.pi : ℂ) * I * ((1 + τ - y) / τ)) (2 * (Real.pi : ℂ) * I * ((0 - 1) / τ)) (1 + τ) :=
      (((hasDerivAt_const _ _).sub (hasDerivAt_id _)).div_const τ).const_mul _
    refine (h1.cexp.const_sub 1).congr_deriv ?_
    simp; ring
  have hE : AnalyticAt ℂ (dslope F (1 + τ)) (1 + τ) :=
    DifferentiableOn.analyticAt (s := univ) ((differentiableOn_dslope univ_mem).2 fun x _ => (hFa x).differentiableAt.differentiableWithinAt) univ_mem
  have hE0 : dslope F (1 + τ) (1 + τ) = 2 * Real.pi * I / τ := by rw [dslope_same]; exact hd.deriv
  have h2pi : (2 * Real.pi * I : ℂ) ≠ 0 := by simp [Real.pi_ne_zero]
  have hE1 : dslope F (1 + τ) (1 + τ) ≠ 0 := by rw [hE0]; exact div_ne_zero h2pi hτ0
  have hP1 : ¬ LatCone τ (-1) := not_cone_neg h (by rw [latLevel_one]; exact one_pos)
  refine ⟨fun y => faddeevPhi (1 + τ - y + 1) τ * (faddeevPhi ((1 + τ) / 2) τ ^ 2)⁻¹ * e (-((y - (1 + τ) / 2) ^ 2 / (2 * τ))) * (dslope F (1 + τ) y)⁻¹,
    ?_, ?_, ?_⟩
  · refine (((AnalyticAt.comp_of_eq (analyticAt_faddeevPhi hs (y := 1) hP1) (f := fun y : ℂ => ((1 + τ - y + 1, τ) : ℂ × ℂ)) ?_ (by simp)).mul
      analyticAt_const).mul ((analyticAt_e _).comp_of_eq ?_ rfl)).mul (hE.inv hE1)
    · exact ((analyticAt_const.sub analyticAt_id).add analyticAt_const).prod analyticAt_const
    · exact (((analyticAt_id.sub analyticAt_const).pow 2).div analyticAt_const (by simpa using hτ0)).neg
  · simp only [hE0, resPh, sub_self, zero_add, inv_div]
    rw [show 1 + τ - (1 + τ) / 2 = (1 + τ) / 2 by ring]
  · have h3 := (punctured_sub (1 + τ) (-(1 + τ)) 1 one_ne_zero).eventually (not_cone_punctured h _)
    have h4 : ∀ᶠ y in 𝓝[≠] (1 + τ), dslope F (1 + τ) y ≠ 0 := (hE.continuousAt.eventually_ne hE1).filter_mono nhdsWithin_le_nhds
    filter_upwards [h3, h4, self_mem_nhdsWithin] with y h3 h4 hy
    have hy' : y - (1 + τ) ≠ 0 := sub_ne_zero.2 hy
    have h5 : F y = (y - (1 + τ)) * dslope F (1 + τ) y := by
      rw [dslope_of_ne _ hy, slope_def_field, hF0]; field_simp; ring
    have h6 : faddeevPhi (1 + τ - y + 1) τ = F y * faddeevPhi (1 + τ - y) τ := faddeevPhi_add_one hs (by convert h3 using 1; ring)
    unfold faddeevRecip
    rw [h6, h5]; field_simp

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
