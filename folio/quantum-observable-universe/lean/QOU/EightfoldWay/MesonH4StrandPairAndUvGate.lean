/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import QOU.StandardModel.ElectroweakConditionalDischarge
import QOU.EightfoldWay.MesonTwelveDimChannels

/-!
# `H_3(q) ⊂ H_4(q)` Strand-Pair Selection & Obstruction Theorems for `m_K / m_π` (`qou-mkdv`)

Purely algebraic (`[CommRing R]` / `ℕ` / `ℚ`, zero `[Field]`, zero `field_simp`, zero `Real.*`
tokens) formalization testing whether the strange-flavoured 4-strand embedding `H_3(q) ↪ H_4(q)`
(Annex A `#10019`) or Eightfold-Way `FlavouredQuantumObservableUniverse` (`F = V₂ ⊕ W₃*`)
uniquely forces `[3]_q [4]_q` and the `1 + ℏ_q` UV endpoint without target-peeking:

1. **`qFactU_four_eq_two_mul_3x4` & `stiefel_h4_vs_h3_ne_3x4_at_two` (`[CommRing R]` / `ℚ`):**
   In `H_4(q)`, the quantum Stiefel 2-frame index `[4]_q! / [2]_q!` equals `[3]_q [4]_q`
   (`qFactU q 4 = qFactU q 2 * (qBalU q 3 * qBalU q 4)`). However, the corresponding 3-strand
   index `[3]_q! / [1]_q!` is `[2]_q [3]_q`, so the symmetric `n = 4` vs `n = 3` frame ratio is
   `[4]_q / [2]_q` (`→ 2 ≠ 12`), unequal to `[3]_q [4]_q` (`17/5 ≠ 1785/32` at `q = 2`).
2. **`schur3_v4_over_v3_classical_twelve_iff` & `no_schur3_v4_over_v3_eq_3x4` (Scope-(b) No-Go):**
   For **every** 3-row partition `λ = (l₁ ≥ l₂ ≥ l₃ ≥ 0)` (`ℕ³`, infinite domain), the quantum
   Weyl hook-content ratio `dim_q S^λ(V₄) / dim_q S^λ(V₃)` telescopes to
   `[l₁ + 3]_q [l₂ + 2]_q [l₃ + 1]_q / ([3]_q [2]_q)`. Exactly 8 partitions give classical ratio
   `12` at `q = 1`, and **all 8 fail at `q = 2`**, proving that **no** 3-row Schur functor has
   `dim_q S^λ(V₄) / dim_q S^λ(V₃) = [3]_q [4]_q` as a universal `q`-identity.
3. **`unique_min_degree_twelve_channel` (Positive Channel Uniqueness in `T^•(V₂ ⊕ W₃*)`):**
   Among all `U_q(sl₂) × U_q(sl₃)` isotypes `V_n ⊗ W_(a,b)` of classical dimension `12`,
   `V₂ ⊗ Sym²_q W₃*` (`(n, a, b) = (2, 0, 2)`) is the **unique** channel occurring at minimal
   tensor degree `k = 3` in `(V₂ ⊕ W₃*)^{⊗ k}` (`minTensorDegV2W3Star n a b ≥ 3`, with equality
   iff `(n, a, b) = (2, 0, 2)`).
4. **`reeb_sub_planck_uv_eq_habiro_norm` (`[CommRing R]`):**
   Over any `[CommRing R]` with unit `q : Rˣ` and asymmetric Iwahori–Hecke trace `ℏ_q = 1 - q⁻¹`,
   the gap between the multiplicative Reeb UV endpoint `q` and the additive Planck UV endpoint
   `1 + ℏ_q = 2 - q⁻¹` is identically `q - (1 + ℏ_q) = q · ℏ_q² = q + q⁻¹ - 2 = [2]_q - 2`.
-/

set_option autoImplicit false

namespace QOU.EightfoldWay
namespace MesonH4StrandPairAndUvGate

open QOU.StandardModel.ElectroweakConditionalDischarge
  (chebB qBalU qBalU_one qBalU_telescoping)
open QOU.EightfoldWay.MesonTwelveDimChannels (sl3DimTwice classical_dim_twelve_channels)

/-! ## §1. `H_4(q) / H_2(q)` Quantum Stiefel Index vs Symmetric `H_4 / H_3` Ratio -/

section StiefelFrameIdentity

/-- Division-free quantum factorial `[n]_q! = ∏_{k=1}^n [k]_q` over any `[CommRing R]`. -/
def qFactU {R : Type*} [CommRing R] (q : Rˣ) : ℕ → R
  | 0 => 1
  | n + 1 => qFactU q n * qBalU q (n + 1)

/-- **`H_4 / H_2` Stiefel 2-Frame Identity (`[4]_q! = [2]_q! · [3]_q [4]_q`):**
Ordered pairs of distinct strands in the 4-strand flavoured algebra `H_4(q)` carry quantum coset
index `[3]_q [4]_q`, whereas 3-strand `H_3(q)` carries `[3]_q! = [1]_q! · [2]_q [3]_q`, so the
symmetric `H_4`-to-`H_3` 2-frame ratio clears to `[4]_q / [2]_q` (`≠ [3]_q [4]_q`). -/
theorem qFactU_four_eq_two_mul_3x4 {R : Type*} [CommRing R] (q : Rˣ) :
    qFactU q 4 = qFactU q 2 * (qBalU q 3 * qBalU q 4) ∧
    qFactU q 3 = qFactU q 1 * (qBalU q 2 * qBalU q 3) ∧
    (qBalU q 3 * qBalU q 4) * qBalU q 2 = (qBalU q 2 * qBalU q 3) * qBalU q 4 := by
  refine ⟨?_, ?_, by ring⟩
  · simp only [qFactU]; ring
  · simp only [qFactU]; ring

/-- Closed evaluation of `qBalU` at `q = 2` in `ℚ` via `qBalU_telescoping` (avoids exponential
`chebB` unfolding at high indices such as `n = 36`). -/
theorem qBalU_two_rat (n : ℕ) :
    qBalU (Units.mk0 (2 : ℚ) (by norm_num)) n =
      (2 / 3 : ℚ) * ((2 : ℚ) ^ n - ((2 : ℚ)⁻¹) ^ n) := by
  let q2 : ℚˣ := Units.mk0 (2 : ℚ) (by norm_num)
  have htel := qBalU_telescoping q2 n
  have hval : ((q2 : ℚ) - (↑q2⁻¹ : ℚ)) = (3 / 2 : ℚ) := by
    change (2 : ℚ) - (2 : ℚ)⁻¹ = 3 / 2
    norm_num
  have hpow : (q2 : ℚ) ^ n - (↑q2⁻¹ : ℚ) ^ n = (2 : ℚ) ^ n - ((2 : ℚ)⁻¹) ^ n := rfl
  rw [hval, hpow] at htel
  linear_combination (2 / 3 : ℚ) * htel

/-- At `q = 2` over `ℚ`, the symmetric `H_4 / H_3` 2-frame ratio `[4]_2 / [2]_2 = 17 / 5` is not
equal to `[3]_2 [4]_2 = 1785 / 32`: obtaining `[3]_q [4]_q` requires normalizing against `1` rather
than the 3-strand frame count `[2]_q [3]_q`. -/
theorem stiefel_h4_vs_h3_ne_3x4_at_two :
    let q2 : ℚˣ := Units.mk0 (2 : ℚ) (by norm_num)
    qBalU q2 4 ≠ (qBalU q2 3 * qBalU q2 4) * qBalU q2 2 := by
  intro q2 h
  rw [qBalU_two_rat 4, qBalU_two_rat 3, qBalU_two_rat 2] at h
  norm_num at h

end StiefelFrameIdentity

/-! ## §2. Infinite-Family Scope-(b) No-Go: No 3-Row Schur Functor Gives `dim_q S^λ(V₄) / dim_q S^λ(V₃) = [3]_q [4]_q` -/

section SchurRatioExclusion

/-- **Complete Classification of 3-Row Partitions Giving Classical `V₄ / V₃` Schur Ratio `12`:**
For any `l₃ ≤ l₂ ≤ l₁` in `ℕ`, `(l₁ + 3)(l₂ + 2)(l₃ + 1) = 72` (`= 2 · 3 · 12`) holds iff `(l₁, l₂, l₃)`
is one of `(33,0,0), (21,1,0), (15,2,0), (9,4,0), (6,6,0), (9,1,1), (6,2,1), (3,2,2)`. -/
theorem schur3_v4_over_v3_classical_twelve_iff (l1 l2 l3 : ℕ)
    (hl32 : l3 ≤ l2) (hl21 : l2 ≤ l1) :
    (l1 + 3) * (l2 + 2) * (l3 + 1) = 72 ↔
      (l1 = 33 ∧ l2 = 0 ∧ l3 = 0) ∨
      (l1 = 21 ∧ l2 = 1 ∧ l3 = 0) ∨
      (l1 = 15 ∧ l2 = 2 ∧ l3 = 0) ∨
      (l1 = 9 ∧ l2 = 4 ∧ l3 = 0) ∨
      (l1 = 6 ∧ l2 = 6 ∧ l3 = 0) ∨
      (l1 = 9 ∧ l2 = 1 ∧ l3 = 1) ∨
      (l1 = 6 ∧ l2 = 2 ∧ l3 = 1) ∨
      (l1 = 3 ∧ l2 = 2 ∧ l3 = 2) := by
  constructor
  · intro h72
    have hl3_le : l3 ≤ 2 := by
      by_contra hgt
      push_neg at hgt
      have h1 : 4 ≤ l3 + 1 := by omega
      have h2 : 5 ≤ l2 + 2 := by omega
      have h3 : 6 ≤ l1 + 3 := by omega
      have h12 : 30 ≤ (l1 + 3) * (l2 + 2) := by nlinarith
      nlinarith
    interval_cases l3
    · have hp : (l1 + 3) * (l2 + 2) = 72 := by omega
      have hl2_le : l2 ≤ 6 := by
        by_contra hgt; push_neg at hgt
        have : 9 ≤ l2 + 2 := by omega
        have : 10 ≤ l1 + 3 := by omega
        nlinarith
      interval_cases l2 <;> omega
    · have hp : (l1 + 3) * (l2 + 2) = 36 := by omega
      have hl2_le : l2 ≤ 4 := by
        by_contra hgt; push_neg at hgt
        have : 7 ≤ l2 + 2 := by omega
        have : 8 ≤ l1 + 3 := by omega
        nlinarith
      interval_cases l2 <;> omega
    · have hp : (l1 + 3) * (l2 + 2) = 24 := by omega
      have hl2_le : l2 ≤ 3 := by
        by_contra hgt; push_neg at hgt
        have : 6 ≤ l2 + 2 := by omega
        have : 7 ≤ l1 + 3 := by omega
        nlinarith
      interval_cases l2 <;> omega
  · rintro (⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ |
      ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩) <;> norm_num

/-- **Scope-(b) No-Go Theorem (`no_schur3_v4_over_v3_eq_3x4`):**
For **every** 3-row partition `(l₁, l₂, l₃)` (`l₃ ≤ l₂ ≤ l₁`), the cleared quantum Weyl dimension
ratio `[l₁ + 3]_q [l₂ + 2]_q [l₃ + 1]_q = [2]_q [3]_q² [4]_q` (`dim_q S^λ(V₄) / dim_q S^λ(V₃) = [3]_q [4]_q`)
fails to hold universally over commutative rings `R` and units `q : Rˣ`. -/
theorem no_schur3_v4_over_v3_eq_3x4 (l1 l2 l3 : ℕ)
    (hl32 : l3 ≤ l2) (hl21 : l2 ≤ l1) :
    ¬ (∀ (R : Type) [CommRing R] (q : Rˣ),
        qBalU q (l1 + 3) * qBalU q (l2 + 2) * qBalU q (l3 + 1) =
          qBalU q 2 * (qBalU q 3) ^ 2 * qBalU q 4) := by
  intro huniv
  have h1_int := huniv ℤ (1 : ℤˣ)
  rw [qBalU_one, qBalU_one, qBalU_one, qBalU_one, qBalU_one, qBalU_one] at h1_int
  have h1_nat : (l1 + 3) * (l2 + 2) * (l3 + 1) = 72 := by
    have hrhs : (2 : ℤ) * (3 : ℤ) ^ 2 * 4 = 72 := by norm_num
    rw [hrhs] at h1_int
    exact_mod_cast h1_int
  let q2 : ℚˣ := Units.mk0 (2 : ℚ) (by norm_num)
  have h2_rat := huniv ℚ q2
  rcases (schur3_v4_over_v3_classical_twelve_iff l1 l2 l3 hl32 hl21).mp h1_nat with
    ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ |
    ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ <;>
  · dsimp only [q2] at h2_rat
    rw [qBalU_two_rat, qBalU_two_rat, qBalU_two_rat,
        qBalU_two_rat 2, qBalU_two_rat 3, qBalU_two_rat 4] at h2_rat
    norm_num at h2_rat

end SchurRatioExclusion

/-! ## §3. Unique Minimal-Degree Classical-Dimension-12 Channel in `T^•(V₂ ⊕ W₃*)` -/

section MinDegreeChannelUniqueness

/-- Minimal tensor power `k` in `(V₂ ⊕ W₃*)^{⊗ k}` containing the `U_q(sl₂) × U_q(sl₃)` isotype
`V_n ⊗ W_(a,b)` (`n ≥ 1`): `V_n = Sym^{n-1} V₂` uses `n - 1` spin factors, each fundamental `a`
uses `Λ² W₃* ⊂ (W₃*)^{⊗ 2}` (`2a` factors), and each anti-fundamental `b` uses `b` factors. -/
def minTensorDegV2W3Star (n a b : ℕ) : ℕ :=
  (n - 1) + 2 * a + b

/-- **Unique Minimal-Degree `12`-Dimensional Channel (`unique_min_degree_twelve_channel`):**
Across all five `U_q(sl₂) × U_q(sl₃)` isotypes `V_n ⊗ W_(a,b)` of classical dimension `12`
(`n * sl3DimTwice a b = 24`), every isotype requires tensor degree `k ≥ 3` in `(V₂ ⊕ W₃*)^{⊗ k}`,
and equality `k = 3` holds **if and only if** `(n, a, b) = (2, 0, 2)` (`V₂ ⊗ Sym²_q W₃*`). -/
theorem unique_min_degree_twelve_channel (n a b : ℕ) (h12 : n * sl3DimTwice a b = 24) :
    3 ≤ minTensorDegV2W3Star n a b ∧
    (minTensorDegV2W3Star n a b = 3 ↔ (n = 2 ∧ a = 0 ∧ b = 2)) := by
  unfold minTensorDegV2W3Star
  rcases classical_dim_twelve_channels n a b h12 with
    ⟨rfl, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩ | ⟨rfl, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩ | ⟨rfl, rfl, rfl⟩ <;>
    omega

end MinDegreeChannelUniqueness

/-! ## §4. `[CommRing R]` Asymmetric Hecke Trace & Reeb-vs-Planck UV Endpoint Identity -/

section AsymHeckeUvEndpoint

/-- Over any `[CommRing R]` with unit `q : Rˣ` and asymmetric Iwahori–Hecke parameter
`ℏ_q = 1 - q⁻¹` (sum of eigenvalues `1` and `-q⁻¹` of `(T - 1)(T + q⁻¹) = 0`):
1. `1 + (1 + (-q⁻¹)) = 2 - q⁻¹ = 1 + ℏ_q` (additive Planck UV endpoint);
2. `(q : R) - (1 + ℏ_q) = (q : R) * ℏ_q² = qBalU q 2 - 2` (the gap between the multiplicative
   Reeb UV endpoint `q` and the additive Planck UV endpoint `1 + ℏ_q` is identically Habiro's
   cyclotomic norm `[2]_q - 2 = q · ℏ_q²`). -/
theorem reeb_sub_planck_uv_eq_habiro_norm {R : Type*} [CommRing R] (q : Rˣ) :
    let hbar : R := 1 - (↑q⁻¹ : R)
    (1 : R) + ((1 : R) + (-(↑q⁻¹ : R))) = 1 + hbar ∧
    (q : R) - (1 + hbar) = (q : R) * hbar ^ 2 ∧
    (q : R) - (1 + hbar) = qBalU q 2 - 2 := by
  intro hbar
  have hqi : (q : R) * (↑q⁻¹ : R) = 1 := q.val_inv
  have hb2 : qBalU q 2 = (q : R) + (↑q⁻¹ : R) :=
    QOU.StandardModel.ElectroweakConditionalDischarge.qBalU_two q
  refine ⟨by dsimp only [hbar]; ring, ?_, ?_⟩
  · dsimp only [hbar]
    linear_combination (2 - (↑q⁻¹ : R)) * hqi
  · rw [hb2]
    dsimp only [hbar]
    ring

end AsymHeckeUvEndpoint

end MesonH4StrandPairAndUvGate
end QOU.EightfoldWay
