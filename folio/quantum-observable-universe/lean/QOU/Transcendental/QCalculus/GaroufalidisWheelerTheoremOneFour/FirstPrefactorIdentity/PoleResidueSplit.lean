/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FirstPrefactorIdentity.ProdBNe

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `poleResidue_split`

The first identity between the prefactors and the residues.

Archimedean step: T3 `poleResidue_split`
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

/-- the residue prefactors, split -/
theorem poleResidue_split {τ : ℂ} (h : 0 < τ.im) {p : Param n} (hp : OffResonant p τ) (z : ℂ) (j : Fin (n + 1)) :
    poleResidue z (shiftA p) (shiftB τ p) τ j =
      (∏ i, qPochInf (e (-1 / τ) * a (τ⁻¹ • p) i / b (-1 / τ) (τ⁻¹ • p) j) (e (-1 / τ))) *
      (∏ i, qPochInf (e τ * b τ p i / b τ p j) (e τ)) * nodeWeight (b (-1 / τ) (τ⁻¹ • p)) j * qPochInf (e (-1 / τ)) (e (-1 / τ)) * e (polePoint (shiftB τ p) τ j * z / τ) * resPh τ /
      ((∏ i, qPochInf (e τ * a p i / b τ p j) (e τ)) * qPochInf (e τ) (e τ) *
        ∏ i, qPochInf (e (-1 / τ) * b (-1 / τ) (τ⁻¹ • p) i / b (-1 / τ) (τ⁻¹ • p) j) (e (-1 / τ))) := by
  have g1 := GenericParam_of h hp
  have g2 := GenericParam_of (dual_im h) (hp.sw (im_swapPeriods h))
  have h1 := (split_dual g2 j).1
  have h2 : ∏ i ∈ Finset.univ.erase j, qPochInf (e τ * b τ p i / b τ p j) (e τ) = (∏ i, qPochInf (e τ * b τ p i / b τ p j) (e τ)) / qPochInf (e τ) (e τ) := by
    have h3 := (split_dual g1 j).2
    rw [← Finset.mul_prod_erase _ _ (Finset.mem_univ j), mul_div_cancel_right₀ _ (g1.b0 j)] at h3 ⊢
    rw [mul_div_cancel_left₀ _ (mul_ne_zero_iff.1 h3).1]
  rw [poleResidue_eq h hp, Finset.prod_div_distrib, Finset.prod_div_distrib, h2, div_eq_mul_inv _ (∏ i ∈ Finset.univ.erase j, _), h1]
  simp only [div_eq_mul_inv, mul_inv]; ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
