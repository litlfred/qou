/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CocycleMeromorphic.MeroInv

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `mero_mul`

The continued cocycle of `S` is meromorphic in `z`, also at real `τ`.

Archimedean step: T3 `mero_mul`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

theorem mero_mul {k : ℕ} {M N : ℂ → Module.End ℂ (Fin k → ℂ)} {x : ℂ} (h : ∀ i j, MeromorphicAt (fun y => entry (M y) i j) x)
    (h' : ∀ i j, MeromorphicAt (fun y => entry (N y) i j) x) (i j : Fin k) : MeromorphicAt (fun y => entry (M y * N y) i j) x := by
  simp only [entry_mul]
  exact mero_sum _ fun l _ => (h _ _).mul (h' _ _)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
