/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SelfDualityMatrix.RatioZero

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Proposition 3.1: `nodeSol_series`

A step of the proof of equation (119), the self-duality of the solution matrices.

Archimedean step: T3 `nodeSol_series`

-- Ref: [garoufalidis-wheeler-modular] §3.2, Proposition 3.1.
-/

open Finset

open Polynomial (aeval)

open MathlibExt.QPochhammerTheta MathlibExt.QDifference

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {n : ℕ}

variable {A B : Fin (n + 1) → ℂ} {q t : ℂ}

namespace Separated

theorem nodeSol_series (h : Separated A B q) (j : Fin (n + 1)) (ht : ‖t‖ < 1) (h0 : t ≠ 0) (x : ℂ) :
    nodeSol A B q j t - x * nodeSol A B q j (q * t)
      = nodeConst A B q j * (jacobiTheta (q⁻¹ * B j * t) q / jacobiTheta t q) *
        (qhSeries (nodeParam A B q j t) -
          x * (q / B j) * qhSeries (nodeParam A B q j (q * t))) := by
  have h2 : ‖q * t‖ < 1 := by
    rw [norm_mul]; exact (mul_le_of_le_one_left (norm_nonneg _) h.q1.le).trans_lt ht
  rw [nodeSol, nodeSol, theta_ratio_shift h.q0 h.q1 (h.b0 j) h0,
    qhCont_eq_qhSeries (w := nodeParam A B q j t) ht,
    qhCont_eq_qhSeries (w := nodeParam A B q j (q * t)) h2]
  ring

end Separated

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
