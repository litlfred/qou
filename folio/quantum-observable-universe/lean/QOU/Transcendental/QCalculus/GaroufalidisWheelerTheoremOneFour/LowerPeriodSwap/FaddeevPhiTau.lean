/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerPeriodSwap.FaddeevRecipSymm

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `faddeevPhi_tau`

The state integral for `Im τ < 0`, by exchange of the periods.

Archimedean step: T3 `faddeevPhi_tau`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

theorem faddeevPhi_tau {τ : ℂ} (h : τ.im ≠ 0) : faddeevPhi τ τ = τ * faddeevPhi 1 τ := by
  have hs : τ ∈ slitPlane := Or.inr h
  have h0 := slitPlane_ne_zero hs
  have hP : ∀ c, ¬ LatCone τ (-c) → HasDerivAt (fun y => faddeevPhi (y + c) τ) (deriv (fun y => faddeevPhi (y + c) τ) 0) 0 := fun c hc => by
    refine DifferentiableAt.hasDerivAt (AnalyticAt.differentiableAt ?_)
    refine AnalyticAt.comp_of_eq (g := fun p : ℂ × ℂ => faddeevPhi p.1 p.2) (f := fun y => (y + c, τ)) (y := (c, τ)) (analyticAt_faddeevPhi hs hc) ?_ (by simp)
    exact (analyticAt_id.add analyticAt_const).prod analyticAt_const
  have hE : ∀ d : ℂ, HasDerivAt (fun y : ℂ => 1 - e (y / d)) (-(2 * Real.pi * I / d)) 0 := fun d => by
    unfold QOU.QCalculus.GaroufalidisWheelerSlash.e
    have h1 : HasDerivAt (fun y : ℂ => 2 * (Real.pi : ℂ) * I * (y / d)) (2 * (Real.pi : ℂ) * I * (1 / d)) 0 := ((hasDerivAt_id _).div_const d).const_mul _
    refine (h1.cexp.const_sub 1).congr_deriv ?_
    simp; ring
  have c1 : ¬ LatCone τ (-τ) := fun ⟨m, n, hk⟩ => by
    have h1 := congrArg im hk
    simp at h1
    have h2 : (n : ℝ) = -1 := mul_right_cancel₀ h (by linarith)
    have : (0 : ℝ) ≤ n := n.cast_nonneg
    linarith
  have c2 : ∀ s : ℝ, 0 < s → ¬ LatCone τ (-(s : ℂ)) := fun s hs ⟨m, n, hk⟩ => by
    have h1 := congrArg im hk
    simp [h] at h1
    have h2 := congrArg re hk
    simp [h1] at h2
    have : (0 : ℝ) ≤ m := m.cast_nonneg
    linarith
  have d1 := (((hP τ c1).mul (hE τ)).comp_ofReal (z := 0)).hasDerivWithinAt (s := Ici 0)
  have d2 := (((hP 1 (by simpa using c2 1 one_pos)).mul (hE 1)).comp_ofReal (z := 0)).hasDerivWithinAt (s := Ici 0)
  have d3 := d2.congr (f₁ := fun s : ℝ => faddeevPhi (s + τ) τ * (1 - e (s / τ))) (fun s hs' => by
    rcases (show (0 : ℝ) ≤ s from hs').eq_or_lt with rfl | hs'
    · simp [show e 0 = 1 by simpa using e_int 0]
    · simp only [Pi.mul_apply]
      rw [faddeevPhi_add_tau hs (c2 s hs'), faddeevPhi_add_one hs (c2 s hs'), div_one]; ring) (by simp [show e 0 = 1 by simpa using e_int 0])
  have h3 := (uniqueDiffWithinAt_Ici (0 : ℝ)).eq_deriv _ d1 d3
  simp [show e 0 = 1 by simpa using e_int 0] at h3
  have hpi : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  field_simp at h3
  linear_combination h3

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
