/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ShiftedParameters.PoleResidueEq
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `GenericParam_of`

The prefactors of the solutions at `t = 0`.

Archimedean step: T3 `GenericParam_of`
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

/-- the prefactor of the `j`-th solution at `t = 0` -/
noncomputable def prefactor (j : Fin (n + 1)) (z : ℂ) (p : Param n) (τ : ℂ) : ℂ :=
  Bconst j p τ * jacobiTheta ((e τ)⁻¹ * b τ p j * e z) (e τ) / jacobiTheta (e z) (e τ)

theorem GenericParam_of {τ : ℂ} (h : 0 < τ.im) {p : Param n} (hp : OffResonant p τ) : GenericParam (a p) (b τ p) (e τ) := by
  refine ⟨e_ne_zero _, norm_e_lt h, fun i => e_ne_zero _, fun i => by rw [← e_shiftB]; exact e_ne_zero _, fun i j m k hmk => ?_⟩
  rw [← e_shiftB, ← e_shiftB, ← e_nat_mul, ← e_nat_mul, ← e_add, ← e_add] at hmk
  have h1 : e (shiftB τ p i + m * τ - (shiftB τ p j + k * τ)) = 1 := by rw [e_sub, hmk, div_self (e_ne_zero _)]
  obtain ⟨l, hl⟩ := e_eq_one h1
  have hij : i = j := by
    by_contra hij
    exact hp.bb i j hij l (k - m) (by push_cast; linear_combination hl)
  subst hij
  refine ⟨rfl, ?_⟩
  have := congrArg im hl
  simp only [add_sub_add_left_eq_sub, sub_im, mul_im, natCast_im, natCast_re, intCast_im, zero_mul, add_zero] at this
  exact_mod_cast mul_right_cancel₀ h.ne' (sub_eq_zero.1 this)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
