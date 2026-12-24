/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RemovedSwap.ConeBound
import Mathlib.Analysis.Meromorphic.Basic

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `DiffRegular.eventually`

The product extends across the positive real axis.

Archimedean step: T3 `DiffRegular.eventually`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem DiffRegular.eventually {p : StateParam ι} (h : DiffRegular p) (hs : p.2 ∈ slitPlane) : ∀ᶠ q in 𝓝 p, DiffRegular q := by
  have key : ∀ f : StateParam ι → ℂ, Continuous f → ¬ LatCone p.2 (f p) → ∀ᶠ q in 𝓝 p, ¬ LatCone q.2 (f q) := fun f hf hc => by
    have h1 : ContinuousAt (fun q : StateParam ι => (f q, q.2)) p := by fun_prop
    exact h1.eventually (eventually_not_cone hs hc)
  exact eventually_all.2 fun i => eventually_all.2 fun j => key (fun q : StateParam ι => -(1 + q.2 + q.1.2.1 i - q.1.2.2 j)) (by fun_prop) (h i j)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
