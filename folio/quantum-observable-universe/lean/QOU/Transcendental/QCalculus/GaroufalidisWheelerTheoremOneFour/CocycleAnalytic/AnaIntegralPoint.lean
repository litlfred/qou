/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CocycleAnalytic.AnPoleResidue

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `ana_integralPoint`

The continued cocycle of `S` is analytic at regular points, for `τ` off the negative real axis.

Archimedean step: T3 `ana_integralPoint`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

theorem ana_integralPoint {x : PointSpace n} (h : x.2.2 ∈ slitPlane) (hr : RegularStrip x.1 x.2.1 x.2.2) : MultiAnalytic (fun x : PointSpace n => stateIntegral (integralPoint x.1 x.2.1 x.2.2)) x := by
  refine (stateIntegral_ana (p := integralPoint x.1 x.2.1 x.2.2) h hr.good).comp (φ := fun x : PointSpace n => integralPoint x.1 x.2.1 x.2.2) ?_ rfl
  exact ((an_z x).prod ((AnalyticAt.pi fun i => an_shiftA i x).prod (AnalyticAt.pi fun i => an_shiftB i x))).prod (an_t x)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
