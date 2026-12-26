/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FaddeevFunction.EqOfCountable

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `faddeevPhi_add_tau`

Faddeev's quantum dilogarithm in the variables `y`, `τ`, with quasi-periods `1` and `τ`.

Archimedean step: T3 `faddeevPhi_add_tau`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift jacobiTheta)

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

theorem faddeevPhi_add_tau {τ y : ℂ} (h : τ ∈ slitPlane) (hy : ¬ LatCone τ (-y)) : faddeevPhi (y + τ) τ = (1 - e y) * faddeevPhi y τ := by
  have hb := sqrtBranch_re_pos h
  have hb0 := sb_ne h
  have hs := sqrtBranch_mul_self τ
  have key : ∀ y, e y ≠ 1 → faddeevPhi (y + τ) τ = (1 - e y) * faddeevPhi y τ := fun y hy => by
    have e1 : expMul (sqrtBranch τ) (y / sqrtBranch τ) = e y := by
      unfold expMul QOU.QCalculus.GaroufalidisWheelerSlash.e; congr 1; field_simp
    have := extension_add (w := y / sqrtBranch τ) hb (by rw [e1]; exact sub_ne_zero.2 hy.symm)
    rw [e1] at this
    unfold faddeevPhi
    rw [← this, add_div]; congr 2; rw [div_eq_iff hb0, hs]
  have hy2 : ¬ LatCone τ (-(y + τ)) := fun ⟨m, n, hm⟩ => hy ⟨m, n + 1, by push_cast; linear_combination hm⟩
  have c1 : ContinuousAt (fun y => faddeevPhi (y + τ) τ) y :=
    ContinuousAt.comp (f := fun y : ℂ => (y + τ, τ)) (g := fun p : ℂ × ℂ => faddeevPhi p.1 p.2) (analyticAt_faddeevPhi h hy2).continuousAt (by fun_prop)
  have c2 : ContinuousAt (fun y => faddeevPhi y τ) y :=
    ContinuousAt.comp (f := fun y : ℂ => (y, τ)) (g := fun p : ℂ × ℂ => faddeevPhi p.1 p.2) (analyticAt_faddeevPhi h hy).continuousAt (by fun_prop)
  have c3 : Continuous fun y : ℂ => 1 - e y := by unfold QOU.QCalculus.GaroufalidisWheelerSlash.e; fun_prop
  refine eq_of_countable (S := range fun n : ℤ => (n : ℂ)) (countable_range _) c1 (c3.continuousAt.mul c2) fun y' hy' _ => key y' fun h1 => hy' ?_
  unfold QOU.QCalculus.GaroufalidisWheelerSlash.e at h1
  obtain ⟨n, hn⟩ := exp_eq_one_iff.1 h1
  exact ⟨n, by
    have : (2 * (Real.pi:ℂ) * I) ≠ 0 := by simp [Real.pi_ne_zero]
    simp only
    apply mul_right_cancel₀ this; rw [← hn]; ring⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
