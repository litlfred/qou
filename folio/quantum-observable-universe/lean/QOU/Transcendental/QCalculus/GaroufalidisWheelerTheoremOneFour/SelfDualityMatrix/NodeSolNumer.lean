/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SelfDualityMatrix.NodeConstNumer

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Proposition 3.1: `nodeSol_numer`

A step of the proof of equation (119), the self-duality of the solution matrices.

Archimedean step: T3 `nodeSol_numer`

-- Ref: [garoufalidis-wheeler-modular] §3.2, Proposition 3.1.
-/

open Finset

open Polynomial (aeval)

open MathlibExt.QPochhammerTheta MathlibExt.QDifference

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {n : ℕ}

variable {A B : Fin (n + 1) → ℂ} {q t : ℂ}

namespace Separated

/-- A numerator parameter is multiplied by `q`. -/
theorem nodeSol_numer (h : Separated A B q) (i j : Fin (n + 1)) (ht : ‖t‖ < 1) (h0 : t ≠ 0) :
    nodeSol A B q j t - A i * nodeSol A B q j (q * t)
      = (1 - A i) * nodeSol (Function.update A i (q * A i)) B q j t := by
  have h1 := qhSeries_numer (h.ok j t) ht i
  rw [h.nodeSol_series j ht h0]
  have e1 : (nodeParam (Function.update A i (q * A i)) B q j t) = (t, Function.update
      (fun i => q * A i / B j) i (q * (q * A i / B j)), fun i => q * B i / B j, q) := by
    rw [nodeParam]; congr 2; funext m
    by_cases hm : m = i
    · subst hm; simp only [Function.update_self]; ring
    · simp only [Function.update_of_ne hm]
  rw [nodeSol, qhCont_eq_qhSeries (w := nodeParam (Function.update A i (q * A i)) B q j t) ht, e1,
    nodeParam, nodeParam, show A i * (q / B j) = q * A i / B j by ring, h1]
  have h2 := h.nodeConst_numer i j
  rw [show A i * (q / B j) = q * A i / B j by ring] at h2
  linear_combination (jacobiTheta (q⁻¹ * B j * t) q / jacobiTheta t q) * qhSeries (t,
    Function.update (fun i => q * A i / B j) i (q * (q * A i / B j)), fun i => q * B i / B j, q) *
      h2

end Separated

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
