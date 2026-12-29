/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SelfDualityMatrix.SeparatedOk

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Proposition 3.1: `numer_ne`

A step of the proof of equation (119), the self-duality of the solution matrices.

Archimedean step: T3 `numer_ne`

-- Ref: [garoufalidis-wheeler-modular] §3.2, Proposition 3.1.
-/

open Finset

open Polynomial (aeval)

open MathlibExt.QPochhammerTheta MathlibExt.QDifference

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {n : ℕ}

variable {A B : Fin (n + 1) → ℂ} {q t : ℂ}

namespace Separated

/-- `1 - x` is not zero when `x = q A_i / B_j`. -/
theorem numer_ne (h : Separated A B q) (i j : Fin (n + 1)) : 1 - A i * (q / B j) ≠ 0 := fun h1 => by
  have := h.b0 j; have := h.q0
  refine h.ab i j (-1) ?_
  rw [zpow_neg_one]
  field_simp at h1 ⊢
  linear_combination -h1

end Separated

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
