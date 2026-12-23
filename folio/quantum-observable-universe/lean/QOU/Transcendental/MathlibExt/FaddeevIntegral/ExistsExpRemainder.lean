/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Calculus.DSlope
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Complex.RemovableSingularity
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.MeasureTheory.Integral.IntegralEqImproper

/-!
# Faddeev's integral on the axis

Archimedean step: T3 `exists_exp_remainder`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric intervalIntegral

namespace Complex.Faddeev

/-- `e^u = 1 + u + u²/2 + u³/6 + u⁴ g(u)` with `g` entire. -/
theorem exists_exp_remainder : ∃ g : ℂ → ℂ, Differentiable ℂ g ∧
    ∀ u, exp u = 1 + u + u ^ 2 / 2 + u ^ 3 / 6 + u ^ 4 * g u := by
  have hd : ∀ f : ℂ → ℂ, Differentiable ℂ f → Differentiable ℂ (dslope f 0) := fun f hf z =>
    ((differentiableOn_dslope (s := univ) univ_mem).2 hf.differentiableOn).differentiableAt univ_mem
  have hs : ∀ (f : ℂ → ℂ) u, f u = f 0 + u * dslope f 0 u := fun f u => by
    have := sub_smul_dslope f 0 u
    simp only [sub_zero, smul_eq_mul] at this
    rw [this]; ring
  -- derivative of a dslope through the functional equation
  let f1 := dslope exp 0
  let f2 := dslope f1 0
  let f3 := dslope f2 0
  have d1 : Differentiable ℂ f1 := hd _ differentiable_exp
  have d2 : Differentiable ℂ f2 := hd _ d1
  have d3 : Differentiable ℂ f3 := hd _ d2
  have e1 : ∀ u, exp u = 1 + u * f1 u := fun u => by rw [← exp_zero]; exact hs exp u
  have v1 : f1 0 = 1 := by simp only [f1, dslope_same, Complex.deriv_exp, exp_zero]
  have e2 : ∀ u, f1 u = 1 + u * f2 u := fun u => by nth_rw 1 [← v1]; exact hs f1 u
  -- f1' = f1 - f2, by continuity at 0
  have dense0 : ∀ F G : ℂ → ℂ, Continuous F → Continuous G → (∀ u, u ≠ 0 → F u = G u) → ∀ u, F u = G u :=
    fun F G hF hG h u => congrFun (hF.ext_on (dense_compl_singleton (0:ℂ)) hG fun u hu => h u hu) u
  have cd : ∀ f : ℂ → ℂ, Differentiable ℂ f → Continuous (deriv f) := fun f hf =>
    (hf.contDiff (n := 1)).continuous_deriv le_rfl
  have r1 : ∀ u, deriv f1 u = f1 u - f2 u := dense0 _ _ (cd _ d1) (d1.continuous.sub d2.continuous) fun u hu => by
    have h1 : HasDerivAt (fun u => 1 + u * f1 u) (1 * f1 u + u * deriv f1 u) u :=
      ((hasDerivAt_id u).mul (d1 u).hasDerivAt).const_add 1
    have h2 : HasDerivAt (fun u => 1 + u * f1 u) (exp u) u := by
      have : (fun u => 1 + u * f1 u) = exp := funext fun u => (e1 u).symm
      rw [this]; exact hasDerivAt_exp u
    have h3 := h1.unique h2
    apply mul_left_cancel₀ hu
    linear_combination h3 + e1 u - e2 u
  have v2 : f2 0 = 1 / 2 := by
    have h1 : f2 0 = deriv f1 0 := dslope_same _ _
    have h2 := r1 0
    rw [← h1, v1] at h2; linear_combination h2 / 2
  have e3 : ∀ u, f2 u = 1 / 2 + u * f3 u := fun u => by nth_rw 1 [← v2]; exact hs f2 u
  have r2 : ∀ u, deriv f2 u = f2 u - 2 * f3 u :=
    dense0 _ _ (cd _ d2) (d2.continuous.sub (continuous_const.mul d3.continuous)) fun u hu => by
    have h1 : HasDerivAt (fun u => 1 + u * f2 u) (1 * f2 u + u * deriv f2 u) u :=
      ((hasDerivAt_id u).mul (d2 u).hasDerivAt).const_add 1
    have h2 : HasDerivAt (fun u => 1 + u * f2 u) (f1 u - f2 u) u := by
      have : (fun u => 1 + u * f2 u) = f1 := funext fun u => (e2 u).symm
      rw [this, ← r1]; exact (d1 u).hasDerivAt
    have h3 := h1.unique h2
    apply mul_left_cancel₀ hu
    linear_combination h3 + e2 u - 2 * e3 u
  have v3 : f3 0 = 1 / 6 := by
    have h1 : f3 0 = deriv f2 0 := dslope_same _ _
    have h2 := r2 0
    rw [← h1, v2] at h2; linear_combination h2 / 3
  refine ⟨dslope f3 0, hd _ d3, fun u => ?_⟩
  have e4 : f3 u = 1 / 6 + u * dslope f3 0 u := by nth_rw 1 [← v3]; exact hs f3 u
  rw [e1, e2, e3, e4]; ring

end Complex.Faddeev
