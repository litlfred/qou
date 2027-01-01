/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.TypeBHiggsPoleSplit

set_option autoImplicit false

/-!
# Folio Block Lean Witness — `prop:type-b-higgs-pole-split`

Re-exports the bundled `[CommRing R]` theorem statement for
[`prop:type-b-higgs-pole-split`](type-b-higgs-pole-split.md) from
[`QOU.Nuclear.TypeBHiggsPoleSplit`](../../quantum-observable-universe/lean/QOU/Nuclear/TypeBHiggsPoleSplit.lean)
together with the rational non-vacuity witness for `TypeBHiggsPoleSplitClass`,
with zero transcendental imports (`outside boundary: 0`).

-- Ref: [leitner2026] prop:type-b-higgs-pole-split — content block
-/

namespace QOU.Nuclear.TypeBHiggsPoleSplitBlock

open QOU.Machinery.H4
open QOU.Nuclear.TypeBHiggsPoleSplit

/-- Bundled `[CommRing R]` witness for `prop:type-b-higgs-pole-split`. -/
theorem prop_type_b_higgs_pole_split
    {R : Type*} [CommRing R] (q : Rˣ) (z : R)
    (hz : z * ((q : R) ^ 2 + 1) = (q : R) ^ 3)
    (τ : H4A R ((q : R) - ((q⁻¹ : Rˣ) : R)) →ₗ[R] R)
    (hcyc : ∀ a b, τ (a * b) = τ (b * a))
    (mMu fBor rPe deltaK trMP1 lambdaBor : R)
    (hpin : 2 * mMu * fBor - (12 - deltaK) = rPe)
    (hdk : 3 * deltaK = -trMP1 * lambdaBor) :
    let h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
    (poleD₁ h = 1 + h • gen₀ h ∧
     poleD₁ h * poleD₁ h = (h ^ 2 + 2) • poleD₁ h - 1 ∧
     (poleD₁ h - ((q : R) ^ 2) • (1 : H4A R h)) *
       (poleD₁ h - (((q⁻¹ : Rˣ) : R) ^ 2) • (1 : H4A R h)) = 0 ∧
     poleD₁ h * gen₁ h * poleD₁ h * gen₁ h = gen₁ h * poleD₁ h * gen₁ h * poleD₁ h ∧
     poleD₁ h * gen₂ h = gen₂ h * poleD₁ h ∧
     gen₂ h * gen₂Inv h = 1 ∧
     gen₂Inv h * gen₂ h = 1 ∧
     gen₁ h * gen₂ h * gen₁ h = gen₂ h * gen₁ h * gen₂ h) ∧
    (poleSplitP₁ h =
       (h ^ 3) • (ts₁s₂s₀ h - ts₂s₁s₀ h) +
       (h ^ 4) • (ts₂s₀ h - ts₁s₀ h) +
       (h ^ 5) • (ts₁s₂s₀ h - ts₀ h) -
       (h ^ 6) • ts₁s₀ h ∧
     poleSplitP₁ h = (h ^ 3) • poleSplitKernel h ∧
     poleSplitP₁ (0 : R) = 0 ∧
     ts₁s₂s₀ h - ts₂s₁s₀ h = ts₁s₀ h * gen₂ h - gen₂ h * ts₁s₀ h ∧
     τ (ts₁s₂s₀ h - ts₂s₁s₀ h) = 0 ∧
     τ (poleSplitP₁ h) =
       h ^ 4 * (τ (ts₂s₀ h - ts₁s₀ h) + h * τ (ts₁s₂s₀ h - ts₀ h) - h ^ 2 * τ (ts₁s₀ h))) ∧
    (chi4R q (poleSplitP₁ h).v = 0 ∧
     chi1111R q (poleSplitP₁ h).v = 0 ∧
     chi31R q (poleSplitP₁ h).v = -((q : R) ^ 4 * h ^ 4) ∧
     chi31R q (poleSplitP₁ h).v = -(((q : R) ^ 2 - 1) ^ 4) ∧
     chi22R h (poleSplitP₁ h).v = (((q⁻¹ : Rˣ) : R) ^ 2) * h ^ 4 * ((q : R) ^ 4 + (q : R) ^ 2 + 1) ∧
     chi211R q (poleSplitP₁ h).v = -((((q⁻¹ : Rˣ) : R) ^ 4) * h ^ 4) ∧
     chi211R q (poleSplitP₁ h).v - chi31R q (poleSplitP₁ h).v =
       ((q : R) ^ 4 - (((q⁻¹ : Rˣ) : R) ^ 4)) * h ^ 4 ∧
     trProtonFlagUp q = -((((q⁻¹ : Rˣ) : R) ^ 4) * h ^ 4) ∧
     trNeutronFlagUp q = h ^ 4 ∧
     trNeutronFlagUp q - trProtonFlagUp q = (1 + (((q⁻¹ : Rˣ) : R) ^ 4)) * h ^ 4) ∧
    (trM4 z h (poleSplitP₁ h).v = h ^ 5 * z * (z ^ 2 - h * z - 1) ∧
     (q : R) ^ 2 * ((q : R) ^ 2 + 1) ^ 3 * trM4 z h (poleSplitP₁ h).v =
       -(((q : R) ^ 2 - 1) ^ 5 * ((q : R) ^ 4 + (q : R) ^ 2 + 1)) ∧
     3 * (2 * mMu * fBor - 12 - rPe) = trMP1 * lambdaBor) :=
  type_b_higgs_pole_split_package q z hz τ hcyc mMu fBor rPe deltaK trMP1 lambdaBor hpin hdk

end QOU.Nuclear.TypeBHiggsPoleSplitBlock
