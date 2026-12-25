/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CurveAnalyticity.MultiAnalyticInv

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `MultiAnalytic.div`

Functions that are continuous and analytic along every analytic curve.

Archimedean step: T3 `MultiAnalytic.div`
-/

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] {E' : Type*} [NormedAddCommGroup E'] [NormedSpace ℂ E'] [CompleteSpace E] [CompleteSpace E']

variable {f g : E → ℂ} {x : E}

theorem MultiAnalytic.div (hf : MultiAnalytic f x) (hg : MultiAnalytic g x) (h0 : g x ≠ 0) : MultiAnalytic (fun y => f y / g y) x := by
  simp only [div_eq_mul_inv]; exact hf.mul (hg.inv h0)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
