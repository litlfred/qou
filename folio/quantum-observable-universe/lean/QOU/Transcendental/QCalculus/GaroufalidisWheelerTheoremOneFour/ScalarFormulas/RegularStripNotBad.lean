/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RegularPoints.SeriesOneDual

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `RegularStrip.not_bad`

The two scalar functions whose shifts give the cocycle of `S` and its inverse.

Archimedean step: T3 `RegularStrip.not_bad`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

theorem RegularStrip.not_bad {z τ : ℂ} {p : Param n} (h : RegularStrip z p τ) : integralPoint z p τ ∉ planeUnion planeMap planeConst := by
  rintro ⟨k, hk⟩
  have hk := (planeMap_eq_iff k _).1 hk
  rcases k with ⟨(q | _ | _), m, k⟩ | ⟨q, m, k⟩
  · exact h.nr.bb q.1.1 q.1.2 (ne_of_lt q.2) m k (by simpa [linForm, planeForm, planeM, planeN, integralPoint] using hk)
  · exact h.zl m k (by simpa [linForm, planeForm, planeM, planeN, integralPoint] using hk)
  · refine h.s m k ?_
    simpa [linForm, planeForm, planeM, planeN, integralPoint, secondForm] using hk
  · refine h.nr.ab q.1 q.2 (-(m + 1)) (-(k + 1)) ?_
    simpa [linForm, planeForm, planeM, planeN, integralPoint] using hk

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
