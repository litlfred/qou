/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.PeriodSwap.OffTruePolesNotTr

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `OffTruePoles.eventually`

Exchange of the periods, and the continuation to the lower half plane.

Archimedean step: T3 `OffTruePoles.eventually`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem OffTruePoles.eventually {p : StateParam ι} (h : OffTruePoles p) (hs : p.2 ∈ slitPlane) : ∀ᶠ q in 𝓝 p, OffTruePoles q := by
  have key : ∀ f : StateParam ι → ℂ, Continuous f → ¬ LatCone p.2 (f p) → ∀ᶠ q in 𝓝 p, ¬ LatCone q.2 (f q) := fun f hf hc => by
    have h1 : ContinuousAt (fun q : StateParam ι => (f q, q.2)) p := by fun_prop
    exact h1.eventually (eventually_not_cone hs hc)
  filter_upwards [key (fun q : StateParam ι => -q.1.1) (by fun_prop) h.z,
    key (fun q : StateParam ι => q.1.1 + ∑ i, (q.1.2.1 i - q.1.2.2 i)) (by fun_prop) h.w,
    eventually_all.2 fun i => eventually_all.2 fun j => key (fun q : StateParam ι => -(1 + q.2 + q.1.2.1 i - q.1.2.2 j)) (by fun_prop) (h.ab i j)] with q h1 h2 h3 using ⟨h1, h2, h3⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
