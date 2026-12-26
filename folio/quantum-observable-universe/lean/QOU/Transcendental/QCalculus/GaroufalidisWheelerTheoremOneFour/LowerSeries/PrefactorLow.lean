/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerSeries.PreLow

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `prefactor_low`

The solutions for `|q| > 1` are the dual series at `q⁻¹`.

Archimedean step: T3 `prefactor_low`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst InLattice Resonant phi)

open MathlibExt.QPochhammerTheta

variable {n : ℕ}

theorem prefactor_low {z τ : ℂ} (h : τ.im < 0) (p : Param n) (j : Fin (n + 1)) (k : ℕ) :
    prefactor j (z + k * τ) (inverseParam τ p) (-τ) = ((e τ / b τ p j) ^ k)⁻¹ * prefactor j z (inverseParam τ p) (-τ) := by
  have hi : 0 < (-τ).im := by rw [neg_im]; linarith
  have h1 := prefactor_shift' hi j z (inverseParam τ p) 0 k
  rw [show z + ((0 : ℤ) : ℂ) - k * -τ = z + k * τ by push_cast; ring] at h1
  rw [h1, b_inverseParam, e_neg]
  congr 3
  have := e_ne_zero τ; have := b_ne τ p j
  field_simp

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
