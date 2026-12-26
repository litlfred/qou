/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FaddeevInversion.InversionPos

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `inversion`

The inversion formula of the quantum dilogarithm and the theta triple product.

Archimedean step: T3 `inversion`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift jacobiTheta)

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th th_S)

/-- **Inversion** on the whole slit plane. -/
theorem inversion {τ y : ℂ} (h : τ ∈ slitPlane) (h1 : ¬ LatCone τ (-y)) (h2 : ¬ LatCone τ (-(1 + τ - y))) :
    faddeevPhi y τ * faddeevPhi (1 + τ - y) τ = faddeevPhi ((1 + τ) / 2) τ ^ 2 * e ((y - (1 + τ) / 2) ^ 2 / (2 * τ)) := by
  have hτ0 := slitPlane_ne_zero h
  have hhalf := not_cone_of_re h (half_in h).1
  rcases lt_trichotomy τ.im 0 with hi | hi | hi
  · have hi' : 0 < (τ⁻¹).im := by rw [inv_im]; have := normSq_pos.2 hτ0; exact div_pos (by linarith) this
    have hc : ∀ y, LatCone τ⁻¹ (-(y / τ)) → LatCone τ (-y) := fun y ⟨m, n, hm⟩ => ⟨n, m, by
      field_simp at hm; linear_combination hm⟩
    have := inversion_pos (y := y / τ) hi' (fun rawIntegrand => h1 (hc _ rawIntegrand)) fun rawIntegrand => h2 (hc _ (by
      rwa [show (1 + τ - y) / τ = 1 + τ⁻¹ - y / τ by field_simp; ring]))
    rw [show 1 + τ⁻¹ - y / τ = (1 + τ - y) / τ by field_simp; ring, show (1 + τ⁻¹) / 2 = (1 + τ) / 2 / τ by field_simp; ring,
      faddeevPhi_symm h h1, faddeevPhi_symm h h2, faddeevPhi_symm h hhalf] at this
    rw [this]; congr 2; field_simp
  · -- limit from the upper half plane
    have hτ1 : ContinuousAt (fun τ' : ℂ => faddeevPhi y τ' * faddeevPhi (1 + τ' - y) τ') τ := by
      refine ContinuousAt.mul ?_ ?_
      · exact ContinuousAt.comp (f := fun τ' : ℂ => (y, τ')) (g := fun p : ℂ × ℂ => faddeevPhi p.1 p.2) (analyticAt_faddeevPhi h h1).continuousAt (by fun_prop)
      · exact ContinuousAt.comp (f := fun τ' : ℂ => (1 + τ' - y, τ')) (g := fun p : ℂ × ℂ => faddeevPhi p.1 p.2) (analyticAt_faddeevPhi h h2).continuousAt (by fun_prop)
    have hτ2 : ContinuousAt (fun τ' : ℂ => faddeevPhi ((1 + τ') / 2) τ' ^ 2 * e ((y - (1 + τ') / 2) ^ 2 / (2 * τ'))) τ := by
      refine ContinuousAt.mul (ContinuousAt.pow ?_ 2) ?_
      · exact ContinuousAt.comp (f := fun τ' : ℂ => ((1 + τ') / 2, τ')) (g := fun p : ℂ × ℂ => faddeevPhi p.1 p.2) (analyticAt_faddeevPhi h hhalf).continuousAt (by fun_prop)
      · refine continuous_e.continuousAt.comp (f := fun τ' : ℂ => (y - (1 + τ') / 2) ^ 2 / (2 * τ')) ?_
        exact ContinuousAt.div (by fun_prop) (by fun_prop) (by simpa using hτ0)
    have e1 : ∀ᶠ τ' in 𝓝 τ, ¬ LatCone τ' (-y) := by
      have : ContinuousAt (fun τ' : ℂ => (-y, τ')) τ := by fun_prop
      exact this.eventually (eventually_not_cone h h1)
    have e2 : ∀ᶠ τ' in 𝓝 τ, ¬ LatCone τ' (-(1 + τ' - y)) := by
      have : ContinuousAt (fun τ' : ℂ => (-(1 + τ' - y), τ')) τ := by fun_prop
      exact this.eventually (eventually_not_cone h h2)
    refine tendsto_nhds_unique_of_frequently_eq hτ1 hτ2 ?_
    have hf : ∃ᶠ τ' : ℂ in 𝓝 τ, 0 < τ'.im := by
      have : τ ∈ closure {z : ℂ | 0 < z.im} := by rw [closure_setOf_lt_im]; simp [hi]
      exact mem_closure_iff_frequently.1 this
    exact (hf.and_eventually (e1.and e2)).mono fun τ' ⟨a, b, c⟩ => inversion_pos a b c
  · exact inversion_pos hi h1 h2

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
