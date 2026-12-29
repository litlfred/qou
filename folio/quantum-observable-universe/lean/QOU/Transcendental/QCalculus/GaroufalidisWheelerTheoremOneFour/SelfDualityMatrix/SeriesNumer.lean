/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SelfDualityMatrix.SeriesSub

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Proposition 3.1: `qhSeries_numer`

A step of the proof of equation (119), the self-duality of the solution matrices.

Archimedean step: T3 `qhSeries_numer`

-- Ref: [garoufalidis-wheeler-modular] §3.2, Proposition 3.1.
-/

open Finset

open Polynomial (aeval)

open MathlibExt.QPochhammerTheta MathlibExt.QDifference

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

variable {t q : ℂ} {A B : ι → ℂ}

theorem qhSeries_numer (h : SeriesOK (t, A, B, q)) (ht : ‖t‖ < 1) (i : ι) :
    qhSeries (t, A, B, q) - A i * qhSeries (q * t, A, B, q)
      = (1 - A i) * qhSeries (t, Function.update A i (q * A i), B, q) := by
  rw [← (qhSeries_sub h ht (A i)).tsum_eq, qhSeries, ← tsum_mul_left]
  exact tsum_congr fun k => term_numer t q A B i k

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
