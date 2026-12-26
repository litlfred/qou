/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CurveAnalyticity.MultiAnalyticDiv

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `MultiAnalytic.prod`

Functions that are continuous and analytic along every analytic curve.

Archimedean step: T3 `MultiAnalytic.prod`
-/

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] {E' : Type*} [NormedAddCommGroup E'] [NormedSpace ℂ E'] [CompleteSpace E] [CompleteSpace E']

variable {f g : E → ℂ} {x : E}

theorem MultiAnalytic.prod {κ : Type*} (s : Finset κ) {F : κ → E → ℂ} (h : ∀ i ∈ s, MultiAnalytic (F i) x) : MultiAnalytic (fun y => ∏ i ∈ s, F i y) x := by
  induction s using Finset.cons_induction with
  | empty => simpa using MultiAnalytic.const 1
  | cons a s ha ih =>
    simp only [Finset.prod_cons]
    exact (h a (by simp)).mul (ih fun i hi => h i (by simp [hi]))

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
