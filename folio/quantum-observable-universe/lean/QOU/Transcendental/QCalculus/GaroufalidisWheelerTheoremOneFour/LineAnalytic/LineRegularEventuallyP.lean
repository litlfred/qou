/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LineAnalytic.LineRegularEventually

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `LineRegular.eventually_p`

The state integral is analytic in all parameters.

Archimedean step: T3 `LineRegular.eventually_p`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

variable {ι : Type*} [Fintype ι]

theorem LineRegular.eventually_p {d : ℂ} {p : StateParam ι} (h : LineRegular d p) : ∀ᶠ q in 𝓝 p, LineRegular d q :=
  (show ContinuousAt (fun q : StateParam ι => (d, q)) p by fun_prop).eventually h.eventually

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
