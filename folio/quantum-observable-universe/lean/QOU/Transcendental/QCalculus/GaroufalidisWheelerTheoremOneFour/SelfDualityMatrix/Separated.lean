/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SelfDualityMatrix.ContSolutionEq
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.InversionCocycle.EIntMul
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SelfDuality.LowerWronskDual
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerSolutionsDual.LowerWronskRow
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CocycleRelation.WronskContDet

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Proposition 3.1: `OffResonant.separated`

A step of the proof of equation (119), the self-duality of the solution matrices.

Archimedean step: T3 `OffResonant.separated`

-- Ref: [garoufalidis-wheeler-modular] §3.2, Proposition 3.1.
-/

open Finset

open Polynomial (aeval aeval_eq_sum_range')

open MathlibExt.QPochhammerTheta

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

open MathlibExt.QDifference Module.End

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst InLattice Resonant)

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

variable {n : ℕ}

/-- The parameters of the theorem are separated. -/
theorem OffResonant.separated {p : Param n} {τ : ℂ} (h : 0 < τ.im) (hp : OffResonant p τ) :
    Separated (a p) (b τ p) (e τ) := by
  have key : ∀ (x y : ℂ) (m : ℤ), e x = e y * e τ ^ m → ∃ k l : ℤ, x - y = k + l * τ := by
    intro x y m hxy
    have h1 : e (x - (y + m * τ)) = 1 := by
      rw [e_sub, e_add, e_int_mul, hxy,
        div_self (mul_ne_zero (e_ne_zero _) (zpow_ne_zero _ (e_ne_zero _)))]
    obtain ⟨l, hl⟩ := e_eq_one h1
    exact ⟨l, m, by linear_combination hl⟩
  refine ⟨e_ne_zero _, norm_e_lt h, b_ne τ p, rfl, fun i j hij m hm => ?_, fun i j m hm => ?_⟩
  · rw [← e_shiftB, ← e_shiftB] at hm
    obtain ⟨k, l, hkl⟩ := key _ _ _ hm
    exact hp.bb i j hij k l hkl
  · rw [← e_shiftB] at hm
    obtain ⟨k, l, hkl⟩ := key (p.1 i) _ _ hm
    exact hp.ab i j (k - 1) l (by rw [shiftA]; push_cast; linear_combination hkl)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
