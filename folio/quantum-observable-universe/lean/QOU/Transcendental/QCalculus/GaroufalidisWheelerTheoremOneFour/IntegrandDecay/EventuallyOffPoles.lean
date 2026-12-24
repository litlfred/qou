/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.IntegrandDecay.ContinuousAtIntegrand

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `eventually_off_poles`

Exponential decay of the integrand along a line.

Archimedean step: T3 `eventually_off_poles`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] {P : Type*} [TopologicalSpace P]

theorem eventually_off_poles {T y : P → ℂ} {A B : P → ι → ℂ} {u : P} (h : T u ∈ slitPlane)
    (ho : OffPoles (A u) (B u) (T u) (y u)) (hT : ContinuousAt T u) (hy : ContinuousAt y u)
    (hA' : ∀ i, ContinuousAt (fun u => A u i) u) (hB : ∀ i, ContinuousAt (fun u => B u i) u) :
    ∀ᶠ u in 𝓝 u, OffPoles (A u) (B u) (T u) (y u) := by
  refine eventually_all.2 fun i => ?_
  have c1 : ContinuousAt (fun u => (-(y u + A u i), T u)) u := (hy.add (hA' i)).neg.prodMk hT
  have c2 : ContinuousAt (fun u => (-(1 + T u - (y u + B u i)), T u)) u :=
    ((continuousAt_const.add hT).sub (hy.add (hB i))).neg.prodMk hT
  exact (c1.eventually (eventually_not_cone h (ho i).1)).and (c2.eventually (eventually_not_cone h (ho i).2))

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
