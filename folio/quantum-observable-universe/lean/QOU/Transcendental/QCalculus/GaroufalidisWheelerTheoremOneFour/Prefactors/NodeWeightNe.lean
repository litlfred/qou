/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.Prefactors.GenericParamOf

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `nodeWeight_ne`

The prefactors of the solutions at `t = 0`.

Archimedean step: T3 `nodeWeight_ne`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th th_S)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst InLattice Resonant)

open MathlibExt.QPochhammerTheta

variable {n : ℕ}

theorem nodeWeight_ne {ι : Type*} [Fintype ι] [DecidableEq ι] {a b : ι → ℂ} {q : ℂ} (h : GenericParam a b q) (j : ι) : nodeWeight b j ≠ 0 := by
  rw [nodeWeight_erase]
  refine Finset.prod_ne_zero_iff.2 fun i hi => inv_ne_zero (sub_ne_zero.2 fun h1 => Finset.ne_of_mem_erase hi ?_)
  have := h.b0 j
  exact (h.d i j 0 0 (by field_simp at h1; rw [pow_zero, h1])).1

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
