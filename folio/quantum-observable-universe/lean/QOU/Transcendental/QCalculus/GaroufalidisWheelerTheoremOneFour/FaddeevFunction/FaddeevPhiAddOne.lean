/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FaddeevFunction.FaddeevPhiAddTau

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `faddeevPhi_add_one`

Faddeev's quantum dilogarithm in the variables `y`, `τ`, with quasi-periods `1` and `τ`.

Archimedean step: T3 `faddeevPhi_add_one`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift jacobiTheta)

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

theorem faddeevPhi_add_one {τ y : ℂ} (h : τ ∈ slitPlane) (hy : ¬ LatCone τ (-y)) : faddeevPhi (y + 1) τ = (1 - e (y / τ)) * faddeevPhi y τ := by
  have hb := sqrtBranch_re_pos h
  have hb0 := sb_ne h
  have hs := sqrtBranch_mul_self τ
  have hτ0 := slitPlane_ne_zero h
  have key : ∀ y, e (y / τ) ≠ 1 → faddeevPhi (y + 1) τ = (1 - e (y / τ)) * faddeevPhi y τ := fun y hy => by
    have e1 : expMul (sqrtBranch τ)⁻¹ (y / sqrtBranch τ) = e (y / τ) := by
      unfold expMul QOU.QCalculus.GaroufalidisWheelerSlash.e; congr 1; nth_rw 3 [← hs]; field_simp
    have := extension_add_inv (w := y / sqrtBranch τ) hb (by rw [e1]; exact sub_ne_zero.2 hy.symm)
    rw [e1] at this
    unfold faddeevPhi
    rw [← this]; congr 1; rw [add_div, one_div]
  have hy2 : ¬ LatCone τ (-(y + 1)) := fun ⟨m, n, hm⟩ => hy ⟨m + 1, n, by push_cast; linear_combination hm⟩
  have c1 : ContinuousAt (fun y => faddeevPhi (y + 1) τ) y :=
    ContinuousAt.comp (f := fun y : ℂ => (y + 1, τ)) (g := fun p : ℂ × ℂ => faddeevPhi p.1 p.2) (analyticAt_faddeevPhi h hy2).continuousAt (by fun_prop)
  have c2 : ContinuousAt (fun y => faddeevPhi y τ) y :=
    ContinuousAt.comp (f := fun y : ℂ => (y, τ)) (g := fun p : ℂ × ℂ => faddeevPhi p.1 p.2) (analyticAt_faddeevPhi h hy).continuousAt (by fun_prop)
  have c3 : Continuous fun y : ℂ => 1 - e (y / τ) := by unfold QOU.QCalculus.GaroufalidisWheelerSlash.e; fun_prop
  refine eq_of_countable (S := range fun n : ℤ => (n : ℂ) * τ) (countable_range _) c1 (c3.continuousAt.mul c2) fun y' hy' _ => key y' fun h1 => hy' ?_
  unfold QOU.QCalculus.GaroufalidisWheelerSlash.e at h1
  obtain ⟨n, hn⟩ := exp_eq_one_iff.1 h1
  exact ⟨n, by
    have : (2 * (Real.pi:ℂ) * I) ≠ 0 := by simp [Real.pi_ne_zero]
    have h2 : y' / τ = n := by apply mul_right_cancel₀ this; rw [← hn]; ring
    simp only
    rw [← h2, div_mul_cancel₀ _ hτ0]⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
