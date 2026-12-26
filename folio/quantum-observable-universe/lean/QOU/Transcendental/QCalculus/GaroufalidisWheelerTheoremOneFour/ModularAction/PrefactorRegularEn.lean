/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CocycleMeromorphic.ContCocycleSInvMero

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `PrefactorRegular.en`

The action of `SL(2, ℤ)` on regular points and resonances.

Archimedean step: T3 `PrefactorRegular.en`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one jfac nfac actT cocycle slash entries_det)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b InLattice Resonant kappaU Bconst)

open scoped MatrixGroups

open MathlibExt.QPochhammerTheta

variable {n : ℕ}

theorem PrefactorRegular.en {z τ : ℂ} {p : Param n} (h : 0 < τ.im) (hr : RegularStrip z p τ) (hE : PrefactorRegular z p τ) : PrefactorNonzero z p τ := fun j => by
  refine Fin.cases ?_ (fun j => ?_) j
  · rw [prefactor_zero h hr.zl]; exact one_ne_zero
  · rw [prefactor_succ, Bconst_succ]
    have hp := hr.nr
    have q1 : qPochInf (e τ) (e τ) ≠ 0 := qPoch_ne_zero h fun k m hk => by
      have := congrArg im hk
      simp at this
      have h1 : 0 < τ.im + k * τ.im := by positivity
      linarith
    refine div_ne_zero (mul_ne_zero (div_ne_zero (mul_ne_zero (div_ne_zero (mul_ne_zero (prod_a_ne h hp) (split_dual (GenericParam_of h hp) _).2)
      (mul_ne_zero (prod_ab_ne h hp _) (prod_b_ne h hp))) (pow_ne_zero 3 q1)) ?_) ?_) (th_ne_zero h hr.zl)
    · exact th_ne_zero h fun m k hk => hp.bl j m (k + 1) (by push_cast; linear_combination hk)
    · exact th_ne_zero h fun m k hk => hE j ⟨m, k + 1, by push_cast; linear_combination hk⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
