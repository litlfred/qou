/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CocycleMeromorphic.MeroDet

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `mero_inv`

The continued cocycle of `S` is meromorphic in `z`, also at real `τ`.

Archimedean step: T3 `mero_inv`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

theorem mero_inv {k : ℕ} {M : ℂ → Module.End ℂ (Fin k → ℂ)} {x : ℂ} (h : ∀ i j, MeromorphicAt (fun y => entry (M y) i j) x) (i j : Fin k) :
    MeromorphicAt (fun y => entry (Ring.inverse (M y)) i j) x := by
  have h1 : MeromorphicAt (fun y => detForm ℂ k (cols (M y))) x := mero_det fun i j => h j i
  simp only [entry_inverse, ← detForm_cols, Ring.inverse_eq_inv']
  refine h1.inv.mul (mero_det fun i' j' => ?_)
  by_cases hi : i' = i
  · subst hi; simp only [Function.update_self]; exact MeromorphicAt.const _ x
  · simp only [Function.update_of_ne hi]; exact h _ _

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
