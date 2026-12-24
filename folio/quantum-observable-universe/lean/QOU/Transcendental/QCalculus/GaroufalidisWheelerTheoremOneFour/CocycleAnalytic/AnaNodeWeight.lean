/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CocycleAnalytic.AnDualPoint

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `ana_nodeWeight`

The continued cocycle of `S` is analytic at regular points, for `τ` off the negative real axis.

Archimedean step: T3 `ana_nodeWeight`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

theorem ana_nodeWeight {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E] {B : E → Fin (n + 1) → ℂ} {x : E} (h : ∀ i, MultiAnalytic (fun y => B y i) x)
    (h0 : ∀ i, B x i ≠ 0) (h1 : ∀ i, i ≠ 0 → B x i / B x 0 ≠ 1) : MultiAnalytic (fun y => nodeWeight (B y) 0) x := by
  simp only [nodeWeight_erase]
  exact MultiAnalytic.prod _ fun i hi => ((MultiAnalytic.const 1).sub ((h i).div (h 0) (h0 0))).inv (sub_ne_zero.2 (h1 i (Finset.ne_of_mem_erase hi)).symm)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
