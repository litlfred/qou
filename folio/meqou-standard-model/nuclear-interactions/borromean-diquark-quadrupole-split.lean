/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.BorromeanDiquarkQuadrupoleSplit

set_option autoImplicit false

/-!
# Folio Block Lean Witness — `prop:borromean-diquark-quadrupole-split`

Re-exports the bundled Stage-`T2` `[CommRing R]` theorem statement for
[`prop:borromean-diquark-quadrupole-split`](borromean-diquark-quadrupole-split.md) from
[`QOU.Nuclear.BorromeanDiquarkQuadrupoleSplit`](../../quantum-observable-universe/lean/QOU/Nuclear/BorromeanDiquarkQuadrupoleSplit.lean)
with zero array imports, zero radicals, zero field classes, and zero transcendental imports.

-- Ref: [leitner2026] prop:borromean-diquark-quadrupole-split — content block
-/

namespace QOU.Nuclear.BorromeanDiquarkQuadrupoleSplitBlock

open QOU.Machinery.H3
open QOU.Nuclear.BorromeanDiquarkQuadrupoleSplit

/-- Bundled Stage-`T2` `[CommRing R]` witness for `prop:borromean-diquark-quadrupole-split`. -/
theorem prop_borromean_diquark_quadrupole_split {R : Type*} [CommRing R]
    (q q_half : Rˣ) (hhalf : (q_half : R) ^ 2 = (q : R))
    (mP dmStrong dmQuad dmNet : R)
    (hStrong : ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ 3 * dmStrong =
      borromeanSplitNum ((q : R) - ((q⁻¹ : Rˣ) : R)) * mP)
    (hQuad : ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ 3 * dmQuad =
      ((((q_half⁻¹ : Rˣ) : R)) - 1) * borromeanSplitNum ((q : R) - ((q⁻¹ : Rˣ) : R)) * mP)
    (hNet : dmNet = dmStrong + dmQuad) :
    let h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
    let twoQ : R := (q : R) + ((q⁻¹ : Rˣ) : R)
    (borromeanV3 h - 1 =
       -(h ^ 4) • (1 : H3A R h) -
       (h ^ 3 * (h ^ 2 + 1)) • sigma₀ h +
       (h ^ 3) • sigma₁ h +
       (h ^ 2 * (h ^ 2 + 1)) • (sigma₀ h * sigma₁ h) -
       (h ^ 2) • (sigma₁ h * sigma₀ h) ∧
     jm₂ h * jm₃ h = jm₃ h * jm₂ h ∧
     (∀ x : H3A R h, centralProj21 h * x = x * centralProj21 h) ∧
     centralProj21 h * centralProj21 h = (-(h ^ 2) * (h ^ 2 + 3) ^ 2) • centralProj21 h ∧
     centralProj21 h * (borromeanV2 h + (1 + h ^ 2) • borromeanV h + 1) = 0 ∧
     centralProj21 h *
       (borromeanV3 h - (h ^ 2 * (h ^ 2 + 2)) • borromeanV h - (1 + h ^ 2) • 1) = 0) ∧
    (chiNF (q : R) (borromeanV3 h).v = 1 ∧
     chiNF (-((q⁻¹ : Rˣ) : R)) (borromeanV3 h).v = 1 ∧
     chi21R h (borromeanV h) = -(1 + h ^ 2) ∧
     chi21R h (borromeanV3 h) = 2 - 3 * h ^ 4 - h ^ 6 ∧
     diquarkScalarProj q + diquarkAxialProj q = twoQ • (1 : H3A R h) ∧
     diquarkScalarProj q * diquarkAxialProj q = 0 ∧
     chi21R h (diquarkContrast h * borromeanV3 h) = diquarkPolarizationNum h) ∧
    ((∀ e₁ e₂ e₃ y : R, chargeQuad (e₁ + y) (e₂ + y) (e₃ + y) = chargeQuad e₁ e₂ e₃) ∧
     chargeQuad (clearedUpCharge : R) clearedUpCharge clearedDownCharge +
       chargeQuad clearedUpCharge clearedDownCharge clearedUpCharge +
       chargeQuad clearedDownCharge clearedUpCharge clearedUpCharge = 0 ∧
     clearedPairCharge (clearedDownCharge : R) clearedDownCharge clearedUpCharge -
       clearedPairCharge clearedUpCharge clearedUpCharge clearedDownCharge = -3 ∧
     quadPair₃ (qCartanQuadContrast h) flavourScalarVec flavourAxialVec = 0 ∧
     h * chi21R h (diquarkScalarProj q * borromeanV3 h) +
       (-h) * chi21R h (diquarkAxialProj q * borromeanV3 h) = borromeanSplitNum h) ∧
    ((q_half : R) ^ 15 * (((q_half⁻¹ : Rˣ) : R) ^ 3) = (q : R) ^ 6 ∧
     twoQ ^ 3 * dmNet = (((q_half⁻¹ : Rˣ) : R)) * borromeanSplitNum h * mP ∧
     (q : R) * (twoQ ^ 6) * (dmNet ^ 2) = (borromeanSplitNum h * mP) ^ 2) :=
  borromean_diquark_quadrupole_split_package q q_half hhalf mP dmStrong dmQuad dmNet hStrong hQuad hNet

end QOU.Nuclear.BorromeanDiquarkQuadrupoleSplitBlock
