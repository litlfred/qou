/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Standard Model Sector Architecture: `smTriangle` Threshold-Charge Classification (`[CommRing R]`)

Pure ring-first (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`)
algebraic classification of Sector-Architecture intermediate thresholds closing the minimal-SM
1-loop coupling triangle (`P-T3` / `P-T4`) — zero `ℝ`, zero `ℂ`, zero `Field`, zero `Matrix`,
zero `Classical`:

1. **Exact 1-loop threshold triangle identity (`smTriangle_threshold_exact`):**
   Working in `30×`-cleared integer 1-loop slopes (`b_SM = (123, -95, -210)` for `(41/10, -19/6, -7)`)
   and arbitrary `30×`-cleared threshold shifts `(d₁, d₂, d₃)`, proves over any `[CommRing R]` that
   both the unification coupling `aUV` and UV log-scale `tUV` cancel identically:
   `smTriangle (aUV + 123 tUV + d₁ tInt) (aUV - 95 tUV + d₂ tInt) (aUV - 210 tUV + d₃ tInt) = triangleCharge d₁ d₂ d₃ * tInt`,
   where `triangleCharge d₁ d₂ d₃ = 115 d₁ - 333 d₂ + 218 d₃`.
2. **Sign-obstruction exclusion theorem (`positive_triangle_charge_excludes_closure`):**
   In any strictly ordered commutative ring, whenever `smTri < 0` (the empirical SM deficit
   `smTriangleInv(M_Z) ≈ -1217.0 < 0`) and `0 < tInt`, any threshold with `0 ≤ triangleCharge`
   is algebraically excluded (`smTri ≠ triangleCharge * tInt`).
3. **Complete Sector-Architecture `End(V ⊕ W*)` / `Sym²` / `Λ²` multiplet sign table
   (`end_multiplet_triangle_charge_signs`, `end_color_and_leptoquark_excluded`):**
   Certifies over `ℤ` (and `[IsStrictOrderedRing R]`) that color octet `Σ₈` (`+3270` / `+13080`),
   off-diagonal `X_LQ` (`+60` / `+240`), color triplet `T_col` (`+1320`), color sextet `S₆` (`+7290`),
   and determinant line `L` alone (`+2760`) all have strictly positive triangle charge and are
   **excluded** as standalone thresholds, whereas weak triplets `Σ₃` (`-13320`), vector-like quark
   doublet `Q_VL` (`-10800`), and `Δ_L` (`-18360`) have negative triangle charge.
4. **Colorless Sector 2+4 family `Δ_L ⊕ k L` (`colorless_deltaL_kL_family`,
   `colorless_threshold_preserves_alpha3`):**
   Proves `d₃ = 0` preserves pure-SM `α₃` running identically (protecting the Split Levi Branch 2
   `c₃ = q₀⁻¹⁴/⁵` seesaw bridge), computes `triangleCharge (72 + 24 k) 80 0 = -18360 + 2760 k`,
   certifies `< 0 ↔ k ≤ 6` over `ℤ`, and proves the exact `k = 2` (`Δ_L ⊕ 2 L` Dirac) certificate:
   `(d₁, d₂, d₃) = (120, 80, 0)`, exact hypercharge-to-weak slope ratio `2 d₁ = 3 d₂`, and
   `triangleCharge 120 80 0 = -12840` (`30 · (-428)`).

`0` `sorry`, `0` custom axioms.
-/

set_option autoImplicit false

namespace QOU.StandardModel.TriangleThresholdChargeClassification

section CommRingLayer

variable {R : Type*} [CommRing R]

/-- Minimal-SM 1-loop coupling-triangle invariant `115 α₁⁻¹ - 333 α₂⁻¹ + 218 α₃⁻¹`. -/
def smTriangle (invA1 invA2 invA3 : R) : R :=
  115 * invA1 - 333 * invA2 + 218 * invA3

/-- `30×`-cleared threshold triangle charge `T₃₀(d₁, d₂, d₃) = 115 d₁ - 333 d₂ + 218 d₃`. -/
def triangleCharge (d1 d2 d3 : R) : R :=
  115 * d1 - 333 * d2 + 218 * d3

/-- **Exact 1-loop threshold triangle identity (`smTriangle_threshold_exact`).**
Over any `[CommRing R]`, both the unified coupling `aUV` and total UV log-span `tUV` cancel
identically, isolating `triangleCharge d1 d2 d3 * tInt`. -/
theorem smTriangle_threshold_exact (aUV tUV tInt d1 d2 d3 : R) :
    smTriangle (aUV + 123 * tUV + d1 * tInt)
               (aUV - 95 * tUV + d2 * tInt)
               (aUV - 210 * tUV + d3 * tInt) =
    triangleCharge d1 d2 d3 * tInt := by
  unfold smTriangle triangleCharge
  ring

/-- Linearity of `triangleCharge` under multiplet direct sums and scalar multiplicity. -/
theorem triangleCharge_linear (d1 d2 d3 e1 e2 e3 k : R) :
    triangleCharge (d1 + e1) (d2 + e2) (d3 + e3) =
      triangleCharge d1 d2 d3 + triangleCharge e1 e2 e3 ∧
    triangleCharge (k * d1) (k * d2) (k * d3) =
      k * triangleCharge d1 d2 d3 := by
  unfold triangleCharge
  constructor <;> ring

/-- **Exact `α₃`-decoupling of colorless thresholds (`colorless_threshold_preserves_alpha3`).**
Any Sector 2+4 threshold with `d₃ = 0` leaves the `SU(3)_c` 1-loop running trajectory
`aUV - 210 * tUV` identically unchanged over every `[CommRing R]`. -/
theorem colorless_threshold_preserves_alpha3 (aUV tUV tInt : R) :
    aUV - 210 * tUV + (0 : R) * tInt = aUV - 210 * tUV := by
  ring

/-- Exact `triangleCharge` formula and `k = 2` (`Δ_L ⊕ 2 L` Dirac) ratio certificate for the
colorless Sector 2+4 family `Sym² V ⊕ k Λ² V` (`d₁(k) = 72 + 24 k`, `d₂ = 80`, `d₃ = 0`). -/
theorem colorless_deltaL_kL_ring (k : R) :
    triangleCharge (72 + 24 * k) 80 0 = -18360 + 2760 * k ∧
    triangleCharge (120 : R) 80 0 = -12840 ∧
    (2 : R) * 120 = 3 * 80 := by
  unfold triangleCharge
  refine ⟨by ring, by ring, by ring⟩

/-- **Exact `30×`-cleared integer triangle charges for all Sector-Architecture multiplets
(`end_multiplet_triangle_charge_signs`).**
Certifies exact values and strict signs over `ℤ` for every multiplet in `End(V ⊕ W*)`,
`V ⊗ W*`, `U = V ⊕ W*`, `Sym²(U)`, and `Λ²(U)`. -/
theorem end_multiplet_triangle_charge_signs :
    -- Excluded positive-charge multiplets (T > 0):
    (triangleCharge (0 : ℤ) 0 15 = 3270 ∧ 0 < triangleCharge (0 : ℤ) 0 15) ∧
    (triangleCharge (0 : ℤ) 0 60 = 13080 ∧ 0 < triangleCharge (0 : ℤ) 0 60) ∧
    (triangleCharge (25 : ℤ) 15 10 = 60 ∧ 0 < triangleCharge (25 : ℤ) 15 10) ∧
    (triangleCharge (100 : ℤ) 60 40 = 240 ∧ 0 < triangleCharge (100 : ℤ) 60 40) ∧
    (triangleCharge (2 : ℤ) 0 5 = 1320 ∧ 0 < triangleCharge (2 : ℤ) 0 5) ∧
    (triangleCharge (16 : ℤ) 0 25 = 7290 ∧ 0 < triangleCharge (16 : ℤ) 0 25) ∧
    (triangleCharge (24 : ℤ) 0 0 = 2760 ∧ 0 < triangleCharge (24 : ℤ) 0 0) ∧
    -- Negative-charge multiplets (T < 0):
    (triangleCharge (0 : ℤ) 10 0 = -3330 ∧ triangleCharge (0 : ℤ) 10 0 < 0) ∧
    (triangleCharge (0 : ℤ) 40 0 = -13320 ∧ triangleCharge (0 : ℤ) 40 0 < 0) ∧
    (triangleCharge (4 : ℤ) 60 40 = -10800 ∧ triangleCharge (4 : ℤ) 60 40 < 0) ∧
    (triangleCharge (3 : ℤ) 5 0 = -1320 ∧ triangleCharge (3 : ℤ) 5 0 < 0) ∧
    (triangleCharge (72 : ℤ) 80 0 = -18360 ∧ triangleCharge (72 : ℤ) 80 0 < 0) ∧
    (triangleCharge (120 : ℤ) 80 0 = -12840 ∧ triangleCharge (120 : ℤ) 80 0 < 0) := by
  unfold triangleCharge
  norm_num

/-- Exact integer cutoff on `L`-multiplicity in `Δ_L(Dirac) ⊕ k L(Dirac)`:
`triangleCharge (72 + 24 k) 80 0 < 0 ↔ k ≤ 6` over `ℤ`. -/
theorem colorless_deltaL_kL_neg_iff (k : ℤ) :
    triangleCharge (72 + 24 * k) 80 0 < 0 ↔ k ≤ 6 := by
  unfold triangleCharge
  omega

end CommRingLayer

section OrderedCommRingLayer

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Sign-obstruction exclusion theorem (`positive_triangle_charge_excludes_closure`).**
In any strictly ordered commutative ring, a negative minimal-SM coupling triangle (`smTri < 0`)
cannot be closed by any intermediate threshold with `0 < tInt` and `0 ≤ T_charge`. -/
theorem positive_triangle_charge_excludes_closure {smTri T_charge tInt : R}
    (hTri : smTri < 0) (ht : 0 < tInt) (hT : 0 ≤ T_charge) :
    smTri ≠ T_charge * tInt := by
  have hnn : 0 ≤ T_charge * tInt := mul_nonneg hT (le_of_lt ht)
  exact ne_of_lt (lt_of_lt_of_le hTri hnn)

/-- **Standalone exclusion of color-octet `Σ₈`, off-diagonal `X_LQ`, `T_col`, `S₆`, and `L`
(`end_color_and_leptoquark_excluded`).**
Over any strictly ordered commutative ring with `smTri < 0` and `0 < tInt`, none of the
positive-charge Sector-Architecture multiplets can close the minimal-SM coupling triangle. -/
theorem end_color_and_leptoquark_excluded {smTri tInt : R}
    (hTri : smTri < 0) (ht : 0 < tInt) :
    smTri ≠ triangleCharge (0 : R) 0 15 * tInt ∧
    smTri ≠ triangleCharge (0 : R) 0 60 * tInt ∧
    smTri ≠ triangleCharge (25 : R) 15 10 * tInt ∧
    smTri ≠ triangleCharge (100 : R) 60 40 * tInt ∧
    smTri ≠ triangleCharge (2 : R) 0 5 * tInt ∧
    smTri ≠ triangleCharge (16 : R) 0 25 * tInt ∧
    smTri ≠ triangleCharge (24 : R) 0 0 * tInt := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    exact positive_triangle_charge_excludes_closure hTri ht (by unfold triangleCharge; norm_num)

end OrderedCommRingLayer

end QOU.StandardModel.TriangleThresholdChargeClassification
