/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.SeriesContiguity
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.NodeRecursion.FRel

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Proposition 3.1: `qhSeries_sub`

A step of the proof of equation (119), the self-duality of the solution matrices.

Archimedean step: T3 `qhSeries_sub`

-- Ref: [garoufalidis-wheeler-modular] §3.2, Proposition 3.1.
-/

open Finset

open Polynomial (aeval)

open MathlibExt.QPochhammerTheta MathlibExt.QDifference

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

variable {t q : ℂ} {A B : ι → ℂ}

/-- The action of `1 - x Φ` on the series, from the action on the terms. -/
theorem qhSeries_sub (h : SeriesOK (t, A, B, q)) (ht : ‖t‖ < 1) (x : ℂ) :
    HasSum (fun k => term (t, A, B, q) k * (1 - x * q ^ k))
      (qhSeries (t, A, B, q) - x * qhSeries (q * t, A, B, q)) := by
  have h1 : Summable (term (t, A, B, q)) := qhSeries_summable h ht
  have h2 : Summable (term (q * t, A, B, q)) := qhSeries_summable (w := (q * t, A, B, q)) h (by
    simp only [norm_mul]
    exact (mul_le_of_le_one_left (norm_nonneg _) h.2.1.le).trans_lt ht)
  have h3 := h1.hasSum.sub (h2.hasSum.mul_left x)
  convert h3 using 1
  · funext k; rw [term_shift]; ring
  · rfl

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
