/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.DualParameters.ESum

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `faddeevRecip_pair`

The dual parameters, and the product of a residue and its dual.

Archimedean step: T3 `faddeevRecip_pair`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst InLattice Resonant)

variable {n : ℕ}

theorem faddeevRecip_pair {τ w : ℂ} (h : 0 < τ.im) (hw : OffLattice w τ) : faddeevRecip (1 + τ + w) τ * faddeevRecip (1 + τ - w) τ =
    (faddeevPhi ((1 + τ) / 2) τ ^ 2)⁻¹ * e (-((w - (1 + τ) / 2) ^ 2 / (2 * τ))) * ((1 - e w)⁻¹ * (1 - e (w / τ))⁻¹) := by
  have hs : τ ∈ slitPlane := Or.inr h.ne'
  have h0 := im_swapPeriods h
  have nl : ∀ m k : ℤ, ¬ LatCone τ (-w + m + k * τ) := fun m k ⟨m', k', hk⟩ => hw (m - m') (k - k') (by push_cast; linear_combination -hk)
  have nl' : ∀ m k : ℤ, ¬ LatCone τ (w + m + k * τ) := fun m k ⟨m', k', hk⟩ => hw (m' - m) (k' - k) (by push_cast; linear_combination hk)
  have e1 := faddeevRecip_add_one hs (y := -w) (by convert nl 0 (-1) using 1; push_cast; ring)
  have e2 := faddeevRecip_add_tau hs (y := -w + 1) (by convert nl 0 0 using 1; push_cast; ring)
  have c1 : ¬ LatCone τ (-(1 + τ + w)) := by convert nl (-1) (-1) using 1; push_cast; ring
  have c2 : ¬ LatCone τ (-(1 + τ - (1 + τ + w))) := by convert nl' 0 0 using 1; push_cast; ring
  have c3 : ¬ LatCone τ (-(-w)) := by convert nl' 0 0 using 1; push_cast; ring
  have c4 : ¬ LatCone τ (-(1 + τ - -w)) := by convert nl (-1) (-1) using 1; push_cast; ring
  have inv := inversion hs c1 c2
  rw [show 1 + τ - (1 + τ + w) = -w by ring] at inv
  have w1 : 1 - e w ≠ 0 := sub_ne_zero.2 fun h1 => by obtain ⟨m, hm⟩ := e_eq_one h1.symm; exact hw m 0 (by rw [hm]; push_cast; ring)
  have w2 : 1 - e (w / τ) ≠ 0 := sub_ne_zero.2 fun h1 => by
    obtain ⟨m, hm⟩ := e_eq_one h1.symm; exact hw 0 m (by rw [div_eq_iff h0] at hm; rw [hm]; push_cast; ring)
  have u1 : 1 - e (-w / τ) = -(e (w / τ))⁻¹ * (1 - e (w / τ)) := by
    rw [neg_div, e_neg]; have := e_ne_zero (w / τ); field_simp; ring
  have u2 : 1 - e (-w + 1) = -(e w)⁻¹ * (1 - e w) := by
    rw [e_add, e_one, mul_one, e_neg]; have := e_ne_zero w; field_simp; ring
  rw [u1] at e1
  rw [u2, show -w + 1 + τ = 1 + τ - w by ring] at e2
  rw [e2, ← inv_faddeevPhi hs c3 c4] at e1
  rw [← inv_faddeevPhi hs c1 c2]
  have k1 := e_ne_zero w
  have k2 := e_ne_zero (w / τ)
  have e3 : faddeevRecip (1 + τ - w) τ = (faddeevPhi (-w) τ)⁻¹ * (e w * e (w / τ)) * ((1 - e w)⁻¹ * (1 - e (w / τ))⁻¹) := by
    rw [e1]; field_simp
  have e4 : e (-((w - (1 + τ) / 2) ^ 2 / (2 * τ))) = (e ((1 + τ + w - (1 + τ) / 2) ^ 2 / (2 * τ)))⁻¹ * (e w * e (w / τ)) := by
    rw [← e_neg, ← e_add, ← e_add]; congr 1; field_simp; ring
  rw [e3, e4, show ∀ x y z u : ℂ, x⁻¹ * (y⁻¹ * z * u) = (x * y)⁻¹ * z * u from fun x y z u => by rw [mul_inv]; ring, inv, mul_inv]
  ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
