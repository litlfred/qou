/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SelfDualityMatrix.SeriesNumer

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Proposition 3.1: `qhSeries_denom`

A step of the proof of equation (119), the self-duality of the solution matrices.

Archimedean step: T3 `qhSeries_denom`

-- Ref: [garoufalidis-wheeler-modular] §3.2, Proposition 3.1.
-/

open Finset

open Polynomial (aeval)

open MathlibExt.QPochhammerTheta MathlibExt.QDifference

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

variable {t q : ℂ} {A B : ι → ℂ}

theorem qhSeries_denom {β : ℂ} (h : SeriesOK (t, A, B, q)) (ht : ‖t‖ < 1) (i : ι)
    (hB : B i = q * β) (hβ : ∀ k : ℕ, β * q ^ k ≠ 1) :
    qhSeries (t, A, B, q) - β * qhSeries (q * t, A, B, q)
      = (1 - β) * qhSeries (t, A, Function.update B i β, q) := by
  rw [← (qhSeries_sub h ht β).tsum_eq, qhSeries, ← tsum_mul_left]
  exact tsum_congr fun k => term_denom t A B i hB hβ k

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
