/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.QCalculus.HahnExtonConnection.HasSumF
import QOU.Transcendental.QCalculus.HahnExtonConnection.LocatedOfTwoPow

/-!
# `HahnExtonConnection`: `f_convergesTo`

The solution at infinity `f p c t` is a pair of located cuts, because its series converges at `2t` as
well.

Archimedean step: T2 `f_convergesTo`
-/

set_option autoImplicit false

namespace QOU.HahnExtonConnection

open Finset QOU.Core.CutLimit QOU.Core.QPochhammerPartialFractions

theorem f_convergesTo {p c t : ℂ} (hp : p ≠ 0) (hp1 : ‖p‖ < 1) (hc : c ≠ 0)
    (hcp : Generic p p⁻¹ c c⁻¹) (ht : t ≠ 0) :
    ConvergesTo (fun n => (∑ k ∈ range n, a p c k * t ^ k).re) (f p c t).re ∧
      ConvergesTo (fun n => (∑ k ∈ range n, a p c k * t ^ k).im) (f p c t).im :=
  convergesTo_of_summable_two_pow
    ((hasSum_f hp hp1 hc hcp (mul_ne_zero two_ne_zero ht)).summable.congr fun k => by
      rw [mul_pow]; ring)

end QOU.HahnExtonConnection
