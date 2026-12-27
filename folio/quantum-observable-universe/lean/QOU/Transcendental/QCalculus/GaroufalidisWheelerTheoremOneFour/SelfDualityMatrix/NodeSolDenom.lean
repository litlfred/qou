/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SelfDualityMatrix.NodeSolDenomSelf

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Proposition 3.1: `nodeSol_denom`

A step of the proof of equation (119), the self-duality of the solution matrices.

Archimedean step: T3 `nodeSol_denom`

-- Ref: [garoufalidis-wheeler-modular] §3.2, Proposition 3.1.
-/

open Finset

open Polynomial (aeval)

open MathlibExt.QPochhammerTheta MathlibExt.QDifference

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {n : ℕ} {A B : Fin (n + 1) → ℂ} {q t β : ℂ}

namespace Separated

theorem nodeSol_denom (h : Separated A B q) {i : Fin (n + 1)} (j : Fin (n + 1))
    (h' : Separated A (Function.update B i β) q) (hi : i ≠ 0) (hB : B i = q * β)
    (ht : ‖t‖ < 1) (h0 : t ≠ 0) :
    nodeSol A B q j t - β * nodeSol A B q j (q * t)
      = (1 - β) * nodeSol A (Function.update B i β) q j t := by
  by_cases hij : j = i
  · subst hij; exact h.nodeSol_denom_self h' hi hB ht h0
  · exact h.nodeSol_denom_of_ne h' hi hij hB ht h0

end Separated

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
