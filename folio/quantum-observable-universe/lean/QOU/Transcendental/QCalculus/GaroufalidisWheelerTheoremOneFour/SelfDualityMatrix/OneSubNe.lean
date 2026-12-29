/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SelfDualityMatrix.LowerNe

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Proposition 3.1: `one_sub_ne`

A step of the proof of equation (119), the self-duality of the solution matrices.

Archimedean step: T3 `one_sub_ne`

-- Ref: [garoufalidis-wheeler-modular] §3.2, Proposition 3.1.
-/

open Finset

open Polynomial (aeval)

open MathlibExt.QPochhammerTheta MathlibExt.QDifference

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {n : ℕ} {A B : Fin (n + 1) → ℂ} {q t β : ℂ}

namespace Separated

theorem one_sub_ne (h : Separated A B q) {i : Fin (n + 1)} (hi : i ≠ 0) : 1 - B i ≠ 0 :=
    fun h1 => by
  have := h.lower_ne hi 0
  rw [h.ratio_zero] at this
  exact this (by linear_combination -h1)

end Separated

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
