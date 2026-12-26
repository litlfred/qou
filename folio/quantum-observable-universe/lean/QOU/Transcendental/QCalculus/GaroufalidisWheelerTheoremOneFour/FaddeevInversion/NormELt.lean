/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FaddeevInversion.NormE

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `norm_e_lt`

The inversion formula of the quantum dilogarithm and the theta triple product.

Archimedean step: T3 `norm_e_lt`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift jacobiTheta)

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th th_S)

theorem norm_e_lt {x : ℂ} (h : 0 < x.im) : ‖e x‖ < 1 := by
  rw [norm_e, Real.exp_lt_one_iff]; have := Real.pi_pos; nlinarith [mul_pos this h]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
