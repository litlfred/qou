/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CocycleMeromorphic.MeroProd

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `mero_det`

The continued cocycle of `S` is meromorphic in `z`, also at real `τ`.

Archimedean step: T3 `mero_det`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

theorem mero_det {k : ℕ} {v : ℂ → Fin k → Fin k → ℂ} {x : ℂ} (h : ∀ i j, MeromorphicAt (fun y => v y i j) x) : MeromorphicAt (fun y => detForm ℂ k (v y)) x := by
  obtain ⟨c, hc⟩ := detForm_eq_sum ℂ k
  simp only [hc]
  exact mero_sum _ fun r _ => (MeromorphicAt.const _ x).mul (mero_prod _ fun j _ => h _ _)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
