/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FaddeevSymmetry.SbInv

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `extension_strip`

The symmetry of the quantum dilogarithm that exchanges the periods `1` and `τ`.

Archimedean step: T3 `extension_strip`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift jacobiTheta)

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

theorem extension_strip {b w : ℂ} (hb : 0 < b.re) (h0 : 0 < w.re) (h1 : w.re < b.re + b⁻¹.re) :
    extension b w = stripValue b w := by
  rw [extension_eq (m := 0) hb (by simpa using h0) (by simp), shiftLeft]
  simp only [Finset.range_zero, Finset.prod_empty, div_one, Nat.cast_zero, zero_mul, add_zero]
  rw [halfPlaneValue_eq (n := 0) hb h0 ⟨by simpa using h0, by simpa using h1⟩, shiftRight]
  simp

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
