/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FaddeevSymmetry.IsOpenNotCone

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `isPreconnected_compl_countable`

The symmetry of the quantum dilogarithm that exchanges the periods `1` and `τ`.

Archimedean step: T3 `isPreconnected_compl_countable`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift jacobiTheta)

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

theorem isPreconnected_compl_countable {S : Set ℂ} (hS : S.Countable) : IsPreconnected Sᶜ :=
  (hS.isConnected_compl_of_one_lt_rank (by simp [Complex.rank_real_complex])).isPreconnected

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
