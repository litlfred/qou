/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SelfDualityMatrix.NodeConstDenom

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Proposition 3.1: `nodeSol_denom_of_ne`

A step of the proof of equation (119), the self-duality of the solution matrices.

Archimedean step: T3 `nodeSol_denom_of_ne`

-- Ref: [garoufalidis-wheeler-modular] §3.2, Proposition 3.1.
-/

open Finset

open Polynomial (aeval)

open MathlibExt.QPochhammerTheta MathlibExt.QDifference

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {n : ℕ} {A B : Fin (n + 1) → ℂ} {q t β : ℂ}

namespace Separated

/-- A denominator parameter is divided by `q`, at the nodes `j ≠ i`. -/
theorem nodeSol_denom_of_ne (h : Separated A B q) {i j : Fin (n + 1)}
    (h' : Separated A (Function.update B i β) q) (hi : i ≠ 0) (hij : j ≠ i) (hB : B i = q * β)
    (ht : ‖t‖ < 1) (h0 : t ≠ 0) :
    nodeSol A B q j t - β * nodeSol A B q j (q * t)
      = (1 - β) * nodeSol A (Function.update B i β) q j t := by
  have hl : ∀ k : ℕ, q * β / B j * q ^ k ≠ 1 := fun k => by
    have := h'.lower_ne hij.symm k
    rw [Function.update_self, Function.update_of_ne hij] at this
    rwa [show q * β / B j = β * (q / B j) by ring]
  have h1 := qhSeries_denom (h.ok j t) ht i (β := q * β / B j)
    (by change q * B i / B j = _; rw [hB]; ring) hl
  rw [h.nodeSol_series j ht h0]
  have e1 : (nodeParam A (Function.update B i β) q j t) = (t, (fun i => q * A i / B j),
      Function.update (fun i => q * B i / B j) i (q * β / B j), q) := by
    rw [nodeParam, Function.update_of_ne hij]; congr 3; funext m
    by_cases hm : m = i
    · subst hm; simp only [Function.update_self]
    · simp only [Function.update_of_ne hm]
  rw [nodeSol, qhCont_eq_qhSeries (w := nodeParam A (Function.update B i β) q j t) ht, e1,
    nodeParam, nodeParam, show β * (q / B j) = q * β / B j by ring, h1, Function.update_of_ne hij]
  have h2 := h'.nodeConst_denom hi hij hB
  rw [show β * (q / B j) = q * β / B j by ring] at h2
  linear_combination (jacobiTheta (q⁻¹ * B j * t) q / jacobiTheta t q) * qhSeries (t,
    (fun i => q * A i / B j), Function.update (fun i => q * B i / B j) i (q * β / B j), q) * h2

end Separated

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
