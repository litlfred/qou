/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FaddeevInversion.ContAtY

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `inversion_pos`

The inversion formula of the quantum dilogarithm and the theta triple product.

Archimedean step: T3 `inversion_pos`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift jacobiTheta)

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th th_S)

theorem inversion_pos {τ y : ℂ} (h : 0 < τ.im) (h1 : ¬ LatCone τ (-y)) (h2 : ¬ LatCone τ (-(1 + τ - y))) :
    faddeevPhi y τ * faddeevPhi (1 + τ - y) τ = faddeevPhi ((1 + τ) / 2) τ ^ 2 * e ((y - (1 + τ) / 2) ^ 2 / (2 * τ)) := by
  have hs : τ ∈ slitPlane := Or.inr h.ne'
  obtain ⟨K, hK⟩ := inversion_upper h
  have hc : faddeevPhi ((1 + τ) / 2) τ ^ 2 = K := by
    have := hK ((1 + τ) / 2) fun m n hm => by
      have a1 := congrArg im hm
      simp only [div_im, add_im, mul_im] at a1
      simp at a1
      have a2 : (1:ℝ) = 2 * n := by
        have := mul_right_cancel₀ h.ne' (show (1:ℝ) * τ.im = (2 * n) * τ.im by nlinarith)
        exact this
      have : (1:ℤ) = 2 * n := by exact_mod_cast a2
      omega
    rw [show 1 + τ - (1 + τ) / 2 = (1 + τ) / 2 by ring, sub_self] at this
    rw [sq, this]; simp [QOU.QCalculus.GaroufalidisWheelerSlash.e]
  rw [hc]
  refine eq_of_countable (f := fun y => faddeevPhi y τ * faddeevPhi (1 + τ - y) τ) (g := fun y => K * e ((y - (1 + τ) / 2) ^ 2 / (2 * τ)))
    (lattice_countable τ) ?_ ?_ fun y' hy' _ => hK y' fun m n hm => hy' ⟨m, n, hm⟩
  · exact (contAt_y hs h1).mul (ContinuousAt.comp (f := fun y : ℂ => 1 + τ - y) (g := fun y => faddeevPhi y τ) (contAt_y hs h2) (by fun_prop))
  · exact continuousAt_const.mul (continuous_e.comp (by fun_prop)).continuousAt

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
