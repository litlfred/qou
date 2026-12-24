/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FaddeevInversion.ENatMul

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `qPoch_ne_zero`

The inversion formula of the quantum dilogarithm and the theta triple product.

Archimedean step: T3 `qPoch_ne_zero`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift jacobiTheta)

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th th_S)

theorem qPoch_ne_zero {x τ : ℂ} (h : 0 < τ.im) (hx : ∀ (n : ℕ) (m : ℤ), x + n * τ ≠ m) : qPochInf (e x) (e τ) ≠ 0 := by
  intro h0
  obtain ⟨n, hn⟩ := QOU.QCalculus.GaroufalidisWheelerConnection.pochInf_eq_zero (norm_e_lt h) h0
  rw [← e_nat_mul, ← e_add] at hn
  obtain ⟨m, hm⟩ := e_eq_one hn
  exact hx n m hm

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
