/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FirstPrefactorIdentity.ProdAbNe

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `prod_b_ne`

The first identity between the prefactors and the residues.

Archimedean step: T3 `prod_b_ne`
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

theorem prod_b_ne {τ : ℂ} (h : 0 < τ.im) {p : Param n} (hp : OffResonant p τ) : (∏ i, qPochInf (b τ p i) (e τ)) ≠ 0 :=
  Finset.prod_ne_zero_iff.2 fun i _ => by
    rw [← e_shiftB]
    refine Fin.cases ?_ (fun i => ?_) i
    · refine qPoch_ne_zero h fun k m hk => ?_
      simp only [shiftB, Fin.cons_zero] at hk
      have := congrArg im hk
      simp at this
      have h1 : 0 < τ.im + k * τ.im := by positivity
      linarith
    · refine qPoch_ne_zero h fun k m hk => hp.bl i m (-k) (by simp only [shiftB, Fin.cons_succ] at hk; push_cast; linear_combination hk)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
