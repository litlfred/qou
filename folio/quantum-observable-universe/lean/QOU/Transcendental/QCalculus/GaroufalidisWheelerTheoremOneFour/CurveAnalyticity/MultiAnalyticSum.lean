/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CurveAnalyticity.MultiAnalyticProd

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `MultiAnalytic.sum`

Functions that are continuous and analytic along every analytic curve.

Archimedean step: T3 `MultiAnalytic.sum`
-/

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] {E' : Type*} [NormedAddCommGroup E'] [NormedSpace ℂ E'] [CompleteSpace E] [CompleteSpace E']

variable {f g : E → ℂ} {x : E}

theorem MultiAnalytic.sum {κ : Type*} (s : Finset κ) {F : κ → E → ℂ} (h : ∀ i ∈ s, MultiAnalytic (F i) x) : MultiAnalytic (fun y => ∑ i ∈ s, F i y) x := by
  induction s using Finset.cons_induction with
  | empty => simpa using MultiAnalytic.const 0
  | cons a s ha ih =>
    simp only [Finset.sum_cons]
    exact (h a (by simp)).add (ih fun i hi => h i (by simp [hi]))

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
