/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.IntegrandDecay.ContinuousAtFaddeevRecipComp

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `continuousAt_integrand`

Exponential decay of the integrand along a line.

Archimedean step: T3 `continuousAt_integrand`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] {P : Type*} [TopologicalSpace P]

theorem continuousAt_integrand {z T y : P → ℂ} {A B : P → ι → ℂ} {u : P} (h : T u ∈ slitPlane)
    (ho : OffPoles (A u) (B u) (T u) (y u)) (hz : ContinuousAt z u) (hT : ContinuousAt T u) (hy : ContinuousAt y u)
    (hA' : ∀ i, ContinuousAt (fun u => A u i) u) (hB : ∀ i, ContinuousAt (fun u => B u i) u) :
    ContinuousAt (fun u => integrand (z u) (A u) (B u) (T u) (y u)) u := by
  unfold integrand
  refine ContinuousAt.mul ?_ (continuous_e.continuousAt.comp ((hy.mul hz).div hT (slitPlane_ne_zero h)))
  refine tendsto_finset_prod _ fun i _ => ContinuousAt.mul ?_ ?_
  · exact continuousAt_faddeevPhi_comp h (ho i).1 (hy.add (hA' i)) hT
  · exact continuousAt_faddeevRecip_comp h (ho i).2 (hy.add (hB i)) hT

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
