/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.PoleRemoval.AnFac

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `an_poleKiller`

The product that removes the first poles in `z`.

Archimedean step: T3 `an_poleKiller`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem an_poleKiller (N : ℕ) {p : StateParam ι} (hτ : p.2 ≠ 0) : AnalyticAt ℂ (poleKiller N : StateParam ι → ℂ) p :=
  ((Finset.analyticAt_fun_prod _ fun k _ => (an_fac p hτ k).1).mul (Finset.analyticAt_fun_prod _ fun k _ => (an_fac p hτ k).2.1)).mul
    ((Finset.analyticAt_fun_prod _ fun k _ => (an_fac p hτ k).2.2.1).mul (Finset.analyticAt_fun_prod _ fun k _ => (an_fac p hτ k).2.2.2))

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
