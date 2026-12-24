/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FaddeevInversion.NormELt

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `e_eq_one`

The inversion formula of the quantum dilogarithm and the theta triple product.

Archimedean step: T3 `e_eq_one`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift jacobiTheta)

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th th_S)

theorem e_eq_one {x : ℂ} (h : e x = 1) : ∃ n : ℤ, x = n := by
  unfold QOU.QCalculus.GaroufalidisWheelerSlash.e at h
  obtain ⟨n, hn⟩ := exp_eq_one_iff.1 h
  refine ⟨n, ?_⟩
  have : (2 * (Real.pi:ℂ) * I) ≠ 0 := by simp [Real.pi_ne_zero]
  apply mul_right_cancel₀ this; rw [← hn]; ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
