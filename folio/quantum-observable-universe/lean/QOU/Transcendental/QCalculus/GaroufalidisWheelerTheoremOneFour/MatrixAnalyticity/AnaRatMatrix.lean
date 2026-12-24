/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.MatrixAnalyticity.AnInvertPoint

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `ana_ratMatrix`

Analyticity of matrices of functions.

Archimedean step: T3 `ana_ratMatrix`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ} {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]

theorem ana_ratMatrix {x : PointSpace n} (hr : RegularStrip x.1 x.2.1 x.2.2) (i j : Fin (n + 1)) : MultiAnalytic (fun x : PointSpace n => entry (Ring.inverse (ratMatrix x.1 x.2.1 x.2.2)) i j) x := by
  refine ana_prodMatrix (A := fun x : PointSpace n => a x.2.1) (B := fun x : PointSpace n => b x.2.2 x.2.1) (q := fun x : PointSpace n => e x.2.2) (t := fun x : PointSpace n => e x.1)
    (x := x) (fun i => ?_) (fun i => ?_) ?_ ?_ (e_ne_zero _) (fun i => b_ne _ _ i) hr.tz i j
  · simp only [← e_shiftA]; exact .of_analyticAt ((analyticAt_e _).comp (an_shiftA i x))
  · simp only [← e_shiftB]; exact .of_analyticAt ((analyticAt_e _).comp (an_shiftB i x))
  · exact .of_analyticAt ((analyticAt_e _).comp (an_t x))
  · exact .of_analyticAt ((analyticAt_e _).comp (an_z x))

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
