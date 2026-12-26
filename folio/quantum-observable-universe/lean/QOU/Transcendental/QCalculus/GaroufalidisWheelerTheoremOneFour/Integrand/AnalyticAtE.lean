/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.Integrand.InvFaddeevPhi

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `analyticAt_e`

The integrand of the state integral, with the reciprocals continued.

Archimedean step: T3 `analyticAt_e`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

/-- the integrand with the reciprocals continued -/
noncomputable def integrand (z : ℂ) (A B : ι → ℂ) (τ y : ℂ) : ℂ := (∏ i, faddeevPhi (y + A i) τ * faddeevRecip (y + B i) τ) * e (y * z / τ)

theorem analyticAt_e (x : ℂ) : AnalyticAt ℂ (e) x := by
  unfold QOU.QCalculus.GaroufalidisWheelerSlash.e
  exact (analyticAt_const.mul analyticAt_id).cexp

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
