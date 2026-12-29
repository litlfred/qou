/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerConnectionGeneric.MonodromyCoefEq

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `monodromyDiag_ne`

The connection formula for `|q| > 1`, off the poles of both sides.

Archimedean step: T3 `monodromyDiag_ne`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst Aconst fSol gSol InLattice Resonant phi Mexp)

open QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection (NonResonant row_eq Mexp_shift)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

open MathlibExt.QPochhammerTheta (jacobiTheta qPochInf jacobiTheta_inv)

variable {n : ℕ} {σ : ℂ}

variable (h : 0 < σ.im) {p : Param n}

include h

theorem monodromyDiag_ne (hr : -σ ∉ Resonant p) (l : Fin (n + 1)) : monodromyDiag l p σ ≠ 0 := by
  simp only [Resonant, mem_setOf_eq, not_or, not_exists, not_and] at hr
  obtain ⟨r1, r2, r3, r4, r5⟩ := hr
  rw [monodromyDiag_eq h]
  refine mul_ne_zero (Finset.prod_ne_zero_iff.2 fun k _ => ?_) (Finset.prod_ne_zero_iff.2 fun k _ => div_ne_zero (th_ne h fun hk => r2 k (lat_neg hk)) (th_ne h ?_))
  · split_ifs with hk
    · exact one_ne_zero
    · exact div_ne_zero (th_ne h fun h1 => r4 k l hk (lat_neg h1)) (th_ne h fun h1 => r1 k (lat_neg h1))
  · exact fun ⟨m, i, hk⟩ => r3 l k (lat_neg ⟨-m, -i, by push_cast; linear_combination -hk⟩)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
