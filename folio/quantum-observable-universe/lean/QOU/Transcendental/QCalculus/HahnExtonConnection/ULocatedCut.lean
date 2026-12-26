/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.QCalculus.HahnExtonConnection.URec
import QOU.Transcendental.QCalculus.HahnExtonConnection.LocatedOfTwoPow

/-!
# `HahnExtonConnection`: `U_convergesTo`

The series `U p c y` is a pair of located cuts, because it converges at `2y` as well.

Archimedean step: T2 `U_convergesTo`
-/

set_option autoImplicit false

namespace QOU.HahnExtonConnection

open Finset QOU.Core.CutLimit QOU.Core.QPochhammerPartialFractions

theorem U_convergesTo {p c y : ℂ} (hp : p ≠ 0) (hp1 : ‖p‖ < 1) (hc : c ≠ 0)
    (hcp : Generic p p⁻¹ c c⁻¹) (hy : y ≠ 0) :
    ConvergesTo (fun n => (∑ k ∈ range n, W p c k * y ^ k).re) (U p c y).re ∧
      ConvergesTo (fun n => (∑ k ∈ range n, W p c k * y ^ k).im) (U p c y).im :=
  convergesTo_of_summable_two_pow
    ((summable_W hp hp1 hc hcp (mul_ne_zero two_ne_zero hy)).of_norm.congr fun k => by
      rw [mul_pow]; ring)

end QOU.HahnExtonConnection
