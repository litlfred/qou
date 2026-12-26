/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CurveAnalyticity.MultiAnalyticNeg

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `MultiAnalytic.inv`

Functions that are continuous and analytic along every analytic curve.

Archimedean step: T3 `MultiAnalytic.inv`
-/

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] {E' : Type*} [NormedAddCommGroup E'] [NormedSpace ℂ E'] [CompleteSpace E] [CompleteSpace E']

variable {f g : E → ℂ} {x : E}

theorem MultiAnalytic.inv (hf : MultiAnalytic f x) (h0 : f x ≠ 0) : MultiAnalytic (fun y => (f y)⁻¹) x := by
  filter_upwards [hf, hf.continuousAt.eventually_ne h0] with y h1 h2
  exact ⟨h1.1.inv₀ h2, fun u s hu hs => (h1.2 u s hu hs).inv (by rw [hs]; exact h2)⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
