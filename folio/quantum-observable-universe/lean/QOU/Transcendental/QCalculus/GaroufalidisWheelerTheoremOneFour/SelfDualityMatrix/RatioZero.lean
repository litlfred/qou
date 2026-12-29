/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SelfDualityMatrix.NumerNe

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Proposition 3.1: `ratio_zero`

A step of the proof of equation (119), the self-duality of the solution matrices.

Archimedean step: T3 `ratio_zero`

-- Ref: [garoufalidis-wheeler-modular] §3.2, Proposition 3.1.
-/

open Finset

open Polynomial (aeval)

open MathlibExt.QPochhammerTheta MathlibExt.QDifference

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {n : ℕ}

variable {A B : Fin (n + 1) → ℂ} {q t : ℂ}

namespace Separated

theorem ratio_zero (h : Separated A B q) : q / B 0 = 1 := by rw [h.bq, div_self h.q0]

end Separated

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
