/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FaddeevInversion.QPochNeZero
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `triple`

The inversion formula of the quantum dilogarithm and the theta triple product.

Archimedean step: T3 `triple`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift jacobiTheta)

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th th_S)

theorem triple {x τ : ℂ} (h : 0 < τ.im) : th x τ = qPochInf (e τ * e x) (e τ) * qPochInf (e (-x)) (e τ) * qPochInf (e τ) (e τ) := by
  unfold th
  rw [MathlibExt.JacobiTripleProductAnalytic.jacobiTripleProduct _ _ (e_ne_zero _) (e_ne_zero _) (norm_e_lt h), e_neg]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
