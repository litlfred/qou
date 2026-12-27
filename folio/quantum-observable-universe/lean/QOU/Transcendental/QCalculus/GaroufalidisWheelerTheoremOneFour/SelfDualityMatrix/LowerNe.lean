/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SelfDualityMatrix.Scale

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Proposition 3.1: `lower_ne`

A step of the proof of equation (119), the self-duality of the solution matrices.

Archimedean step: T3 `lower_ne`

-- Ref: [garoufalidis-wheeler-modular] §3.2, Proposition 3.1.
-/

open Finset

open Polynomial (aeval)

open MathlibExt.QPochhammerTheta MathlibExt.QDifference

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {n : ℕ} {A B : Fin (n + 1) → ℂ} {q t β : ℂ}

namespace Separated

/-- The parameter `β` after the move is not a resonance. -/
theorem lower_ne (h : Separated A B q) {i j : Fin (n + 1)} (hij : i ≠ j) (k : ℕ) :
    B i * (q / B j) * q ^ k ≠ 1 := fun h1 => by
  have h2 := h.b0 j; have h3 := h.q0
  refine h.bb i j hij (-((k : ℤ) + 1)) ?_
  rw [zpow_neg, zpow_add₀ h.q0, zpow_natCast, zpow_one]
  field_simp at h1 ⊢
  linear_combination h1

end Separated

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
