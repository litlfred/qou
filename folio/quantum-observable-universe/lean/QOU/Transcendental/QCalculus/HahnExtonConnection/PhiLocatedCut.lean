/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.QCalculus.HahnExtonConnection.SummablePhi
import QOU.Transcendental.QCalculus.HahnExtonConnection.LocatedOfTwoPow

/-!
# `HahnExtonConnection`: `phi11_convergesTo`

The series `₁φ₁(0; pc; p, z)` is a pair of located cuts, because it converges at `2z` as well.

Archimedean step: T2 `phi11_convergesTo`
-/

set_option autoImplicit false

namespace QOU.HahnExtonConnection

open Finset QOU.Core.CutLimit QOU.Core.QPochhammerPartialFractions

theorem phi11_convergesTo {p c z : ℂ} (hp : p ≠ 0) (hp1 : ‖p‖ < 1)
    (hcp : Generic p p⁻¹ c c⁻¹) (hz : z ≠ 0) :
    ConvergesTo (fun n => (∑ k ∈ range n, phiTerm (p * c) p z k).re) (phi11 (p * c) p z).re ∧
      ConvergesTo (fun n => (∑ k ∈ range n, phiTerm (p * c) p z k).im) (phi11 (p * c) p z).im :=
  convergesTo_of_summable_two_pow
    ((summable_phi hp hp1 hcp (mul_ne_zero two_ne_zero hz)).of_norm.congr fun k => by
      rw [phiTerm, phiTerm, mul_pow]; ring)

end QOU.HahnExtonConnection
