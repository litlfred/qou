/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SelfDualityMatrix.SeriesDenom

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Proposition 3.1: `qhSeries_succ`

A step of the proof of equation (119), the self-duality of the solution matrices.

Archimedean step: T3 `qhSeries_succ`

-- Ref: [garoufalidis-wheeler-modular] §3.2, Proposition 3.1.
-/

open Finset

open Polynomial (aeval)

open MathlibExt.QPochhammerTheta MathlibExt.QDifference

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

variable {t q : ℂ} {A B : ι → ℂ}

theorem qhSeries_succ (h : SeriesOK (t, A, B, q)) (ht : ‖t‖ < 1) (i : ι) (hB : B i = q) :
    qhSeries (t, A, B, q) - qhSeries (q * t, A, B, q)
      = t * (∏ m, (1 - A m)) / (∏ m ∈ univ.erase i, (1 - B m)) *
        qhSeries (t, fun m => q * A m, fun m => if m = i then q else q * B m, q) := by
  have h1 := qhSeries_sub h ht 1
  rw [one_mul] at h1
  rw [← h1.tsum_eq, h1.summable.tsum_eq_zero_add, qhSeries, ← tsum_mul_left]
  simp only [pow_zero, one_mul, sub_self, mul_zero, zero_add]
  exact tsum_congr fun k => term_succ t A B i hB (fun k => by
    have : B i * q ^ k ≠ 1 := h.2.2 i k
    rwa [hB] at this) k

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
