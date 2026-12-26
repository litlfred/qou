/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.IntegrandDecay.ContinuousAtFaddeevPhiComp

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `continuousAt_faddeevRecip_comp`

Exponential decay of the integrand along a line.

Archimedean step: T3 `continuousAt_faddeevRecip_comp`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] {P : Type*} [TopologicalSpace P]

theorem continuousAt_faddeevRecip_comp {f T : P → ℂ} {u : P} (h : T u ∈ slitPlane) (hy : ¬ LatCone (T u) (-(1 + T u - f u)))
    (hf : ContinuousAt f u) (hT : ContinuousAt T u) : ContinuousAt (fun u => faddeevRecip (f u) (T u)) u :=
  ContinuousAt.comp (f := fun u => (f u, T u)) (g := fun p : ℂ × ℂ => faddeevRecip p.1 p.2) (analyticAt_faddeevRecip h hy).continuousAt (hf.prodMk hT)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
