/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import HeckeTemperleyLieb.QIntegerCanonical
import QOU.EightfoldWay.HyperbolicMesonClaspAndDiquarkSplit

/-!
# Algebraic Characterization and Exact Obstructions for `[3]_q · [4]_q` (`§7c` Generic)

This module formalizes the pure algebraic (`[Monoid A]`, `[Field K]`, zero `ℝ`) results of
beans `qou-3l2l` and `qou-5ipv` (Issue `#9369`), separated from the archimedean `ℝ` module
`QOU.EightfoldWay.MesonKaonPionSchwingerBridge` per `AGENTS.md` §7c:

1. **Eightfold Way Split-Bundle `F = V₂ ⊕ W₃*` Quantum Dimensions (`splitBundle_sym2_w3_tensor_v2_eq_3x4`):**
   Proves over any field `K` (`q ≠ 0`, `q - q⁻¹ ≠ 0`, `q + q⁻¹ ≠ 0`) that:
   - the `W₃*` diquark square decomposes as `dim_q(Λ²_q W₃*) + dim_q(Sym²_q W₃*) = [3]_q + [3]_q[4]_q/[2]_q = [3]_q²`,
   - the `W₃ ⊗ W₃*` meson square decomposes as `dim_q(8) + 1 = [2]_q[4]_q + 1 = [3]_q²`, and
   - tensoring the symmetric diquark `Sym²_q W₃*` with the weak-isospin doublet `V₂` (`dim_q = [2]_q`)
     gives exact quantum dimension `dim_q(V₂ ⊗ Sym²_q W₃*) = [3]_q [4]_q = [2]_q + [4]_q + [6]_q`
     (matching the `j = 3` `U_q(sl₂)` quadratic Casimir `[3]_q [4]_q`), whereas the intra-octet
     kaon-to-pion multiplicity ratio is `[4]_q / [3]_q`.

2. **Exact Cyclotomic Curvature-Gap Identities for All `a · b = 12` Factorizations (`twelve_factorizations_cyclotomic_gaps`):**
   Proves over any field `K` (`q ≠ 0`, `q - q⁻¹ ≠ 0`) that among all three factorizations
   `(1, 12)`, `(2, 6)`, `(3, 4)` of `12`, the differences factor over `q + q⁻¹ - 2`:
   - `[2]_q [6]_q - [3]_q [4]_q = (q + q⁻¹ - 2) * [2]_q * [3]_q * ([2]_q + [3]_q)`,
   - `[1]_q [12]_q - [2]_q [6]_q = (q + q⁻¹ - 2) * [6]_q * ([2]_q + [3]_q) * ([3]_q + [4]_q)`.

3. **Hecke `q → 1` Odd-Clasp Collapse Obstruction (`involutive_odd_clasp_eq_sq`, `claspHecke21_pion_eq_kaon_at_one`):**
   Proves over any (possibly non-commutative) `[Monoid A]` that whenever `s₁² = 1` and `s₂² = 1`,
   `s₁ ^ (2 * k₁ + 1) * s₂ ^ (2 * k₂ + 1) * s₁ * s₂ = (s₁ * s₂) ^ 2` for all `k₁, k₂ : ℕ`, and
   specializes directly to `HyperbolicMesonClaspAndDiquarkSplit.claspHecke21` at `q = 1`:
   `claspHecke21 (1 : K) 3 3 = claspHecke21 (1 : K) 3 5` with trace `-1`. Thus bare `H₃(q)` linear
   functional / Markov-trace ratios between `(3, 5)` and `(3, 3)` collapse to `1 ≠ 12` at `q = 1`.

4. **Gell-Mann–Oakes–Renner Isospin Ratio & Dashen Equal-EM Ratio Identity (`gmor_isospin_quark_ratio_iff`, `dashen_equal_em_shift_identity`):**
   Proves `(1 + r_sd) / 2 = [3]_q [4]_q ↔ r_sd = 2 [3]_q [4]_q - 1` and
   `(R₀ * m₀_sq + dEM) / (m₀_sq + dEM) - R₀ = -(R₀ - 1) * dEM / (m₀_sq + dEM)`.
-/

set_option autoImplicit false

namespace QOU.EightfoldWay
namespace MesonThreeByFourCharacterization

open QOU.QInteger (qIntBal qIntBal_def)
open QOU.Eightfold.HyperbolicMesonClaspAndDiquarkSplit
  (claspHecke21 rho21_sigma0_pow3 rho21_sigma1_inv_pow3 rho21_sigma1_inv_pow5)
open QOU.QBeta.BorromeanFlavourPivotalUnification (rho21_sigma0_eq rho21_sigma1_inv_eq)

/-! ## Section 1: Split-Bundle `F = V₂ ⊕ W₃*` Quantum Dimensions & `12 = a · b` Curvature Gaps -/

section QuantumDimensionCharacterization

variable {K : Type*} [CommRing K]

local notation "ri" => Ring.inverse

private theorem qIntBal_unfold (q : K) (n : ℕ) :
    qIntBal q n = (q ^ n - ri q ^ n) * ri (q - ri q) := rfl

/-- `q − q⁻¹` a unit forces `q` a unit: otherwise `q⁻¹ = 0` and `q − q⁻¹ = q`. -/
private theorem isUnit_of_isUnit_sub_inv {q : K} (h : IsUnit (q - ri q)) : IsUnit q := by
  by_contra hq
  rw [Ring.inverse_non_unit q hq, sub_zero] at h
  exact hq h

/-- Quantum `U_q(sl₃)` symmetric diquark `Sym²_q(W₃*)` (`6̄`) Weyl quantum dimension
`[3]_q [4]_q / [2]_q`, with the division read as `Ring.inverse`. -/
noncomputable def qDimSym2W3 (q : K) : K :=
  qIntBal q 3 * qIntBal q 4 * ri (qIntBal q 2)

/-- Quantum `U_q(sl₃)` antisymmetric diquark `Λ²_q(W₃*)` (`3`) Weyl quantum dimension `[3]_q`. -/
noncomputable def qDimAlt2W3 (q : K) : K :=
  qIntBal q 3

/-- Explicit Laurent expansions of `qIntBal q n` for `n = 1, 2, 3, 4, 6` over any commutative
ring, when `q − q⁻¹` is a unit (`⁻¹` read as `Ring.inverse`). -/
theorem qIntBal_small_laurentR (q : K) (hqdiff : IsUnit (q - ri q)) :
    qIntBal q 1 = 1 ∧
    qIntBal q 2 = q + ri q ∧
    qIntBal q 3 = q ^ 2 + 1 + ri q ^ 2 ∧
    qIntBal q 4 = q ^ 3 + q + ri q + ri q ^ 3 ∧
    qIntBal q 6 = q ^ 5 + q ^ 3 + q + ri q + ri q ^ 3 + ri q ^ 5 := by
  have e := Ring.mul_inverse_cancel q (isUnit_of_isUnit_sub_inv hqdiff)
  have eD := Ring.mul_inverse_cancel _ hqdiff
  simp only [qIntBal_unfold]
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · linear_combination eD
  · linear_combination (q + ri q) * eD
  · linear_combination (q ^ 2 + q * ri q + ri q ^ 2) * eD + e
  · linear_combination (q + ri q) * (q ^ 2 + ri q ^ 2) * eD + (q + ri q) * e
  · linear_combination (q + ri q) * (q ^ 2 - q * ri q + ri q ^ 2) * (q ^ 2 + q * ri q + ri q ^ 2) * eD
      + (q + ri q) * (q ^ 2 + ri q ^ 2 + 1) * e

/-- **Split-Bundle `F = V₂ ⊕ W₃*` Diquark/Meson Decompositions and `V₂ ⊗ Sym²_q(W₃*)` Product**
over any commutative ring, when `q − q⁻¹` and `q + q⁻¹` are units. -/
theorem splitBundle_sym2_w3_tensor_v2_eq_3x4R (q : K)
    (hqdiff : IsUnit (q - ri q)) (hqsum : IsUnit (q + ri q)) :
    qDimAlt2W3 q + qDimSym2W3 q = (qIntBal q 3) ^ 2 ∧
    qIntBal q 2 * qIntBal q 4 + 1 = (qIntBal q 3) ^ 2 ∧
    qIntBal q 2 * qDimSym2W3 q = qIntBal q 3 * qIntBal q 4 ∧
    qIntBal q 3 * qIntBal q 4 = qIntBal q 2 + qIntBal q 4 + qIntBal q 6 := by
  obtain ⟨_, hb2, hb3, hb4, hb6⟩ := qIntBal_small_laurentR q hqdiff
  have e := Ring.mul_inverse_cancel q (isUnit_of_isUnit_sub_inv hqdiff)
  have eS := Ring.mul_inverse_cancel _ hqsum
  have hb2u : IsUnit (qIntBal q 2) := hb2 ▸ hqsum
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold qDimAlt2W3 qDimSym2W3
    rw [hb2, hb3, hb4]
    linear_combination (q ^ 2 + 1 + ri q ^ 2) * (q ^ 2 + ri q ^ 2) * eS
      - (q ^ 2 + 1 + ri q ^ 2) * (q + ri q) * ri (q + ri q) * e
  · rw [hb2, hb3, hb4]
    linear_combination ((q - ri q) ^ 2) * e
  · unfold qDimSym2W3
    linear_combination (qIntBal q 3 * qIntBal q 4) * Ring.mul_inverse_cancel _ hb2u
  · rw [hb2, hb3, hb4, hb6]
    linear_combination ((q + ri q) * (q * ri q + 2)) * e

/-- **Exact Cyclotomic Curvature-Gap Identities Across All `a · b = 12` Factorizations**
over any commutative ring, when `q − q⁻¹` is a unit. -/
theorem twelve_factorizations_cyclotomic_gapsR (q : K) (hqdiff : IsUnit (q - ri q)) :
    qIntBal q 2 * qIntBal q 6 - qIntBal q 3 * qIntBal q 4 =
      (q + ri q - 2) * qIntBal q 2 * qIntBal q 3 * (qIntBal q 2 + qIntBal q 3) ∧
    qIntBal q 1 * qIntBal q 12 - qIntBal q 2 * qIntBal q 6 =
      (q + ri q - 2) * qIntBal q 6 * (qIntBal q 2 + qIntBal q 3) *
        (qIntBal q 3 + qIntBal q 4) := by
  obtain ⟨hb1, hb2, hb3, hb4, hb6⟩ := qIntBal_small_laurentR q hqdiff
  have e := Ring.mul_inverse_cancel q (isUnit_of_isUnit_sub_inv hqdiff)
  refine ⟨?_, ?_⟩
  · rw [hb2, hb3, hb4, hb6]
    linear_combination (-(q + ri q)*(q^3 + 2*q^2*ri q + q^2 + 2*q*ri q^2 + 2*q + ri q^3 + ri q^2
        + 2*ri q + 1)) * e
  · apply hqdiff.mul_left_cancel
    have hb12 : (q - ri q) * qIntBal q 12 = q ^ 12 - ri q ^ 12 := by
      rw [qIntBal_unfold]
      linear_combination (q ^ 12 - ri q ^ 12) * Ring.mul_inverse_cancel _ hqdiff
    rw [hb1, one_mul, mul_sub, hb12, hb2, hb3, hb4, hb6]
    linear_combination (-(q - ri q)*(q + ri q)*(3*q^7 + q^6*ri q^2 - 2*q^6*ri q + 4*q^6 - q^5*ri q^3
        + 3*q^5*ri q^2 - 2*q^5*ri q + 5*q^5 + 2*q^4*ri q^4 + 8*q^4*ri q^2 - 2*q^4*ri q
        + 7*q^4 - q^3*ri q^5 - 6*q^3*ri q^3 + 3*q^3*ri q^2 - 3*q^3*ri q + 5*q^3 + q^2*ri q^6
        + 3*q^2*ri q^5 + 8*q^2*ri q^4 + 3*q^2*ri q^3 + 10*q^2*ri q^2 + q^2*ri q
        + 6*q^2 - 2*q*ri q^6 - 2*q*ri q^5 - 2*q*ri q^4 - 3*q*ri q^3 + q*ri q^2 + 2*q + 3*ri q^7
        + 4*ri q^6 + 5*ri q^5 + 7*ri q^4 + 5*ri q^3 + 6*ri q^2 + 2*ri q + 2)) * e

end QuantumDimensionCharacterization

/-! ## Section 2: Non-Commutative Hecke `q → 1` Odd-Clasp Collapse Obstruction -/

section HeckeClassicalCollapseObstruction

/-- Over any (possibly non-commutative) monoid `A`, an involutive generator `s` (`s ^ 2 = 1`)
satisfies `s ^ (2 * k + 1) = s` for every `k : ℕ`. -/
theorem involutive_pow_odd {A : Type*} [Monoid A] (s : A) (hs : s ^ 2 = 1) (k : ℕ) :
    s ^ (2 * k + 1) = s := by
  induction k with
  | zero => simp
  | succ m ih =>
    have heq : 2 * (m + 1) + 1 = (2 * m + 1) + 2 := by ring
    rw [heq, pow_add, ih, hs, mul_one]

/-- **Universal Odd-Clasp Collapse Theorem (`[Monoid A]`)**:
In any monoid `A` where `s₁ ^ 2 = 1` and `s₂ ^ 2 = 1` (including the `q = 1` symmetric-group
specialization `H_n(1) = ℤ[S_n]`, where `s₂⁻¹ = s₂`), every odd-winding 3-strand gluon-clasp
word `s₁ ^ (2 * k₁ + 1) * s₂ ^ (2 * k₂ + 1) * s₁ * s₂` equals `(s₁ * s₂) ^ 2`, completely
independent of the generation indices `(k₁, k₂)`. -/
theorem involutive_odd_clasp_eq_sq {A : Type*} [Monoid A]
    (s₁ s₂ : A) (hs1 : s₁ ^ 2 = 1) (hs2 : s₂ ^ 2 = 1) (k₁ k₂ : ℕ) :
    s₁ ^ (2 * k₁ + 1) * s₂ ^ (2 * k₂ + 1) * s₁ * s₂ = (s₁ * s₂) ^ 2 := by
  rw [involutive_pow_odd s₁ hs1 k₁, involutive_pow_odd s₂ hs2 k₂, sq]
  simp only [mul_assoc]

/-- **Concrete `H₃(1)` `S^{(2,1)}` Clasp Collapse on Pion `(3, 3)` vs Kaon `(3, 5)`**:
Directly on the imported `2 × 2` representation `claspHecke21`, setting `q = 1` collapses
the pion clasp `(3, 3)` and kaon clasp `(3, 5)` to the **identical** matrix `!![0, 1; -1, -1]`
of trace `-1`, proving their classical trace ratio is `(-1) / (-1) = 1 ≠ 12`. -/
theorem claspHecke21_pion_eq_kaon_at_one {K : Type*} [CommRing K] :
    claspHecke21 (1 : K) 3 3 = claspHecke21 (1 : K) 3 5 ∧
    (claspHecke21 (1 : K) 3 3).trace = -1 :=
  QOU.Eightfold.HyperbolicMesonClaspAndDiquarkSplit.claspHecke21_pion_eq_kaon_at_one_commRing

end HeckeClassicalCollapseObstruction

/-! ## Section 3: Gell-Mann–Oakes–Renner Isospin Equivalence & Dashen Ratio Identity -/

section ChiralAndDashenIdentities

variable {K : Type*} [CommRing K]

local notation "ri" => Ring.inverse

/-- **Isospin-Symmetric Gell-Mann–Oakes–Renner Quark-Ratio Equivalence** over any commutative
ring in which `2` is a unit: `(1 + r_sd) / 2 = R₀ ↔ r_sd = 2 * R₀ - 1`. -/
theorem gmor_isospin_quark_ratio_iffR (h2 : IsUnit (2 : K)) (r_sd R₀ : K) :
    (1 + r_sd) * ri 2 = R₀ ↔ r_sd = 2 * R₀ - 1 := by
  have e2 := Ring.mul_inverse_cancel _ h2
  constructor
  · intro h; linear_combination 2 * h - (1 + r_sd) * e2
  · intro h; linear_combination R₀ * e2 + ri 2 * h

/-- **Exact Dashen Equal-EM Ratio Shift Identity** over any commutative ring, when
`m₀_sq + dEM` is a unit. -/
theorem dashen_equal_em_shift_identityR
    (R₀ m₀_sq dEM : K) (hden : IsUnit (m₀_sq + dEM)) :
    (R₀ * m₀_sq + dEM) * ri (m₀_sq + dEM) - R₀ =
      -((R₀ - 1) * dEM) * ri (m₀_sq + dEM) := by
  linear_combination R₀ * Ring.mul_inverse_cancel _ hden

end ChiralAndDashenIdentities

/-! ## The field forms of Sections 1 and 3 -/

section FieldForms

variable {K : Type*} [Field K]

theorem qDimSym2W3_eq_div (q : K) : qDimSym2W3 q = (qIntBal q 3 * qIntBal q 4) / qIntBal q 2 := by
  rw [qDimSym2W3, Ring.inverse_eq_inv', div_eq_mul_inv]

private theorem isUnit_sub_inv {q : K} (h : q - q⁻¹ ≠ 0) : IsUnit (q - Ring.inverse q) := by
  rw [Ring.inverse_eq_inv']; exact h.isUnit

/-- Explicit Laurent expansions of `qIntBal q n` for `n = 1, 2, 3, 4, 6` when `q ≠ 0` and `q - q⁻¹ ≠ 0`. -/
theorem qIntBal_small_laurent (q : K)
    (_hq : q ≠ 0) (hqdiff : q - q⁻¹ ≠ 0) :
    qIntBal q 1 = 1 ∧
    qIntBal q 2 = q + q⁻¹ ∧
    qIntBal q 3 = q ^ 2 + 1 + q⁻¹ ^ 2 ∧
    qIntBal q 4 = q ^ 3 + q + q⁻¹ + q⁻¹ ^ 3 ∧
    qIntBal q 6 = q ^ 5 + q ^ 3 + q + q⁻¹ + q⁻¹ ^ 3 + q⁻¹ ^ 5 := by
  simpa only [Ring.inverse_eq_inv'] using qIntBal_small_laurentR q (isUnit_sub_inv hqdiff)

/-- **Split-Bundle `F = V₂ ⊕ W₃*` Diquark/Meson Decompositions and `V₂ ⊗ Sym²_q(W₃*)` Product**:
For any field `K` and `q : K` with `q ≠ 0`, `q - q⁻¹ ≠ 0`, and `q + q⁻¹ ≠ 0`:
1. `dim_q(Λ²_q W₃*) + dim_q(Sym²_q W₃*) = [3]_q²`,
2. `[2]_q [4]_q + 1 = [3]_q²` (`W₃ ⊗ W₃* = 8 ⊕ 1`),
3. `[2]_q * dim_q(Sym²_q W₃*) = [3]_q [4]_q` and `[3]_q [4]_q = [2]_q + [4]_q + [6]_q`. -/
theorem splitBundle_sym2_w3_tensor_v2_eq_3x4 (q : K)
    (_hq : q ≠ 0) (hqdiff : q - q⁻¹ ≠ 0) (hqsum : q + q⁻¹ ≠ 0) :
    qDimAlt2W3 q + qDimSym2W3 q = (qIntBal q 3) ^ 2 ∧
    qIntBal q 2 * qIntBal q 4 + 1 = (qIntBal q 3) ^ 2 ∧
    qIntBal q 2 * qDimSym2W3 q = qIntBal q 3 * qIntBal q 4 ∧
    qIntBal q 3 * qIntBal q 4 = qIntBal q 2 + qIntBal q 4 + qIntBal q 6 :=
  splitBundle_sym2_w3_tensor_v2_eq_3x4R q (isUnit_sub_inv hqdiff)
    (by rw [Ring.inverse_eq_inv']; exact hqsum.isUnit)

/-- **Exact Cyclotomic Curvature-Gap Identities Across All `a · b = 12` Factorizations**:
Over any field `K` with `q ≠ 0` and `q - q⁻¹ ≠ 0`, the gaps among `[3]_q [4]_q`, `[2]_q [6]_q`,
and `[1]_q [12]_q` factor explicitly into products of `(q + q⁻¹ - 2)` and lower quantum integers:
1. `[2]_q [6]_q - [3]_q [4]_q = (q + q⁻¹ - 2) * [2]_q * [3]_q * ([2]_q + [3]_q)`,
2. `[1]_q [12]_q - [2]_q [6]_q = (q + q⁻¹ - 2) * [6]_q * ([2]_q + [3]_q) * ([3]_q + [4]_q)`. -/
theorem twelve_factorizations_cyclotomic_gaps (q : K)
    (_hq : q ≠ 0) (hqdiff : q - q⁻¹ ≠ 0) :
    qIntBal q 2 * qIntBal q 6 - qIntBal q 3 * qIntBal q 4 =
      (q + q⁻¹ - 2) * qIntBal q 2 * qIntBal q 3 * (qIntBal q 2 + qIntBal q 3) ∧
    qIntBal q 1 * qIntBal q 12 - qIntBal q 2 * qIntBal q 6 =
      (q + q⁻¹ - 2) * qIntBal q 6 * (qIntBal q 2 + qIntBal q 3) * (qIntBal q 3 + qIntBal q 4) := by
  simpa only [Ring.inverse_eq_inv'] using twelve_factorizations_cyclotomic_gapsR q (isUnit_sub_inv hqdiff)

/-- **Isospin-Symmetric Gell-Mann–Oakes–Renner Quark-Ratio Equivalence**:
Over any field `K` with `2 ≠ 0`, `(1 + r_sd) / 2 = R₀ ↔ r_sd = 2 * R₀ - 1`. Specializing
`R₀ = qIntBal q 3 * qIntBal q 4` gives `m_s / m_d = 2 * [3]_q * [4]_q - 1`. -/
theorem gmor_isospin_quark_ratio_iff
    (h2 : (2 : K) ≠ 0) (r_sd R₀ : K) :
    (1 + r_sd) / 2 = R₀ ↔ r_sd = 2 * R₀ - 1 := by
  simpa only [Ring.inverse_eq_inv', ← div_eq_mul_inv] using
    gmor_isospin_quark_ratio_iffR h2.isUnit r_sd R₀

/-- **Exact Dashen Equal-EM Ratio Shift Identity (`[Field K]`)**:
Adding an equal electromagnetic mass-squared shift `dEM` to both numerator `R₀ * m₀_sq` and
denominator `m₀_sq` (`m₀_sq + dEM ≠ 0`) shifts the ratio by `-(R₀ - 1) * dEM / (m₀_sq + dEM)`. -/
theorem dashen_equal_em_shift_identity
    (R₀ m₀_sq dEM : K) (hden : m₀_sq + dEM ≠ 0) :
    (R₀ * m₀_sq + dEM) / (m₀_sq + dEM) - R₀ =
      -((R₀ - 1) * dEM) / (m₀_sq + dEM) := by
  simpa only [Ring.inverse_eq_inv', ← div_eq_mul_inv] using
    dashen_equal_em_shift_identityR R₀ m₀_sq dEM hden.isUnit

end FieldForms

end MesonThreeByFourCharacterization
end QOU.EightfoldWay
