/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.Assembly.HalfExists

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `ana_two`

The modularity clause, for every matrix in `SL(2, ℤ)`.

Archimedean step: T3 `ana_two`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one jfac nfac actT cocycle slash entries_det jfac_mul actT_mul cutPlane latticeTranslates)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric

open scoped MatrixGroups

open MathlibExt.QPochhammerTheta

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

variable {n : ℕ}

theorem ana_two {f : ℂ × ℂ → ℂ} {x : ℂ × ℂ} (h : MultiAnalytic f x) : AnalyticAt ℂ f x := by
  obtain ⟨U, hU, ho, hx⟩ := _root_.mem_nhds_iff.1 h
  refine Complex.analyticAt_of_separately ho (fun y hy => (hU hy).1.continuousWithinAt) (fun y hy => ?_) (fun y hy => ?_) hx
  · exact (hU hy).2 (fun z => (z, y.2)) y.1 (analyticAt_id.prod analyticAt_const) rfl
  · exact (hU hy).2 (fun z => (y.1, z)) y.2 (analyticAt_const.prod analyticAt_id) rfl

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
