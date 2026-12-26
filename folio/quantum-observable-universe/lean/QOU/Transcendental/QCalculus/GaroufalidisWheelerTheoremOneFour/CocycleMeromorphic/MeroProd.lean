/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CocycleMeromorphic.MeroSum

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `mero_prod`

The continued cocycle of `S` is meromorphic in `z`, also at real `τ`.

Archimedean step: T3 `mero_prod`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

theorem mero_prod {κ : Type*} (s : Finset κ) {F : κ → ℂ → ℂ} {x : ℂ} (h : ∀ i ∈ s, MeromorphicAt (F i) x) : MeromorphicAt (fun y => ∏ i ∈ s, F i y) x := by
  induction s using Finset.cons_induction with
  | empty => simpa using MeromorphicAt.const 1 x
  | cons a s ha ih =>
    simp only [Finset.prod_cons]
    exact (h a (Finset.mem_cons_self a s)).mul (ih fun i hi => h i (Finset.mem_cons_of_mem hi))

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
