/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import HeckeTemperleyLieb.HeckeInclusion
import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.Trace

/-!
# General-`n` Ocneanu–Turaev `U_q(𝔤𝔩_d)` Weighted Markov Trace Tower Over `[CommRing R]`

Division-free `[CommRing R]` construction of the `d`-color Jimbo `U_q(𝔤𝔩_d)` tensor-product
representation and the general-`n` Ocneanu–Turaev weighted Markov trace tower on the Iwahori–Hecke
algebras `H_{n+1}(q) = Hecke R q qi n` (`0 sorry`, `0` custom axioms, `0 [Field]`, `0 Real.*`,
`0` `QOU.*` file imports; `Refs: qou-ltwg`):

1. **§1 — General-`n` Tower Inclusion `heckeEmbed` & Jimbo `U_q(𝔤𝔩_d)` Tensor Matrix Action (`∀ d n : ℕ`):**
   - Exposes `heckeEmbed : Hecke R q qi n →ₐ[R] Hecke R q qi (n + 1)` (`T_i ↦ T_{i.castSucc}`).
   - Constructs the local 2-strand Jimbo matrix `jimboLocal2 R q qi d` on `Fin d × Fin d` and 3-strand
     pair `(jimboR12, jimboR23)` on `Fin d × Fin d × Fin d`, proving `jimboLocal2_quadratic` and
     the 3-strand Yang–Baxter equation `jimboLocal3_braid` over any `[CommRing R]` with `q * qi = 1`.
   - Constructs local-to-global `R`-algebra embeddings `liftLocal2AlgHom` and `liftLocal3AlgHom` into
     `Matrix (ColorConfig n d) (ColorConfig n d) R` (`ColorConfig n d = Fin (n + 1) → Fin d`),
     yielding the `R`-algebra representation
     `jimboHeckeHom R q qi d n hqi : Hecke R q qi n →ₐ[R] Matrix (ColorConfig n d) (ColorConfig n d) R`.

2. **§2 — Telescoping Quantum-Weight Curl & All-`n` Ocneanu Markov Trace Tower (`∀ d n : ℕ`):**
   - Assigns polynomial color weights `strandWeight q b = q ^ (2 * b.val)` (`b : Fin d`), loop
     quantum dimension polynomial `qDimPoly q d = ∑_{b < d} q^{2b}`, and diagonal configuration
     weight `configWeight q c = ∏_{m ≤ n} q^{2 c_m}`.
   - Proves the **exact telescoping curl identities** (`∀ d ≥ 1`, `∀ a : Fin d`, `q * qi = 1`):
     - `jimbo_pos_curl_sum`: `∑_{b < d} q^{2b} * jimboDiag q qi a b = q ^ (2 * d - 1)` (independent of `a`!);
     - `qDimPoly_mul_diff`: `(q - qi) * qDimPoly q d = q ^ (2 * d - 1) - qi`;
     - `jimbo_neg_curl_sum`: `∑_{b < d} q^{2b} * (jimboDiag q qi a b - (q - qi)) = qi` (independent of `a`!).
   - Defines `ocneanuRankTrace R q qi d n hqi : Hecke R q qi n →ₗ[R] R` via
     `x ↦ tr(weightDiagMatrix * jimboHeckeHom x)` and proves for **all `d, n : ℕ`**:
     - **Normalization (`ocneanuRankTrace_one`):** `τ_{d, n}(1) = (qDimPoly q d) ^ (n + 1)`;
     - **Trace Symmetry (`ocneanuRankTrace_symm`):** `τ_{d, n}(x * y) = τ_{d, n}(y * x)` for all `x, y`;
     - **Tower Stabilization (`ocneanuRankTrace_embed`):** `τ_{d, n+1}(heckeEmbed x) = qDimPoly q d * τ_{d, n}(x)`;
     - **Markov Type-II Positive Move (`ocneanuRankTrace_markov_pos`, `1 ≤ d`):**
       `τ_{d, n+1}(heckeEmbed x * T_n) = q ^ (2 * d - 1) * τ_{d, n}(x)`;
     - **Markov Type-II Negative Move (`ocneanuRankTrace_markov_neg`, `1 ≤ d`):**
       `τ_{d, n+1}(heckeEmbed x * T_n⁻¹) = qi * τ_{d, n}(x)`.
   - Supplies the loop-normalized tower `normalizedOcneanuTrace` (`qDimPoly q d * dinv = 1`),
     whose `d = 2` Markov parameter is `(q ^ 3) * (1 + q ^ 2)⁻¹ = z_D` (exact Convention D!).

-- Ref: [jones1987] V. F. R. Jones, Hecke algebra representations of braid groups and link polynomials, Ann. of Math. 126 (1987), 335–388.
-- Ref: [turaev1988] V. G. Turaev, The Yang–Baxter equation and invariants of links, Invent. Math. 92 (1988), 527–553.
-- Ref: [jimbo1986] M. Jimbo, A q-analogue of U(gl(N+1)), Hecke algebra, and the Yang–Baxter equation, Lett. Math. Phys. 11 (1986), 247–252.
-- Ref: [kassel1995] C. Kassel, Quantum Groups, Springer GTM 155 (1995), Ch. XII.
-- Ref: [mathas1999] A. Mathas, Iwahori–Hecke Algebras and Schur Algebras of the Symmetric Group, AMS (1999).
-/

set_option autoImplicit false

namespace HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower

open scoped BigOperators
open QOU.SchurWeyl

/-! ## §1. Tower Inclusion `heckeEmbed` & Jimbo `U_q(𝔤𝔩_d)` Matrix Representation (`∀ d n : ℕ`) -/

section JimboMatrixRepresentation

variable (R : Type*) [CommRing R]

/-- Canonical `R`-algebra tower inclusion `Hecke R q qi n →ₐ[R] Hecke R q qi (n + 1)`
sending `σ_i ↦ σ_{i.castSucc}` (re-exporting `HeckeInclusion.heckeIncl`). -/
noncomputable def heckeEmbed (q qi : R) (n : ℕ) :
    Hecke R q qi n →ₐ[R] Hecke R q qi (n + 1) :=
  HeckeInclusion.heckeIncl R q qi n

/-- `heckeEmbed` maps generator `σ_i` to `σ_{i.castSucc}`. -/
@[simp]
theorem heckeEmbed_σ (q qi : R) (n : ℕ) (i : Fin n) :
    heckeEmbed R q qi n (Hecke.σ R q qi n i) = Hecke.σ R q qi (n + 1) i.castSucc :=
  HeckeInclusion.heckeIncl_σ R q qi n i

/-- Space of `(n + 1)`-strand colorings `Fin (n + 1) → Fin d` for the `d`-dimensional vector module. -/
abbrev ColorConfig (n d : ℕ) : Type := Fin (n + 1) → Fin d

/-- Diagonal coefficient of Jimbo's `U_q(𝔤𝔩_d)` `R`-matrix on colors `(a, b) : Fin d × Fin d`:
`q` on `(a, a)`, `q - qi` on `a < b`, and `0` on `b < a`. -/
def jimboDiag {R : Type*} [Ring R] (q qi : R) {d : ℕ} (a b : Fin d) : R :=
  if a = b then q else if a < b then q - qi else 0

@[simp]
theorem jimboDiag_self {R : Type*} [Ring R] (q qi : R) {d : ℕ} (a : Fin d) :
    jimboDiag q qi a a = q := by
  simp [jimboDiag]

theorem jimboDiag_of_lt {R : Type*} [Ring R] (q qi : R) {d : ℕ} {a b : Fin d} (h : a < b) :
    jimboDiag q qi a b = q - qi := by
  simp [jimboDiag, h.ne, h]

theorem jimboDiag_of_gt {R : Type*} [Ring R] (q qi : R) {d : ℕ} {a b : Fin d} (h : b < a) :
    jimboDiag q qi a b = 0 := by
  simp [jimboDiag, h.ne', not_lt.mpr h.le]

/-- Local 2-strand Jimbo matrix `jimboLocal2 R q qi d` on `Fin d × Fin d`:
diagonal `jimboDiag q qi a b` on `(a, b) → (a, b)` and off-diagonal `1` on `(a, b) → (b, a)` (`a ≠ b`). -/
def jimboLocal2 (q qi : R) (d : ℕ) : Matrix (Fin d × Fin d) (Fin d × Fin d) R :=
  Matrix.of fun p p' =>
    if p' = p then jimboDiag q qi p.1 p.2
    else if p' = p.swap then 1
    else 0

/-- Closed-form row multiplication rule for `jimboLocal2 R q qi d * M` (collapsing the `d²`-sum
to at most two terms). -/
theorem jimboLocal2_mul_apply (q qi : R) (d : ℕ)
    (M : Matrix (Fin d × Fin d) (Fin d × Fin d) R) (a b : Fin d) (w : Fin d × Fin d) :
    (jimboLocal2 R q qi d * M) (a, b) w =
      jimboDiag q qi a b * M (a, b) w + (if a = b then 0 else M (b, a) w) := by
  classical
  change ∑ u : Fin d × Fin d, jimboLocal2 R q qi d (a, b) u * M u w = _
  by_cases hab : a = b
  · subst hab
    rw [Finset.sum_eq_single (a, a)]
    · simp [jimboLocal2]
    · intro u _ hu
      simp [jimboLocal2, Prod.swap, hu]
    · intro h
      exact absurd (Finset.mem_univ _) h
  · have hne : (a, b) ≠ (b, a) := fun h => hab (Prod.mk.inj h).1
    have hsub : ∀ u ∈ (Finset.univ : Finset (Fin d × Fin d)),
        u ∉ ({(a, b), (b, a)} : Finset (Fin d × Fin d)) →
        jimboLocal2 R q qi d (a, b) u * M u w = 0 := by
      intro u _ hu
      simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hu
      simp [jimboLocal2, Prod.swap, hu.1, hu.2]
    rw [← Finset.sum_subset (Finset.subset_univ _) hsub, Finset.sum_pair hne]
    simp [jimboLocal2, Prod.swap, hne.symm, hab]

/-- **Local 2-Strand Hecke Quadratic Relation (`jimboLocal2_quadratic`):**
When `q * qi = 1`, `Ř² = (q - qi) • Ř + (q * qi) • 1` in `Matrix (Fin d × Fin d) (Fin d × Fin d) R`. -/
theorem jimboLocal2_quadratic {q qi : R} (hqi : q * qi = 1) (d : ℕ) :
    jimboLocal2 R q qi d * jimboLocal2 R q qi d =
      (q - qi) • jimboLocal2 R q qi d + (q * qi) • (1 : Matrix (Fin d × Fin d) (Fin d × Fin d) R) := by
  ext ⟨a, b⟩ w
  rw [jimboLocal2_mul_apply]
  simp only [Matrix.add_apply, Matrix.smul_apply, Matrix.one_apply, smul_eq_mul, hqi, one_mul]
  rcases lt_trichotomy a b with hab | rfl | hba
  · have hne : a ≠ b := hab.ne
    have hnab : (a, b) ≠ (b, a) := fun h => hne (Prod.mk.inj h).1
    rw [jimboDiag_of_lt q qi hab, if_neg hne]
    rcases eq_or_ne w (a, b) with rfl | hw1
    · simp [jimboLocal2, Prod.swap, hnab]
    · rcases eq_or_ne w (b, a) with rfl | hw2
      · simp [jimboLocal2, Prod.swap, jimboDiag_of_gt q qi hab, hnab]
      · simp [jimboLocal2, Prod.swap, hw1, hw2, Ne.symm hw1]
  · rw [jimboDiag_self, if_pos rfl, add_zero]
    rcases eq_or_ne w (a, a) with rfl | hw
    · simp only [jimboLocal2, Matrix.of_apply, ↓reduceIte, jimboDiag_self]
      calc q * q
          = (q - qi) * q + q * qi := by ring
        _ = (q - qi) * q + 1 := by rw [hqi]
    · simp [jimboLocal2, Prod.swap, hw, Ne.symm hw]
  · have hne : a ≠ b := hba.ne'
    have hnab : (a, b) ≠ (b, a) := fun h => hne (Prod.mk.inj h).1
    rw [jimboDiag_of_gt q qi hba, zero_mul, zero_add, if_neg hne]
    rcases eq_or_ne w (a, b) with rfl | hw1
    · simp [jimboLocal2, Prod.swap, jimboDiag_of_gt q qi hba, hnab]
    · rcases eq_or_ne w (b, a) with rfl | hw2
      · simp [jimboLocal2, Prod.swap, jimboDiag_of_lt q qi hba, hnab, hnab.symm]
      · simp [jimboLocal2, Prod.swap, hw1, hw2, Ne.symm hw1]

/-- Local 3-strand Jimbo matrix `R₁₂ = Ř ⊗ I` on `Fin d × Fin d × Fin d`. -/
def jimboR12 (q qi : R) (d : ℕ) :
    Matrix (Fin d × Fin d × Fin d) (Fin d × Fin d × Fin d) R :=
  Matrix.of fun p w =>
    let (a, b, c) := p
    if w = (a, b, c) then jimboDiag q qi a b
    else if w = (b, a, c) then 1
    else 0

/-- Local 3-strand Jimbo matrix `R₂₃ = I ⊗ Ř` on `Fin d × Fin d × Fin d`. -/
def jimboR23 (q qi : R) (d : ℕ) :
    Matrix (Fin d × Fin d × Fin d) (Fin d × Fin d × Fin d) R :=
  Matrix.of fun p w =>
    let (a, b, c) := p
    if w = (a, b, c) then jimboDiag q qi b c
    else if w = (a, c, b) then 1
    else 0

/-- Closed-form row multiplication rule for `jimboR12 R q qi d * M`. -/
theorem jimboR12_mul_apply (q qi : R) (d : ℕ)
    (M : Matrix (Fin d × Fin d × Fin d) (Fin d × Fin d × Fin d) R)
    (a b c : Fin d) (w : Fin d × Fin d × Fin d) :
    (jimboR12 R q qi d * M) (a, b, c) w =
      jimboDiag q qi a b * M (a, b, c) w + (if a = b then 0 else M (b, a, c) w) := by
  classical
  change ∑ u : Fin d × Fin d × Fin d, jimboR12 R q qi d (a, b, c) u * M u w = _
  by_cases hab : a = b
  · subst hab
    rw [Finset.sum_eq_single (a, a, c)]
    · simp [jimboR12]
    · intro u _ hu; simp [jimboR12, hu]
    · intro h; exact absurd (Finset.mem_univ _) h
  · have hne : (a, b, c) ≠ (b, a, c) := fun h => hab (Prod.mk.inj h).1
    have hsub : ∀ u ∈ (Finset.univ : Finset (Fin d × Fin d × Fin d)),
        u ∉ ({(a, b, c), (b, a, c)} : Finset _) →
        jimboR12 R q qi d (a, b, c) u * M u w = 0 := by
      intro u _ hu
      simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hu
      simp [jimboR12, hu.1, hu.2]
    rw [← Finset.sum_subset (Finset.subset_univ _) hsub, Finset.sum_pair hne]
    simp [jimboR12, hne.symm, hab]

/-- Closed-form row multiplication rule for `jimboR23 R q qi d * M`. -/
theorem jimboR23_mul_apply (q qi : R) (d : ℕ)
    (M : Matrix (Fin d × Fin d × Fin d) (Fin d × Fin d × Fin d) R)
    (a b c : Fin d) (w : Fin d × Fin d × Fin d) :
    (jimboR23 R q qi d * M) (a, b, c) w =
      jimboDiag q qi b c * M (a, b, c) w + (if b = c then 0 else M (a, c, b) w) := by
  classical
  change ∑ u : Fin d × Fin d × Fin d, jimboR23 R q qi d (a, b, c) u * M u w = _
  by_cases hbc : b = c
  · subst hbc
    rw [Finset.sum_eq_single (a, b, b)]
    · simp [jimboR23]
    · intro u _ hu; simp [jimboR23, hu]
    · intro h; exact absurd (Finset.mem_univ _) h
  · have hne : (a, b, c) ≠ (a, c, b) := fun h => hbc (Prod.mk.inj (Prod.mk.inj h).2).1
    have hsub : ∀ u ∈ (Finset.univ : Finset (Fin d × Fin d × Fin d)),
        u ∉ ({(a, b, c), (a, c, b)} : Finset _) →
        jimboR23 R q qi d (a, b, c) u * M u w = 0 := by
      intro u _ hu
      simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hu
      simp [jimboR23, hu.1, hu.2]
    rw [← Finset.sum_subset (Finset.subset_univ _) hsub, Finset.sum_pair hne]
    simp [jimboR23, hne.symm, hbc]

/-- Helper closing scalar Yang–Baxter polynomial identities modulo `q * qi = 1`. -/
theorem eq_of_sub_eq_mul_hqi {q qi x y c : R} (hqi : q * qi = 1)
    (h : x - y = c * (q * qi - 1)) : x = y := by
  rw [hqi, sub_self, mul_zero] at h
  exact sub_eq_zero.mp h

set_option linter.unusedSimpArgs false in
/-- **Local 3-Strand Yang–Baxter Equation (`jimboLocal3_braid`):**
Over every `[CommRing R]` with `q * qi = 1` and for every `d : ℕ`,
`R₁₂ * R₂₃ * R₁₂ = R₂₃ * R₁₂ * R₂₃` in `Matrix (Fin d × Fin d × Fin d) (Fin d × Fin d × Fin d) R`. -/
theorem jimboLocal3_braid {q qi : R} (hqi : q * qi = 1) (d : ℕ) :
    jimboR12 R q qi d * jimboR23 R q qi d * jimboR12 R q qi d =
      jimboR23 R q qi d * jimboR12 R q qi d * jimboR23 R q qi d := by
  ext ⟨a, b, c⟩ w
  rw [Matrix.mul_assoc, Matrix.mul_assoc]
  simp only [jimboR12_mul_apply, jimboR23_mul_apply]
  by_cases hab : a = b
  · subst hab
    by_cases hac : a = c
    · subst hac
      simp only [jimboDiag_self, ↓reduceIte, add_zero]
      rcases eq_or_ne w (a, a, a) with rfl | hw
      · simp only [jimboR12, jimboR23, Matrix.of_apply, ↓reduceIte, jimboDiag_self]
      · simp only [jimboR12, jimboR23, Matrix.of_apply, hw, ↓reduceIte]; try ring
    · have hca : c ≠ a := Ne.symm hac
      rcases lt_trichotomy a c with hlt | rfl | hgt
      · simp only [jimboDiag_self, jimboDiag_of_lt q qi hlt, jimboDiag_of_gt q qi hlt,
          hac, hca, ↓reduceIte, add_zero]
        rcases eq_or_ne w (a, a, c) with rfl | hw1
        · simp only [jimboR12, jimboR23, Matrix.of_apply, Prod.mk.injEq, hac, hca,
            jimboDiag_self, jimboDiag_of_lt q qi hlt, jimboDiag_of_gt q qi hlt,
            and_self, and_true, true_and, and_false, false_and, if_true, if_false]
          exact eq_of_sub_eq_mul_hqi R hqi (c := q - qi) (by ring)
        rcases eq_or_ne w (a, c, a) with rfl | hw2
        · simp only [jimboR12, jimboR23, Matrix.of_apply, Prod.mk.injEq, hac, hca,
            jimboDiag_self, jimboDiag_of_lt q qi hlt, jimboDiag_of_gt q qi hlt,
            and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
        rcases eq_or_ne w (c, a, a) with rfl | hw3
        · simp only [jimboR12, jimboR23, Matrix.of_apply, Prod.mk.injEq, hac, hca,
            jimboDiag_self, jimboDiag_of_lt q qi hlt, jimboDiag_of_gt q qi hlt,
            and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
        · simp only [jimboR12, jimboR23, Matrix.of_apply, hw1, hw2, hw3, if_false]; try ring
      · exact absurd rfl hac
      · simp only [jimboDiag_self, jimboDiag_of_gt q qi hgt, jimboDiag_of_lt q qi hgt,
          hac, hca, ↓reduceIte, add_zero]
        rcases eq_or_ne w (a, a, c) with rfl | hw1
        · simp only [jimboR12, jimboR23, Matrix.of_apply, Prod.mk.injEq, hac, hca,
            jimboDiag_self, jimboDiag_of_gt q qi hgt, jimboDiag_of_lt q qi hgt,
            and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
        rcases eq_or_ne w (a, c, a) with rfl | hw2
        · simp only [jimboR12, jimboR23, Matrix.of_apply, Prod.mk.injEq, hac, hca,
            jimboDiag_self, jimboDiag_of_gt q qi hgt, jimboDiag_of_lt q qi hgt,
            and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
        rcases eq_or_ne w (c, a, a) with rfl | hw3
        · simp only [jimboR12, jimboR23, Matrix.of_apply, Prod.mk.injEq, hac, hca,
            jimboDiag_self, jimboDiag_of_gt q qi hgt, jimboDiag_of_lt q qi hgt,
            and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
        · simp only [jimboR12, jimboR23, Matrix.of_apply, hw1, hw2, hw3, if_false]; try ring
  · have hba : b ≠ a := Ne.symm hab
    by_cases hbc : b = c
    · subst hbc
      rcases lt_trichotomy a b with hlt | rfl | hgt
      · simp only [jimboDiag_self, jimboDiag_of_lt q qi hlt, jimboDiag_of_gt q qi hlt,
          hab, hba, ↓reduceIte, add_zero]
        rcases eq_or_ne w (a, b, b) with rfl | hw1
        · simp only [jimboR12, jimboR23, Matrix.of_apply, Prod.mk.injEq, hab, hba,
            jimboDiag_self, jimboDiag_of_lt q qi hlt, jimboDiag_of_gt q qi hlt,
            and_self, and_true, true_and, and_false, false_and, if_true, if_false]
          exact eq_of_sub_eq_mul_hqi R hqi (c := -(q - qi)) (by ring)
        rcases eq_or_ne w (b, a, b) with rfl | hw2
        · simp only [jimboR12, jimboR23, Matrix.of_apply, Prod.mk.injEq, hab, hba,
            jimboDiag_self, jimboDiag_of_lt q qi hlt, jimboDiag_of_gt q qi hlt,
            and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
        rcases eq_or_ne w (b, b, a) with rfl | hw3
        · simp only [jimboR12, jimboR23, Matrix.of_apply, Prod.mk.injEq, hab, hba,
            jimboDiag_self, jimboDiag_of_lt q qi hlt, jimboDiag_of_gt q qi hlt,
            and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
        · simp only [jimboR12, jimboR23, Matrix.of_apply, hw1, hw2, hw3, if_false]; try ring
      · exact absurd rfl hab
      · simp only [jimboDiag_self, jimboDiag_of_gt q qi hgt, jimboDiag_of_lt q qi hgt,
          hab, hba, ↓reduceIte, add_zero]
        rcases eq_or_ne w (a, b, b) with rfl | hw1
        · simp only [jimboR12, jimboR23, Matrix.of_apply, Prod.mk.injEq, hab, hba,
            jimboDiag_self, jimboDiag_of_gt q qi hgt, jimboDiag_of_lt q qi hgt,
            and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
        rcases eq_or_ne w (b, a, b) with rfl | hw2
        · simp only [jimboR12, jimboR23, Matrix.of_apply, Prod.mk.injEq, hab, hba,
            jimboDiag_self, jimboDiag_of_gt q qi hgt, jimboDiag_of_lt q qi hgt,
            and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
        rcases eq_or_ne w (b, b, a) with rfl | hw3
        · simp only [jimboR12, jimboR23, Matrix.of_apply, Prod.mk.injEq, hab, hba,
            jimboDiag_self, jimboDiag_of_gt q qi hgt, jimboDiag_of_lt q qi hgt,
            and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
        · simp only [jimboR12, jimboR23, Matrix.of_apply, hw1, hw2, hw3, if_false]; try ring
    · have hcb : c ≠ b := Ne.symm hbc
      by_cases hac : a = c
      · subst hac
        rcases lt_trichotomy a b with hlt | rfl | hgt
        · simp only [jimboDiag_self, jimboDiag_of_lt q qi hlt, jimboDiag_of_gt q qi hlt,
            hab, hba, ↓reduceIte, add_zero]
          rcases eq_or_ne w (a, b, a) with rfl | hw1
          · simp only [jimboR12, jimboR23, Matrix.of_apply, Prod.mk.injEq, hab, hba,
              jimboDiag_self, jimboDiag_of_lt q qi hlt, jimboDiag_of_gt q qi hlt,
              and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
          rcases eq_or_ne w (a, a, b) with rfl | hw2
          · simp only [jimboR12, jimboR23, Matrix.of_apply, Prod.mk.injEq, hab, hba,
              jimboDiag_self, jimboDiag_of_lt q qi hlt, jimboDiag_of_gt q qi hlt,
              and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
          rcases eq_or_ne w (b, a, a) with rfl | hw3
          · simp only [jimboR12, jimboR23, Matrix.of_apply, Prod.mk.injEq, hab, hba,
              jimboDiag_self, jimboDiag_of_lt q qi hlt, jimboDiag_of_gt q qi hlt,
              and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
          · simp only [jimboR12, jimboR23, Matrix.of_apply, hw1, hw2, hw3, if_false]; try ring
        · exact absurd rfl hab
        · simp only [jimboDiag_self, jimboDiag_of_gt q qi hgt, jimboDiag_of_lt q qi hgt,
            hab, hba, ↓reduceIte, add_zero]
          rcases eq_or_ne w (a, b, a) with rfl | hw1
          · simp only [jimboR12, jimboR23, Matrix.of_apply, Prod.mk.injEq, hab, hba,
              jimboDiag_self, jimboDiag_of_gt q qi hgt, jimboDiag_of_lt q qi hgt,
              and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
          rcases eq_or_ne w (a, a, b) with rfl | hw2
          · simp only [jimboR12, jimboR23, Matrix.of_apply, Prod.mk.injEq, hab, hba,
              jimboDiag_self, jimboDiag_of_gt q qi hgt, jimboDiag_of_lt q qi hgt,
              and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
          rcases eq_or_ne w (b, a, a) with rfl | hw3
          · simp only [jimboR12, jimboR23, Matrix.of_apply, Prod.mk.injEq, hab, hba,
              jimboDiag_self, jimboDiag_of_gt q qi hgt, jimboDiag_of_lt q qi hgt,
              and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
          · simp only [jimboR12, jimboR23, Matrix.of_apply, hw1, hw2, hw3, if_false]; try ring
      · have hca : c ≠ a := Ne.symm hac
        simp only [hab, hba, hbc, hcb, hac, hca, if_false]
        rcases lt_trichotomy a b with hab_lt | rfl | hba_lt
        · rcases lt_trichotomy b c with hbc_lt | rfl | hcb_lt
          · have hac_lt : a < c := hab_lt.trans hbc_lt
            simp only [jimboR12, jimboR23, Matrix.of_apply,
              jimboDiag_of_lt q qi hab_lt, jimboDiag_of_gt q qi hab_lt,
              jimboDiag_of_lt q qi hbc_lt, jimboDiag_of_gt q qi hbc_lt,
              jimboDiag_of_lt q qi hac_lt, jimboDiag_of_gt q qi hac_lt]
            rcases eq_or_ne w (a, b, c) with rfl | hw1
            · simp only [Prod.mk.injEq, hab, hba, hbc, hcb, hac, hca, and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
            rcases eq_or_ne w (a, c, b) with rfl | hw2
            · simp only [Prod.mk.injEq, hab, hba, hbc, hcb, hac, hca, and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
            rcases eq_or_ne w (b, a, c) with rfl | hw3
            · simp only [Prod.mk.injEq, hab, hba, hbc, hcb, hac, hca, and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
            rcases eq_or_ne w (b, c, a) with rfl | hw4
            · simp only [Prod.mk.injEq, hab, hba, hbc, hcb, hac, hca, and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
            rcases eq_or_ne w (c, a, b) with rfl | hw5
            · simp only [Prod.mk.injEq, hab, hba, hbc, hcb, hac, hca, and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
            rcases eq_or_ne w (c, b, a) with rfl | hw6
            · simp only [Prod.mk.injEq, hab, hba, hbc, hcb, hac, hca, and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
            · simp only [hw1, hw2, hw3, hw4, hw5, hw6, if_false]; try ring
          · exact absurd rfl hbc
          · rcases lt_trichotomy a c with hac_lt | rfl | hca_lt
            · simp only [jimboR12, jimboR23, Matrix.of_apply,
                jimboDiag_of_lt q qi hab_lt, jimboDiag_of_gt q qi hab_lt,
                jimboDiag_of_gt q qi hcb_lt, jimboDiag_of_lt q qi hcb_lt,
                jimboDiag_of_lt q qi hac_lt, jimboDiag_of_gt q qi hac_lt]
              rcases eq_or_ne w (a, b, c) with rfl | hw1
              · simp only [Prod.mk.injEq, hab, hba, hbc, hcb, hac, hca, and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
              rcases eq_or_ne w (a, c, b) with rfl | hw2
              · simp only [Prod.mk.injEq, hab, hba, hbc, hcb, hac, hca, and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
              rcases eq_or_ne w (b, a, c) with rfl | hw3
              · simp only [Prod.mk.injEq, hab, hba, hbc, hcb, hac, hca, and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
              rcases eq_or_ne w (b, c, a) with rfl | hw4
              · simp only [Prod.mk.injEq, hab, hba, hbc, hcb, hac, hca, and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
              rcases eq_or_ne w (c, a, b) with rfl | hw5
              · simp only [Prod.mk.injEq, hab, hba, hbc, hcb, hac, hca, and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
              rcases eq_or_ne w (c, b, a) with rfl | hw6
              · simp only [Prod.mk.injEq, hab, hba, hbc, hcb, hac, hca, and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
              · simp only [hw1, hw2, hw3, hw4, hw5, hw6, if_false]; try ring
            · exact absurd rfl hac
            · simp only [jimboR12, jimboR23, Matrix.of_apply,
                jimboDiag_of_lt q qi hab_lt, jimboDiag_of_gt q qi hab_lt,
                jimboDiag_of_gt q qi hcb_lt, jimboDiag_of_lt q qi hcb_lt,
                jimboDiag_of_gt q qi hca_lt, jimboDiag_of_lt q qi hca_lt]
              rcases eq_or_ne w (a, b, c) with rfl | hw1
              · simp only [Prod.mk.injEq, hab, hba, hbc, hcb, hac, hca, and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
              rcases eq_or_ne w (a, c, b) with rfl | hw2
              · simp only [Prod.mk.injEq, hab, hba, hbc, hcb, hac, hca, and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
              rcases eq_or_ne w (b, a, c) with rfl | hw3
              · simp only [Prod.mk.injEq, hab, hba, hbc, hcb, hac, hca, and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
              rcases eq_or_ne w (b, c, a) with rfl | hw4
              · simp only [Prod.mk.injEq, hab, hba, hbc, hcb, hac, hca, and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
              rcases eq_or_ne w (c, a, b) with rfl | hw5
              · simp only [Prod.mk.injEq, hab, hba, hbc, hcb, hac, hca, and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
              rcases eq_or_ne w (c, b, a) with rfl | hw6
              · simp only [Prod.mk.injEq, hab, hba, hbc, hcb, hac, hca, and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
              · simp only [hw1, hw2, hw3, hw4, hw5, hw6, if_false]; try ring
        · exact absurd rfl hab
        · rcases lt_trichotomy b c with hbc_lt | rfl | hcb_lt
          · rcases lt_trichotomy a c with hac_lt | rfl | hca_lt
            · simp only [jimboR12, jimboR23, Matrix.of_apply,
                jimboDiag_of_gt q qi hba_lt, jimboDiag_of_lt q qi hba_lt,
                jimboDiag_of_lt q qi hbc_lt, jimboDiag_of_gt q qi hbc_lt,
                jimboDiag_of_lt q qi hac_lt, jimboDiag_of_gt q qi hac_lt]
              rcases eq_or_ne w (a, b, c) with rfl | hw1
              · simp only [Prod.mk.injEq, hab, hba, hbc, hcb, hac, hca, and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
              rcases eq_or_ne w (a, c, b) with rfl | hw2
              · simp only [Prod.mk.injEq, hab, hba, hbc, hcb, hac, hca, and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
              rcases eq_or_ne w (b, a, c) with rfl | hw3
              · simp only [Prod.mk.injEq, hab, hba, hbc, hcb, hac, hca, and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
              rcases eq_or_ne w (b, c, a) with rfl | hw4
              · simp only [Prod.mk.injEq, hab, hba, hbc, hcb, hac, hca, and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
              rcases eq_or_ne w (c, a, b) with rfl | hw5
              · simp only [Prod.mk.injEq, hab, hba, hbc, hcb, hac, hca, and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
              rcases eq_or_ne w (c, b, a) with rfl | hw6
              · simp only [Prod.mk.injEq, hab, hba, hbc, hcb, hac, hca, and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
              · simp only [hw1, hw2, hw3, hw4, hw5, hw6, if_false]; try ring
            · exact absurd rfl hac
            · simp only [jimboR12, jimboR23, Matrix.of_apply,
                jimboDiag_of_gt q qi hba_lt, jimboDiag_of_lt q qi hba_lt,
                jimboDiag_of_lt q qi hbc_lt, jimboDiag_of_gt q qi hbc_lt,
                jimboDiag_of_gt q qi hca_lt, jimboDiag_of_lt q qi hca_lt]
              rcases eq_or_ne w (a, b, c) with rfl | hw1
              · simp only [Prod.mk.injEq, hab, hba, hbc, hcb, hac, hca, and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
              rcases eq_or_ne w (a, c, b) with rfl | hw2
              · simp only [Prod.mk.injEq, hab, hba, hbc, hcb, hac, hca, and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
              rcases eq_or_ne w (b, a, c) with rfl | hw3
              · simp only [Prod.mk.injEq, hab, hba, hbc, hcb, hac, hca, and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
              rcases eq_or_ne w (b, c, a) with rfl | hw4
              · simp only [Prod.mk.injEq, hab, hba, hbc, hcb, hac, hca, and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
              rcases eq_or_ne w (c, a, b) with rfl | hw5
              · simp only [Prod.mk.injEq, hab, hba, hbc, hcb, hac, hca, and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
              rcases eq_or_ne w (c, b, a) with rfl | hw6
              · simp only [Prod.mk.injEq, hab, hba, hbc, hcb, hac, hca, and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
              · simp only [hw1, hw2, hw3, hw4, hw5, hw6, if_false]; try ring
          · exact absurd rfl hbc
          · have hca_lt : c < a := hcb_lt.trans hba_lt
            simp only [jimboR12, jimboR23, Matrix.of_apply,
                jimboDiag_of_gt q qi hba_lt, jimboDiag_of_lt q qi hba_lt,
                jimboDiag_of_gt q qi hcb_lt, jimboDiag_of_lt q qi hcb_lt,
                jimboDiag_of_gt q qi hca_lt, jimboDiag_of_lt q qi hca_lt]
            rcases eq_or_ne w (a, b, c) with rfl | hw1
            · simp only [Prod.mk.injEq, hab, hba, hbc, hcb, hac, hca, and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
            rcases eq_or_ne w (a, c, b) with rfl | hw2
            · simp only [Prod.mk.injEq, hab, hba, hbc, hcb, hac, hca, and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
            rcases eq_or_ne w (b, a, c) with rfl | hw3
            · simp only [Prod.mk.injEq, hab, hba, hbc, hcb, hac, hca, and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
            rcases eq_or_ne w (b, c, a) with rfl | hw4
            · simp only [Prod.mk.injEq, hab, hba, hbc, hcb, hac, hca, and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
            rcases eq_or_ne w (c, a, b) with rfl | hw5
            · simp only [Prod.mk.injEq, hab, hba, hbc, hcb, hac, hca, and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
            rcases eq_or_ne w (c, b, a) with rfl | hw6
            · simp only [Prod.mk.injEq, hab, hba, hbc, hcb, hac, hca, and_self, and_true, true_and, and_false, false_and, if_true, if_false]; try ring
            · simp only [hw1, hw2, hw3, hw4, hw5, hw6, if_false]; try ring

/-! ### §1B. Local-to-Global Matrix Algebra Embeddings on `ColorConfig n d = Fin (n + 1) → Fin d` -/

/-- Updates adjacent positions `(k.castSucc, k.succ)` of `c : ColorConfig n d` to `p : Fin d × Fin d`. -/
def updatePair {n d : ℕ} (k : Fin n) (c : ColorConfig n d) (p : Fin d × Fin d) : ColorConfig n d :=
  fun m => if m = k.castSucc then p.1 else if m = k.succ then p.2 else c m

/-- Agreement predicate away from `{k.castSucc, k.succ}`. -/
def AgreeOffPair {n d : ℕ} (k : Fin n) (c c' : ColorConfig n d) : Prop :=
  ∀ m : Fin (n + 1), m ≠ k.castSucc → m ≠ k.succ → c' m = c m

/-- Reading `(k.castSucc, k.succ)` off `updatePair k c p` recovers `p`. -/
theorem updatePair_pair {n d : ℕ} (k : Fin n) (c : ColorConfig n d) (p : Fin d × Fin d) :
    (updatePair k c p k.castSucc, updatePair k c p k.succ) = p := by
  have hne : k.succ ≠ k.castSucc := (Fin.castSucc_lt_succ (i := k)).ne'
  rcases p with ⟨a, b⟩
  simp [updatePair, hne]

/-- `updatePair k c p` agrees with `c` outside `{k.castSucc, k.succ}`. -/
theorem agreeOffPair_updatePair {n d : ℕ} (k : Fin n) (c : ColorConfig n d) (p : Fin d × Fin d) :
    AgreeOffPair k c (updatePair k c p) := by
  intro m hm1 hm2
  simp [updatePair, hm1, hm2]

/-- Any `c'` agreeing with `c` outside `{k.castSucc, k.succ}` equals `updatePair k c (c'_k, c'_{k+1})`. -/
theorem eq_updatePair_of_agreeOffPair {n d : ℕ} (k : Fin n) {c c' : ColorConfig n d}
    (h : AgreeOffPair k c c') :
    updatePair k c (c' k.castSucc, c' k.succ) = c' := by
  ext m
  by_cases hm1 : m = k.castSucc
  · subst hm1; simp [updatePair]
  by_cases hm2 : m = k.succ
  · subst hm2; simp [updatePair, hm1]
  simp [updatePair, hm1, hm2, h m hm1 hm2]

/-- Local-to-global `R`-algebra homomorphism lifting any 2-strand matrix on `Fin d × Fin d` to act
on strands `(k.castSucc, k.succ)` of `ColorConfig n d` (identity on all other strands). -/
noncomputable def liftLocal2AlgHom (d n : ℕ) (k : Fin n) :
    Matrix (Fin d × Fin d) (Fin d × Fin d) R →ₐ[R]
      Matrix (ColorConfig n d) (ColorConfig n d) R where
  toFun L := Matrix.of fun c c' => by
    classical
    exact if AgreeOffPair k c c' then L (c k.castSucc, c k.succ) (c' k.castSucc, c' k.succ) else 0
  map_one' := by
    classical
    ext c c'
    simp only [Matrix.of_apply, Matrix.one_apply]
    by_cases hoff : AgreeOffPair k c c'
    · rw [if_pos hoff]
      by_cases heq : c = c'
      · subst heq; simp
      · rw [if_neg heq, if_neg]
        intro hp
        apply heq
        rw [← eq_updatePair_of_agreeOffPair k hoff, ← hp]
        exact (eq_updatePair_of_agreeOffPair k (fun _ _ _ => rfl)).symm
    · rw [if_neg hoff, if_neg]
      rintro rfl
      exact hoff (fun _ _ _ => rfl)
  map_mul' A B := by
    classical
    ext c c''
    simp only [Matrix.mul_apply, Matrix.of_apply]
    by_cases hoff : AgreeOffPair k c c''
    · rw [if_pos hoff]
      let emb : (Fin d × Fin d) ↪ ColorConfig n d :=
        ⟨updatePair k c, show Function.Injective (updatePair k c) from fun p q_pair h => by
          rw [← updatePair_pair k c p, ← updatePair_pair k c q_pair, h]⟩
      have hsub : ∀ c' ∈ (Finset.univ : Finset (ColorConfig n d)),
          c' ∉ Finset.univ.map emb →
          (if AgreeOffPair k c c' then A (c k.castSucc, c k.succ) (c' k.castSucc, c' k.succ) else 0) *
          (if AgreeOffPair k c' c'' then B (c' k.castSucc, c' k.succ) (c'' k.castSucc, c'' k.succ) else 0) = 0 := by
        intro c' _ hnotmem
        have hnot : ¬ AgreeOffPair k c c' := fun hc1 => hnotmem (Finset.mem_map.mpr
          ⟨(c' k.castSucc, c' k.succ), Finset.mem_univ _, eq_updatePair_of_agreeOffPair k hc1⟩)
        rw [if_neg hnot, zero_mul]
      rw [← Finset.sum_subset (Finset.subset_univ (Finset.univ.map emb)) hsub, Finset.sum_map]
      refine Finset.sum_congr rfl fun p _ => ?_
      have hc1 : AgreeOffPair k c (updatePair k c p) := agreeOffPair_updatePair k c p
      have hc2 : AgreeOffPair k (updatePair k c p) c'' := fun m hm1 hm2 =>
        (hoff m hm1 hm2).trans (hc1 m hm1 hm2).symm
      simp only [emb, Function.Embedding.coeFn_mk, updatePair_pair]
      rw [if_pos hc1, if_pos hc2]
    · rw [if_neg hoff]
      symm
      refine Finset.sum_eq_zero fun c' _ => ?_
      by_cases hc1 : AgreeOffPair k c c'
      · have hc2 : ¬ AgreeOffPair k c' c'' := fun h2 =>
          hoff (fun m hm1 hm2 => (h2 m hm1 hm2).trans (hc1 m hm1 hm2))
        rw [if_neg hc2, mul_zero]
      · rw [if_neg hc1, zero_mul]
  map_zero' := by ext; simp
  map_add' A B := by
    classical
    ext c c'
    simp only [Matrix.of_apply, Matrix.add_apply]
    split_ifs <;> simp
  commutes' r := by
    classical
    ext c c'
    simp only [Matrix.of_apply, Matrix.algebraMap_eq_diagonal, Matrix.diagonal_apply]
    by_cases hoff : AgreeOffPair k c c'
    · rw [if_pos hoff]
      by_cases heq : c = c'
      · subst heq; simp
      · rw [if_neg heq, if_neg]
        intro hp
        apply heq
        rw [← eq_updatePair_of_agreeOffPair k hoff, ← hp]
        exact (eq_updatePair_of_agreeOffPair k (fun _ _ _ => rfl)).symm
    · rw [if_neg hoff, if_neg]
      rintro rfl
      exact hoff (fun _ _ _ => rfl)

/-- Updates adjacent triple `(k₀, k₁, k₂) = (k, k+1, k+2)` of `c : ColorConfig n d`. -/
def updateTriple {n d : ℕ} (k : Fin n) (hk : k.val + 1 < n) (c : ColorConfig n d)
    (t : Fin d × Fin d × Fin d) : ColorConfig n d :=
  let k0 : Fin (n + 1) := ⟨k.val, by omega⟩
  let k1 : Fin (n + 1) := ⟨k.val + 1, by omega⟩
  let k2 : Fin (n + 1) := ⟨k.val + 2, by omega⟩
  fun m => if m = k0 then t.1 else if m = k1 then t.2.1 else if m = k2 then t.2.2 else c m

/-- Agreement predicate away from `{k, k + 1, k + 2}`. -/
def AgreeOffTriple {n d : ℕ} (k : Fin n) (hk : k.val + 1 < n) (c c' : ColorConfig n d) : Prop :=
  ∀ m : Fin (n + 1),
    m ≠ ⟨k.val, by omega⟩ → m ≠ ⟨k.val + 1, by omega⟩ → m ≠ ⟨k.val + 2, by omega⟩ → c' m = c m

/-- Reading `(k, k + 1, k + 2)` off `updateTriple k hk c t` recovers `t`. -/
theorem updateTriple_triple {n d : ℕ} (k : Fin n) (hk : k.val + 1 < n) (c : ColorConfig n d)
    (t : Fin d × Fin d × Fin d) :
    (updateTriple k hk c t ⟨k.val, by omega⟩,
     updateTriple k hk c t ⟨k.val + 1, by omega⟩,
     updateTriple k hk c t ⟨k.val + 2, by omega⟩) = t := by
  have h10 : (⟨k.val + 1, by omega⟩ : Fin (n + 1)) ≠ ⟨k.val, by omega⟩ :=
    Fin.ne_of_val_ne (by simp)
  have h20 : (⟨k.val + 2, by omega⟩ : Fin (n + 1)) ≠ ⟨k.val, by omega⟩ :=
    Fin.ne_of_val_ne (by simp)
  have h21 : (⟨k.val + 2, by omega⟩ : Fin (n + 1)) ≠ ⟨k.val + 1, by omega⟩ :=
    Fin.ne_of_val_ne (by simp)
  rcases t with ⟨a, b, e⟩
  simp [updateTriple, h10, h20, h21]

/-- `updateTriple k hk c t` agrees with `c` outside `{k, k + 1, k + 2}`. -/
theorem agreeOffTriple_updateTriple {n d : ℕ} (k : Fin n) (hk : k.val + 1 < n)
    (c : ColorConfig n d) (t : Fin d × Fin d × Fin d) :
    AgreeOffTriple k hk c (updateTriple k hk c t) := by
  intro m hm0 hm1 hm2
  simp [updateTriple, hm0, hm1, hm2]

/-- Any `c'` agreeing with `c` outside `{k, k + 1, k + 2}` is `updateTriple` of its local triple. -/
theorem eq_updateTriple_of_agreeOffTriple {n d : ℕ} (k : Fin n) (hk : k.val + 1 < n)
    {c c' : ColorConfig n d} (h : AgreeOffTriple k hk c c') :
    updateTriple k hk c
        (c' ⟨k.val, by omega⟩, c' ⟨k.val + 1, by omega⟩, c' ⟨k.val + 2, by omega⟩) = c' := by
  ext m
  by_cases hm0 : m = ⟨k.val, by omega⟩
  · subst hm0; simp [updateTriple]
  by_cases hm1 : m = ⟨k.val + 1, by omega⟩
  · subst hm1; simp [updateTriple, hm0]
  by_cases hm2 : m = ⟨k.val + 2, by omega⟩
  · subst hm2; simp [updateTriple, hm0, hm1]
  simp [updateTriple, hm0, hm1, hm2, h m hm0 hm1 hm2]

/-- Local-to-global `R`-algebra homomorphism lifting 3-strand matrices on `Fin d × Fin d × Fin d`
to strands `(k, k + 1, k + 2)` of `ColorConfig n d`. -/
noncomputable def liftLocal3AlgHom (d n : ℕ) (k : Fin n) (hk : k.val + 1 < n) :
    Matrix (Fin d × Fin d × Fin d) (Fin d × Fin d × Fin d) R →ₐ[R]
      Matrix (ColorConfig n d) (ColorConfig n d) R where
  toFun L := Matrix.of fun c c' => by
    classical
    exact if AgreeOffTriple k hk c c' then
      L (c ⟨k.val, by omega⟩, c ⟨k.val + 1, by omega⟩, c ⟨k.val + 2, by omega⟩)
        (c' ⟨k.val, by omega⟩, c' ⟨k.val + 1, by omega⟩, c' ⟨k.val + 2, by omega⟩)
    else 0
  map_one' := by
    classical
    ext c c'
    simp only [Matrix.of_apply, Matrix.one_apply]
    by_cases hoff : AgreeOffTriple k hk c c'
    · rw [if_pos hoff]
      by_cases heq : c = c'
      · subst heq; simp
      · rw [if_neg heq, if_neg]
        intro ht
        apply heq
        rw [← eq_updateTriple_of_agreeOffTriple k hk hoff, ← ht]
        exact (eq_updateTriple_of_agreeOffTriple k hk (fun _ _ _ _ => rfl)).symm
    · rw [if_neg hoff, if_neg]
      rintro rfl
      exact hoff (fun _ _ _ _ => rfl)
  map_mul' A B := by
    classical
    ext c c''
    simp only [Matrix.mul_apply, Matrix.of_apply]
    by_cases hoff : AgreeOffTriple k hk c c''
    · rw [if_pos hoff]
      let emb : (Fin d × Fin d × Fin d) ↪ ColorConfig n d :=
        ⟨updateTriple k hk c, show Function.Injective (updateTriple k hk c) from fun t₁ t₂ h => by
          rw [← updateTriple_triple k hk c t₁, ← updateTriple_triple k hk c t₂, h]⟩
      have hsub : ∀ c' ∈ (Finset.univ : Finset (ColorConfig n d)),
          c' ∉ Finset.univ.map emb →
          (if AgreeOffTriple k hk c c' then
            A (c ⟨k.val, by omega⟩, c ⟨k.val + 1, by omega⟩, c ⟨k.val + 2, by omega⟩)
              (c' ⟨k.val, by omega⟩, c' ⟨k.val + 1, by omega⟩, c' ⟨k.val + 2, by omega⟩) else 0) *
          (if AgreeOffTriple k hk c' c'' then
            B (c' ⟨k.val, by omega⟩, c' ⟨k.val + 1, by omega⟩, c' ⟨k.val + 2, by omega⟩)
              (c'' ⟨k.val, by omega⟩, c'' ⟨k.val + 1, by omega⟩, c'' ⟨k.val + 2, by omega⟩) else 0) = 0 := by
        intro c' _ hnotmem
        have hnot : ¬ AgreeOffTriple k hk c c' := fun hc1 => hnotmem (Finset.mem_map.mpr
          ⟨(c' ⟨k.val, by omega⟩, c' ⟨k.val + 1, by omega⟩, c' ⟨k.val + 2, by omega⟩),
            Finset.mem_univ _, eq_updateTriple_of_agreeOffTriple k hk hc1⟩)
        rw [if_neg hnot, zero_mul]
      rw [← Finset.sum_subset (Finset.subset_univ (Finset.univ.map emb)) hsub, Finset.sum_map]
      refine Finset.sum_congr rfl fun t _ => ?_
      have hc1 : AgreeOffTriple k hk c (updateTriple k hk c t) := agreeOffTriple_updateTriple k hk c t
      have hc2 : AgreeOffTriple k hk (updateTriple k hk c t) c'' := fun m hm0 hm1 hm2 =>
        (hoff m hm0 hm1 hm2).trans (hc1 m hm0 hm1 hm2).symm
      simp only [emb, Function.Embedding.coeFn_mk, updateTriple_triple]
      rw [if_pos hc1, if_pos hc2]
    · rw [if_neg hoff]
      symm
      refine Finset.sum_eq_zero fun c' _ => ?_
      by_cases hc1 : AgreeOffTriple k hk c c'
      · have hc2 : ¬ AgreeOffTriple k hk c' c'' := fun h2 =>
          hoff (fun m hm0 hm1 hm2 => (h2 m hm0 hm1 hm2).trans (hc1 m hm0 hm1 hm2))
        rw [if_neg hc2, mul_zero]
      · rw [if_neg hc1, zero_mul]
  map_zero' := by ext; simp
  map_add' A B := by
    classical
    ext c c'
    simp only [Matrix.of_apply, Matrix.add_apply]
    split_ifs <;> simp
  commutes' r := by
    classical
    ext c c'
    simp only [Matrix.of_apply, Matrix.algebraMap_eq_diagonal, Matrix.diagonal_apply]
    by_cases hoff : AgreeOffTriple k hk c c'
    · rw [if_pos hoff]
      by_cases heq : c = c'
      · subst heq; simp
      · rw [if_neg heq, if_neg]
        intro ht
        apply heq
        rw [← eq_updateTriple_of_agreeOffTriple k hk hoff, ← ht]
        exact (eq_updateTriple_of_agreeOffTriple k hk (fun _ _ _ _ => rfl)).symm
    · rw [if_neg hoff, if_neg]
      rintro rfl
      exact hoff (fun _ _ _ _ => rfl)

/-- `k`-th Jimbo generator matrix `jimboGen R q qi d n k` on `ColorConfig n d`. -/
noncomputable def jimboGen (q qi : R) (d n : ℕ) (k : Fin n) :
    Matrix (ColorConfig n d) (ColorConfig n d) R :=
  liftLocal2AlgHom R d n k (jimboLocal2 R q qi d)

/-- `liftLocal3AlgHom` sends `jimboR12` to `jimboGen k`. -/
theorem liftLocal3_jimboR12 (q qi : R) (d n : ℕ) (k : Fin n) (hk : k.val + 1 < n) :
    liftLocal3AlgHom R d n k hk (jimboR12 R q qi d) = jimboGen R q qi d n k := by
  classical
  ext c c'
  unfold jimboGen liftLocal3AlgHom liftLocal2AlgHom jimboR12 jimboLocal2
  simp only [AlgHom.coe_mk, RingHom.coe_mk, MonoidHom.coe_mk, OneHom.coe_mk, Matrix.of_apply]
  let k2 : Fin (n + 1) := ⟨k.val + 2, by omega⟩
  have hk0 : (⟨k.val, by omega⟩ : Fin (n + 1)) = k.castSucc := rfl
  have hk1 : (⟨k.val + 1, by omega⟩ : Fin (n + 1)) = k.succ := rfl
  have hk2 : (⟨k.val + 2, by omega⟩ : Fin (n + 1)) = k2 := rfl
  have hk20 : k2 ≠ k.castSucc := Fin.ne_of_val_ne (by simp [k2])
  have hk21 : k2 ≠ k.succ := Fin.ne_of_val_ne (by simp [k2])
  rw [hk0, hk1, hk2]
  by_cases hp : AgreeOffPair k c c'
  · have ht : AgreeOffTriple k hk c c' := fun m hm0 hm1 _ => hp m hm0 hm1
    have hc2 : c' k2 = c k2 := hp k2 hk20 hk21
    rw [if_pos ht, if_pos hp, hc2]
    by_cases h1 : (c' k.castSucc, c' k.succ) = (c k.castSucc, c k.succ)
    · obtain ⟨h1a, h1b⟩ := Prod.mk.inj h1
      simp [h1a, h1b]
    · have h1' : (c' k.castSucc, c' k.succ, c k2) ≠ (c k.castSucc, c k.succ, c k2) :=
        fun h => h1 (Prod.mk.injEq _ _ _ _ |>.mpr ⟨(Prod.mk.inj h).1, (Prod.mk.inj (Prod.mk.inj h).2).1⟩)
      by_cases h2 : (c' k.castSucc, c' k.succ) = (c k.succ, c k.castSucc)
      · obtain ⟨h2a, h2b⟩ := Prod.mk.inj h2
        rw [if_neg h1, if_neg h1']
        simp [h2a, h2b]
      · have h2' : (c' k.castSucc, c' k.succ, c k2) ≠ (c k.succ, c k.castSucc, c k2) :=
          fun h => h2 (Prod.mk.injEq _ _ _ _ |>.mpr ⟨(Prod.mk.inj h).1, (Prod.mk.inj (Prod.mk.inj h).2).1⟩)
        have h2sw : (c' k.castSucc, c' k.succ) ≠ (c k.castSucc, c k.succ).swap := h2
        rw [if_neg h1, if_neg h1', if_neg h2', if_neg h2sw]
  · rw [if_neg hp]
    by_cases ht : AgreeOffTriple k hk c c'
    · rw [if_pos ht]
      have hc2ne : c' k2 ≠ c k2 := by
        intro hc2
        apply hp
        intro m hm0 hm1
        by_cases hm2 : m = k2
        · subst hm2; exact hc2
        · exact ht m hm0 hm1 hm2
      have h1' : (c' k.castSucc, c' k.succ, c' k2) ≠ (c k.castSucc, c k.succ, c k2) :=
        fun h => hc2ne (Prod.mk.inj (Prod.mk.inj h).2).2
      have h2' : (c' k.castSucc, c' k.succ, c' k2) ≠ (c k.succ, c k.castSucc, c k2) :=
        fun h => hc2ne (Prod.mk.inj (Prod.mk.inj h).2).2
      rw [if_neg h1', if_neg h2']
    · rw [if_neg ht]

/-- `liftLocal3AlgHom` sends `jimboR23` to `jimboGen ⟨k.val + 1, hk⟩`. -/
theorem liftLocal3_jimboR23 (q qi : R) (d n : ℕ) (k : Fin n) (hk : k.val + 1 < n) :
    liftLocal3AlgHom R d n k hk (jimboR23 R q qi d) =
      jimboGen R q qi d n ⟨k.val + 1, hk⟩ := by
  classical
  set k' : Fin n := ⟨k.val + 1, hk⟩
  ext c c'
  unfold jimboGen liftLocal3AlgHom liftLocal2AlgHom jimboR23 jimboLocal2
  simp only [AlgHom.coe_mk, RingHom.coe_mk, MonoidHom.coe_mk, OneHom.coe_mk, Matrix.of_apply]
  let k0 : Fin (n + 1) := ⟨k.val, by omega⟩
  have hk0 : (⟨k.val, by omega⟩ : Fin (n + 1)) = k0 := rfl
  have hk1 : (⟨k.val + 1, by omega⟩ : Fin (n + 1)) = k'.castSucc := rfl
  have hk2 : (⟨k.val + 2, by omega⟩ : Fin (n + 1)) = k'.succ := rfl
  have hk01 : k0 ≠ k'.castSucc := Fin.ne_of_val_ne (by simp [k0, k'])
  have hk02 : k0 ≠ k'.succ := Fin.ne_of_val_ne (by simp [k0, k']; omega)
  rw [hk0, hk1, hk2]
  by_cases hp : AgreeOffPair k' c c'
  · have ht : AgreeOffTriple k hk c c' := fun m _ hm1 hm2 => hp m hm1 hm2
    have hc0 : c' k0 = c k0 := hp k0 hk01 hk02
    rw [if_pos ht, if_pos hp, hc0]
    by_cases h1 : (c' k'.castSucc, c' k'.succ) = (c k'.castSucc, c k'.succ)
    · obtain ⟨h1a, h1b⟩ := Prod.mk.inj h1
      simp [h1a, h1b]
    · have h1' : (c k0, c' k'.castSucc, c' k'.succ) ≠ (c k0, c k'.castSucc, c k'.succ) :=
        fun h => h1 (Prod.mk.inj h).2
      by_cases h2 : (c' k'.castSucc, c' k'.succ) = (c k'.succ, c k'.castSucc)
      · obtain ⟨h2a, h2b⟩ := Prod.mk.inj h2
        rw [if_neg h1, if_neg h1']
        simp [h2a, h2b]
      · have h2' : (c k0, c' k'.castSucc, c' k'.succ) ≠ (c k0, c k'.succ, c k'.castSucc) :=
          fun h => h2 (Prod.mk.inj h).2
        have h2sw : (c' k'.castSucc, c' k'.succ) ≠ (c k'.castSucc, c k'.succ).swap := h2
        rw [if_neg h1, if_neg h1', if_neg h2', if_neg h2sw]
  · rw [if_neg hp]
    by_cases ht : AgreeOffTriple k hk c c'
    · rw [if_pos ht]
      have hc0ne : c' k0 ≠ c k0 := by
        intro hc0
        apply hp
        intro m hm1 hm2
        by_cases hm0 : m = k0
        · subst hm0; exact hc0
        · exact ht m hm0 hm1 hm2
      have h1' : (c' k0, c' k'.castSucc, c' k'.succ) ≠ (c k0, c k'.castSucc, c k'.succ) :=
        fun h => hc0ne (Prod.mk.inj h).1
      have h2' : (c' k0, c' k'.castSucc, c' k'.succ) ≠ (c k0, c k'.succ, c k'.castSucc) :=
        fun h => hc0ne (Prod.mk.inj h).1
      rw [if_neg h1', if_neg h2']
    · rw [if_neg ht]

/-- Quadratic relation for `jimboGen` on `(n + 1)` strands (`q * qi = 1`). -/
theorem jimboGen_quadratic {q qi : R} (hqi : q * qi = 1) (d n : ℕ) (k : Fin n) :
    jimboGen R q qi d n k * jimboGen R q qi d n k =
      (q - qi) • jimboGen R q qi d n k + (q * qi) • 1 := by
  unfold jimboGen
  rw [← map_mul, jimboLocal2_quadratic R hqi d, map_add, map_smul, map_smul, map_one]

/-- Adjacent braid relation for `jimboGen` on `(n + 1)` strands (`q * qi = 1`). -/
theorem jimboGen_braid {q qi : R} (hqi : q * qi = 1) (d n : ℕ)
    (k : Fin n) (hk : k.val + 1 < n) :
    jimboGen R q qi d n k * jimboGen R q qi d n ⟨k.val + 1, hk⟩ * jimboGen R q qi d n k =
      jimboGen R q qi d n ⟨k.val + 1, hk⟩ * jimboGen R q qi d n k *
        jimboGen R q qi d n ⟨k.val + 1, hk⟩ := by
  rw [← liftLocal3_jimboR12 R q qi d n k hk, ← liftLocal3_jimboR23 R q qi d n k hk]
  simp only [← map_mul]
  rw [jimboLocal3_braid R hqi d]

/-- Far commutation of `liftLocal2AlgHom` images for disjoint strand pairs `j.val + 2 ≤ i.val`. -/
theorem liftLocal2_far_comm (d n : ℕ) (i j : Fin n) (hij : j.val + 2 ≤ i.val)
    (A B : Matrix (Fin d × Fin d) (Fin d × Fin d) R) :
    liftLocal2AlgHom R d n i A * liftLocal2AlgHom R d n j B =
      liftLocal2AlgHom R d n j B * liftLocal2AlgHom R d n i A := by
  classical
  have hji00 : j.castSucc ≠ i.castSucc := Fin.ne_of_val_ne (by simp; omega)
  have hji01 : j.castSucc ≠ i.succ := Fin.ne_of_val_ne (by simp; omega)
  have hji10 : j.succ ≠ i.castSucc := Fin.ne_of_val_ne (by simp; omega)
  have hji11 : j.succ ≠ i.succ := Fin.ne_of_val_ne (by simp; omega)
  ext c c''
  simp only [liftLocal2AlgHom, AlgHom.coe_mk, RingHom.coe_mk, MonoidHom.coe_mk, OneHom.coe_mk,
    Matrix.mul_apply, Matrix.of_apply]
  let AgreeBoth : Prop :=
    ∀ m : Fin (n + 1), m ≠ i.castSucc → m ≠ i.succ → m ≠ j.castSucc → m ≠ j.succ → c'' m = c m
  by_cases hboth : AgreeBoth
  · let midL : ColorConfig n d := updatePair i c (c'' i.castSucc, c'' i.succ)
    let midR : ColorConfig n d := updatePair j c (c'' j.castSucc, c'' j.succ)
    have hL : (∑ u : ColorConfig n d,
        (if AgreeOffPair i c u then A (c i.castSucc, c i.succ) (u i.castSucc, u i.succ) else 0) *
        (if AgreeOffPair j u c'' then B (u j.castSucc, u j.succ) (c'' j.castSucc, c'' j.succ) else 0)) =
        A (c i.castSucc, c i.succ) (c'' i.castSucc, c'' i.succ) *
          B (c j.castSucc, c j.succ) (c'' j.castSucc, c'' j.succ) := by
      rw [Finset.sum_eq_single midL]
      · have hi_off : AgreeOffPair i c midL := agreeOffPair_updatePair i c _
        have hj_off : AgreeOffPair j midL c'' := by
          intro m hm0 hm1
          by_cases hmi0 : m = i.castSucc
          · subst hmi0; simp [midL, updatePair]
          by_cases hmi1 : m = i.succ
          · subst hmi1; simp [midL, updatePair, hmi0]
          simp [midL, updatePair, hmi0, hmi1, hboth m hmi0 hmi1 hm0 hm1]
        have hmid_i := updatePair_pair i c (c'' i.castSucc, c'' i.succ)
        have hmid_j0 : midL j.castSucc = c j.castSucc := by simp [midL, updatePair, hji00, hji01]
        have hmid_j1 : midL j.succ = c j.succ := by simp [midL, updatePair, hji10, hji11]
        rw [if_pos hi_off, if_pos hj_off, hmid_i, hmid_j0, hmid_j1]
      · intro u _ hu
        by_cases h1 : AgreeOffPair i c u
        · have h2 : ¬ AgreeOffPair j u c'' := by
            intro h2
            apply hu
            funext m
            by_cases hmi0 : m = i.castSucc
            · subst hmi0
              simpa [midL, updatePair] using (h2 i.castSucc hji00.symm hji10.symm).symm
            by_cases hmi1 : m = i.succ
            · subst hmi1
              simpa [midL, updatePair, hmi0] using (h2 i.succ hji01.symm hji11.symm).symm
            simp [midL, updatePair, hmi0, hmi1, h1 m hmi0 hmi1]
          rw [if_neg h2, mul_zero]
        · rw [if_neg h1, zero_mul]
      · intro h; exact absurd (Finset.mem_univ _) h
    have hR : (∑ u : ColorConfig n d,
        (if AgreeOffPair j c u then B (c j.castSucc, c j.succ) (u j.castSucc, u j.succ) else 0) *
        (if AgreeOffPair i u c'' then A (u i.castSucc, u i.succ) (c'' i.castSucc, c'' i.succ) else 0)) =
        B (c j.castSucc, c j.succ) (c'' j.castSucc, c'' j.succ) *
          A (c i.castSucc, c i.succ) (c'' i.castSucc, c'' i.succ) := by
      rw [Finset.sum_eq_single midR]
      · have hj_off : AgreeOffPair j c midR := agreeOffPair_updatePair j c _
        have hi_off : AgreeOffPair i midR c'' := by
          intro m hm0 hm1
          by_cases hmj0 : m = j.castSucc
          · subst hmj0; simp [midR, updatePair]
          by_cases hmj1 : m = j.succ
          · subst hmj1; simp [midR, updatePair, hmj0]
          simp [midR, updatePair, hmj0, hmj1, hboth m hm0 hm1 hmj0 hmj1]
        have hmid_j := updatePair_pair j c (c'' j.castSucc, c'' j.succ)
        have hmid_i0 : midR i.castSucc = c i.castSucc := by
          simp [midR, updatePair, hji00.symm, hji10.symm]
        have hmid_i1 : midR i.succ = c i.succ := by
          simp [midR, updatePair, hji01.symm, hji11.symm]
        rw [if_pos hj_off, if_pos hi_off, hmid_j, hmid_i0, hmid_i1]
      · intro u _ hu
        by_cases h1 : AgreeOffPair j c u
        · have h2 : ¬ AgreeOffPair i u c'' := by
            intro h2
            apply hu
            funext m
            by_cases hmj0 : m = j.castSucc
            · subst hmj0
              simpa [midR, updatePair] using (h2 j.castSucc hji00 hji01).symm
            by_cases hmj1 : m = j.succ
            · subst hmj1
              simpa [midR, updatePair, hmj0] using (h2 j.succ hji10 hji11).symm
            simp [midR, updatePair, hmj0, hmj1, h1 m hmj0 hmj1]
          rw [if_neg h2, mul_zero]
        · rw [if_neg h1, zero_mul]
      · intro h; exact absurd (Finset.mem_univ _) h
    rw [hL, hR, mul_comm]
  · have hL0 : (∑ u : ColorConfig n d,
        (if AgreeOffPair i c u then A (c i.castSucc, c i.succ) (u i.castSucc, u i.succ) else 0) *
        (if AgreeOffPair j u c'' then B (u j.castSucc, u j.succ) (c'' j.castSucc, c'' j.succ) else 0)) = 0 := by
      refine Finset.sum_eq_zero fun u _ => ?_
      by_cases h1 : AgreeOffPair i c u
      · have h2 : ¬ AgreeOffPair j u c'' := fun h2 =>
          hboth (fun m hi0 hi1 hj0 hj1 => (h2 m hj0 hj1).trans (h1 m hi0 hi1))
        rw [if_neg h2, mul_zero]
      · rw [if_neg h1, zero_mul]
    have hR0 : (∑ u : ColorConfig n d,
        (if AgreeOffPair j c u then B (c j.castSucc, c j.succ) (u j.castSucc, u j.succ) else 0) *
        (if AgreeOffPair i u c'' then A (u i.castSucc, u i.succ) (c'' i.castSucc, c'' i.succ) else 0)) = 0 := by
      refine Finset.sum_eq_zero fun u _ => ?_
      by_cases h1 : AgreeOffPair j c u
      · have h2 : ¬ AgreeOffPair i u c'' := fun h2 =>
          hboth (fun m hi0 hi1 hj0 hj1 => (h2 m hi0 hi1).trans (h1 m hj0 hj1))
        rw [if_neg h2, mul_zero]
      · rw [if_neg h1, zero_mul]
    rw [hL0, hR0]

/-- **General-`n`, General-`d` Jimbo `U_q(𝔤𝔩_d)` Matrix Representation (`jimboHeckeHom`):**
For any `[CommRing R]` with `q * qi = 1` and any `d, n : ℕ`, `Hecke R q qi n` acts as an `R`-algebra
on `(R^d)^{⊗ (n + 1)}` via `Matrix (ColorConfig n d) (ColorConfig n d) R`. -/
noncomputable def jimboHeckeHom {q qi : R} (hqi : q * qi = 1) (d n : ℕ) :
    Hecke R q qi n →ₐ[R] Matrix (ColorConfig n d) (ColorConfig n d) R :=
  Hecke.lift R q qi n (jimboGen R q qi d n)
    (jimboGen_quadratic R hqi d n)
    (jimboGen_braid R hqi d n)
    (fun i j hij => liftLocal2_far_comm R d n i j hij _ _)

/-- `jimboHeckeHom` sends generator `σ_k` to `jimboGen R q qi d n k`. -/
@[simp]
theorem jimboHeckeHom_σ {q qi : R} (hqi : q * qi = 1) (d n : ℕ) (k : Fin n) :
    jimboHeckeHom R hqi d n (Hecke.σ R q qi n k) = jimboGen R q qi d n k :=
  Hecke.lift_σ R q qi n _ _ _ _ k

end JimboMatrixRepresentation

/-! ## §2. Telescoping Quantum-Weight Curl & All-`n` Ocneanu Markov Trace Tower (`∀ d n : ℕ`) -/

/-- Single-strand polynomial quantum weight `strandWeight q b = q ^ (2 * b.val)` (`b : Fin d`). -/
def strandWeight {R : Type*} [CommRing R] (q : R) {d : ℕ} (b : Fin d) : R :=
  q ^ (2 * b.val)

/-- Loop quantum dimension polynomial `qDimPoly q d = ∑_{b < d} q ^ (2 * b)` (for `d = 2`, `1 + q²`). -/
def qDimPoly {R : Type*} [CommRing R] (q : R) (d : ℕ) : R :=
  ∑ b : Fin d, strandWeight q b

/-- Multi-strand diagonal weight `configWeight q c = ∏_{m ≤ n} q ^ (2 * c_m)` on `ColorConfig n d`. -/
def configWeight {R : Type*} [CommRing R] (q : R) {n d : ℕ} (c : ColorConfig n d) : R :=
  ∏ m : Fin (n + 1), strandWeight q (c m)

/-- Diagonal weight matrix `D_{n, d} = diag(configWeight q)` on `ColorConfig n d`. -/
def weightDiagMatrix {R : Type*} [CommRing R] (q : R) (n d : ℕ) :
    Matrix (ColorConfig n d) (ColorConfig n d) R :=
  Matrix.diagonal (configWeight q (n := n) (d := d))

/-- Factorization of `configWeight` along `Fin.snoc u b`:
`configWeight q (Fin.snoc u b) = configWeight q u * strandWeight q b`. -/
theorem configWeight_snoc {R : Type*} [CommRing R] (q : R) {n d : ℕ}
    (u : ColorConfig n d) (b : Fin d) :
    configWeight q (Fin.snoc (α := fun _ => Fin d) u b) =
      configWeight q u * strandWeight q b := by
  unfold configWeight
  rw [Fin.prod_univ_castSucc]
  simp [Fin.snoc_castSucc, Fin.snoc_last]

section OcneanuMarkovTraceTower

variable (R : Type*) [CommRing R]

/-- Telescoping step `(q - qi) * q ^ (2 * (m + 1)) = q ^ (2 * m + 3) - q ^ (2 * m + 1)` when `q * qi = 1`. -/
theorem diff_mul_even_pow_succ {q qi : R} (hqi : q * qi = 1) (m : ℕ) :
    (q - qi) * q ^ (2 * (m + 1)) = q ^ (2 * m + 3) - q ^ (2 * m + 1) := by
  have h1 : q ^ (2 * (m + 1)) = q ^ (2 * m + 1) * q := by
    rw [show 2 * (m + 1) = (2 * m + 1) + 1 by omega, pow_add, pow_one]
  have h2 : q ^ (2 * m + 3) = q ^ (2 * m + 1) * (q * q) := by
    rw [show 2 * m + 3 = (2 * m + 1) + 2 by omega, pow_add, sq]
  rw [h1, h2]
  calc (q - qi) * (q ^ (2 * m + 1) * q)
      = q ^ (2 * m + 1) * (q * q) - (q * qi) * q ^ (2 * m + 1) := by ring
    _ = q ^ (2 * m + 1) * (q * q) - q ^ (2 * m + 1) := by rw [hqi, one_mul]

/-- `ℕ`-indexed positive curl telescoping identity (`a ≤ m`):
`q * q^{2a} + ∑_{a < b ≤ m} (q - qi) * q^{2b} = q^{2m + 1}`. -/
theorem nat_pos_curl_range {q qi : R} (hqi : q * qi = 1) :
    ∀ m a : ℕ, a ≤ m →
      q * q ^ (2 * a) +
          (∑ b ∈ (Finset.range (m + 1)).filter (fun b => a < b), (q - qi) * q ^ (2 * b)) =
        q ^ (2 * m + 1)
  | 0, a, ha => by
    obtain rfl : a = 0 := Nat.eq_zero_of_le_zero ha
    have hemp : (Finset.range 1).filter (fun b => 0 < b) = ∅ := by
      ext b; simp only [Finset.mem_filter, Finset.mem_range, Finset.notMem_empty, iff_false]; omega
    rw [hemp, Finset.sum_empty]
    simp
  | m + 1, a, ha => by
    rcases Nat.eq_or_lt_of_le ha with rfl | hlt
    · have hemp : (Finset.range (m + 2)).filter (fun b => m + 1 < b) = ∅ := by
        ext b
        simp only [Finset.mem_filter, Finset.mem_range, Finset.notMem_empty, iff_false]
        omega
      rw [hemp, Finset.sum_empty, add_zero, ← pow_succ']
    · have ham : a ≤ m := Nat.lt_succ_iff.mp hlt
      have hfilt :
          (Finset.range (m + 2)).filter (fun b => a < b) =
            insert (m + 1) ((Finset.range (m + 1)).filter (fun b => a < b)) := by
        ext b
        simp only [Finset.mem_filter, Finset.mem_range, Finset.mem_insert]
        omega
      have hnotmem : m + 1 ∉ (Finset.range (m + 1)).filter (fun b => a < b) := by
        simp [Finset.mem_filter]
      rw [hfilt, Finset.sum_insert hnotmem, show 2 * (m + 1) + 1 = 2 * m + 3 by omega]
      calc q * q ^ (2 * a) +
            ((q - qi) * q ^ (2 * (m + 1)) +
              ∑ x ∈ (Finset.range (m + 1)).filter (fun b => a < b), (q - qi) * q ^ (2 * x))
          = (q * q ^ (2 * a) +
              ∑ x ∈ (Finset.range (m + 1)).filter (fun b => a < b), (q - qi) * q ^ (2 * x)) +
            (q - qi) * q ^ (2 * (m + 1)) := by abel
        _ = q ^ (2 * m + 1) + (q ^ (2 * m + 3) - q ^ (2 * m + 1)) := by
            rw [nat_pos_curl_range hqi m a ham, diff_mul_even_pow_succ R hqi m]
        _ = q ^ (2 * m + 3) := by abel

/-- **Exact Telescoping Positive Curl Sum (`jimbo_pos_curl_sum`):**
For every `d ≥ 1` and **every** left color `a : Fin d`,
`∑_{b : Fin d} q^{2b} * jimboDiag q qi a b = q ^ (2 * d - 1)` when `q * qi = 1`! -/
theorem jimbo_pos_curl_sum {q qi : R} (hqi : q * qi = 1) {d : ℕ} (hd : 1 ≤ d) (a : Fin d) :
    (∑ b : Fin d, strandWeight q b * jimboDiag q qi a b) = q ^ (2 * d - 1) := by
  obtain ⟨m, rfl⟩ : ∃ m, d = m + 1 := ⟨d - 1, by omega⟩
  have hsplit : ∀ b : Fin (m + 1),
      strandWeight q b * jimboDiag q qi a b =
        (if b = a then q * q ^ (2 * a.val) else 0) +
          (if a.val < b.val then (q - qi) * q ^ (2 * b.val) else 0) := by
    intro b
    unfold strandWeight jimboDiag
    rcases lt_trichotomy a b with h | rfl | h
    · have hlt : a.val < b.val := h
      simp [h, h.ne, h.ne', hlt]
      ring
    · simp
      ring
    · have hnlt : ¬ a.val < b.val := not_lt.mpr h.le
      simp [h.ne', not_lt.mpr h.le, h.ne, hnlt]
  simp only [hsplit, Finset.sum_add_distrib, Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte]
  rw [Fin.sum_univ_eq_sum_range
    (fun b => if a.val < b then (q - qi) * q ^ (2 * b) else 0) (m + 1),
    ← Finset.sum_filter]
  have hexp : 2 * (m + 1) - 1 = 2 * m + 1 := by omega
  rw [hexp]
  exact nat_pos_curl_range R hqi m a.val (Nat.le_of_lt_succ a.isLt)

/-- **Quantum-Dimension Difference Identity (`qDimPoly_mul_diff`):**
When `q * qi = 1` and `1 ≤ d`, `(q - qi) * qDimPoly q d = q ^ (2 * d - 1) - qi`. -/
theorem qDimPoly_mul_diff {q qi : R} (hqi : q * qi = 1) {d : ℕ} (hd : 1 ≤ d) :
    (q - qi) * qDimPoly q d = q ^ (2 * d - 1) - qi := by
  obtain ⟨m, rfl⟩ : ∃ m, d = m + 1 := ⟨d - 1, by omega⟩
  clear hd
  unfold qDimPoly strandWeight
  rw [Fin.sum_univ_eq_sum_range (fun b => q ^ (2 * b)) (m + 1),
    show 2 * (m + 1) - 1 = 2 * m + 1 by omega]
  induction m with
  | zero =>
    simp
  | succ m ih =>
    rw [Finset.sum_range_succ, mul_add, ih, diff_mul_even_pow_succ R hqi m,
      show 2 * (m + 1) + 1 = 2 * m + 3 by omega]
    abel

/-- **Exact Telescoping Negative Curl Sum (`jimbo_neg_curl_sum`):**
For every `d ≥ 1` and **every** left color `a : Fin d`,
`∑_{b : Fin d} q^{2b} * (jimboDiag q qi a b - (q - qi)) = qi` when `q * qi = 1`! -/
theorem jimbo_neg_curl_sum {q qi : R} (hqi : q * qi = 1) {d : ℕ} (hd : 1 ≤ d) (a : Fin d) :
    (∑ b : Fin d, strandWeight q b * (jimboDiag q qi a b - (q - qi))) = qi := by
  have hdistrib :
      (∑ b : Fin d, strandWeight q b * (jimboDiag q qi a b - (q - qi))) =
        (∑ b : Fin d, strandWeight q b * jimboDiag q qi a b) - (q - qi) * qDimPoly q d := by
    unfold qDimPoly
    rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun b _ => ?_
    ring
  rw [hdistrib, jimbo_pos_curl_sum R hqi hd a, qDimPoly_mul_diff R hqi hd]
  abel

/-! ### §2B. Diagonal Weight Commutation, Trace Symmetry, Stabilization & Markov Moves -/

/-- Every Jimbo generator `jimboGen k` commutes with `weightDiagMatrix q n d` (color conservation). -/
theorem jimboGen_comm_weightDiag (q qi : R) (d n : ℕ) (k : Fin n) :
    weightDiagMatrix q n d * jimboGen R q qi d n k =
      jimboGen R q qi d n k * weightDiagMatrix q n d := by
  classical
  ext c c'
  unfold weightDiagMatrix
  rw [Matrix.diagonal_mul, Matrix.mul_diagonal]
  by_cases hnz : jimboGen R q qi d n k c c' = 0
  · rw [hnz, mul_zero, zero_mul]
  · unfold jimboGen liftLocal2AlgHom jimboLocal2 at hnz
    simp only [AlgHom.coe_mk, RingHom.coe_mk, MonoidHom.coe_mk, OneHom.coe_mk,
      Matrix.of_apply] at hnz
    by_cases hoff : AgreeOffPair k c c'
    · rw [if_pos hoff] at hnz
      by_cases h1 : (c' k.castSucc, c' k.succ) = (c k.castSucc, c k.succ)
      · have heq : c' = c := by
          rw [← eq_updatePair_of_agreeOffPair k hoff, h1]
          exact eq_updatePair_of_agreeOffPair k (fun _ _ _ => rfl)
        rw [heq, mul_comm]
      · rw [if_neg h1] at hnz
        by_cases h2 : (c' k.castSucc, c' k.succ) = (c k.castSucc, c k.succ).swap
        · obtain ⟨h2a, h2b⟩ := Prod.mk.inj h2
          have hperm : c' = c ∘ Equiv.swap k.castSucc k.succ := by
            funext m
            by_cases hm1 : m = k.castSucc
            · subst hm1; simpa [Equiv.swap_apply_left] using h2a
            by_cases hm2 : m = k.succ
            · subst hm2; simpa [Equiv.swap_apply_right] using h2b
            simpa [Equiv.swap_apply_of_ne_of_ne hm1 hm2] using hoff m hm1 hm2
          have hwt : configWeight q c' = configWeight q c := by
            rw [hperm]
            unfold configWeight
            exact Fintype.prod_equiv (Equiv.swap k.castSucc k.succ) _ _ (fun _ => rfl)
          rw [hwt, mul_comm]
        · rw [if_neg h2] at hnz
          exact absurd rfl hnz
    · rw [if_neg hoff] at hnz
      exact absurd rfl hnz

/-- Every Hecke algebra image `jimboHeckeHom R hqi d n x` commutes with `weightDiagMatrix q n d`. -/
theorem jimboHeckeHom_comm_weightDiag {q qi : R} (hqi : q * qi = 1) (d n : ℕ)
    (x : Hecke R q qi n) :
    weightDiagMatrix q n d * jimboHeckeHom R hqi d n x =
      jimboHeckeHom R hqi d n x * weightDiagMatrix q n d := by
  obtain ⟨w, rfl⟩ := RingQuot.mkAlgHom_surjective R (HeckeRel R q qi n) x
  refine FreeAlgebra.induction R (Fin n)
    (motive := fun w =>
      weightDiagMatrix q n d * jimboHeckeHom R hqi d n (Hecke.mk R q qi n w) =
        jimboHeckeHom R hqi d n (Hecke.mk R q qi n w) * weightDiagMatrix q n d)
    (fun r => ?_)
    (fun k => ?_)
    (fun a b ha hb => ?_)
    (fun a b ha hb => ?_) w
  · rw [AlgHom.commutes, AlgHom.commutes]
    exact (Algebra.commutes r (weightDiagMatrix q n d)).symm
  · change weightDiagMatrix q n d * jimboHeckeHom R hqi d n (Hecke.σ R q qi n k) =
      jimboHeckeHom R hqi d n (Hecke.σ R q qi n k) * weightDiagMatrix q n d
    rw [jimboHeckeHom_σ]
    exact jimboGen_comm_weightDiag R q qi d n k
  · rw [map_mul, map_mul, ← Matrix.mul_assoc, ha, Matrix.mul_assoc, hb, ← Matrix.mul_assoc]
  · rw [map_add, map_add, Matrix.mul_add, Matrix.add_mul, ha, hb]

/-- **General-`n`, Rank-`d` Unnormalized Ocneanu–Turaev Markov Trace (`ocneanuRankTrace`):**
`τ_{d, n}(x) = tr(D_{n, d} * ρ_{d, n}(x))` as an `R`-linear functional `Hecke R q qi n →ₗ[R] R`. -/
noncomputable def ocneanuRankTrace {q qi : R} (hqi : q * qi = 1) (d n : ℕ) :
    Hecke R q qi n →ₗ[R] R where
  toFun x := (weightDiagMatrix q n d * jimboHeckeHom R hqi d n x).trace
  map_add' x y := by
    rw [map_add, Matrix.mul_add, Matrix.trace_add]
  map_smul' r x := by
    rw [map_smul, Matrix.mul_smul, Matrix.trace_smul, RingHom.id_apply]

/-- Explicit diagonal-sum formula for `ocneanuRankTrace`:
`τ_{d, n}(x) = ∑_{c : ColorConfig n d} configWeight q c * ρ_{d, n}(x) c c`. -/
theorem ocneanuRankTrace_apply {q qi : R} (hqi : q * qi = 1) (d n : ℕ) (x : Hecke R q qi n) :
    ocneanuRankTrace R hqi d n x =
      ∑ c : ColorConfig n d, configWeight q c * jimboHeckeHom R hqi d n x c c := by
  classical
  unfold ocneanuRankTrace weightDiagMatrix
  simp [Matrix.trace, Matrix.diag, Matrix.diagonal_mul]

/-- **Normalization on `1` (`ocneanuRankTrace_one`):**
`τ_{d, n}(1) = (qDimPoly q d) ^ (n + 1)` for all `d, n : ℕ`. -/
theorem ocneanuRankTrace_one {q qi : R} (hqi : q * qi = 1) (d n : ℕ) :
    ocneanuRankTrace R hqi d n 1 = qDimPoly q d ^ (n + 1) := by
  rw [ocneanuRankTrace_apply, map_one]
  simp only [Matrix.one_apply, ↓reduceIte, mul_one]
  unfold configWeight qDimPoly
  have hprod := (Fintype.prod_sum (fun (_ : Fin (n + 1)) (b : Fin d) => strandWeight q b)).symm
  rw [Finset.prod_const, Finset.card_fin] at hprod
  exact hprod

/-- **Trace Symmetry (`ocneanuRankTrace_symm`):**
`τ_{d, n}(x * y) = τ_{d, n}(y * x)` for **all** `d, n : ℕ` and **all** `x, y : Hecke R q qi n`. -/
theorem ocneanuRankTrace_symm {q qi : R} (hqi : q * qi = 1) (d n : ℕ)
    (x y : Hecke R q qi n) :
    ocneanuRankTrace R hqi d n (x * y) = ocneanuRankTrace R hqi d n (y * x) := by
  unfold ocneanuRankTrace
  dsimp only [LinearMap.coe_mk, AddHom.coe_mk]
  rw [map_mul, map_mul, ← Matrix.mul_assoc, Matrix.trace_mul_comm, ← Matrix.mul_assoc,
    ← jimboHeckeHom_comm_weightDiag R hqi d n y, Matrix.mul_assoc]

/-- Right-strand identity tensor extension `M ↦ M ⊗ I_d` from `ColorConfig n d` to `ColorConfig (n + 1) d`. -/
noncomputable def tensorRightId (d n : ℕ) :
    Matrix (ColorConfig n d) (ColorConfig n d) R →ₐ[R]
      Matrix (ColorConfig (n + 1) d) (ColorConfig (n + 1) d) R where
  toFun M := Matrix.of fun c c' =>
    if c' (Fin.last (n + 1)) = c (Fin.last (n + 1)) then
      M (Fin.init c) (Fin.init c')
    else 0
  map_one' := by
    ext c c'
    simp only [Matrix.of_apply, Matrix.one_apply]
    by_cases hlast : c' (Fin.last (n + 1)) = c (Fin.last (n + 1))
    · rw [if_pos hlast]
      by_cases hinit : Fin.init c = Fin.init c'
      · have heq : c = c' := by
          rw [← Fin.snoc_init_self c, ← Fin.snoc_init_self c', hinit, hlast]
        simp [heq]
      · have hne : c ≠ c' := fun h => hinit (congrArg Fin.init h)
        simp [hinit, hne]
    · have hne : c ≠ c' := fun h => hlast (congrArg (fun f => f (Fin.last (n + 1))) h).symm
      simp [hlast, hne]
  map_mul' A B := by
    ext c c''
    simp only [Matrix.mul_apply, Matrix.of_apply]
    rw [← Equiv.sum_comp (Fin.snocEquiv (fun _ : Fin (n + 2) => Fin d)), Fintype.sum_prod_type]
    by_cases hlast : c'' (Fin.last (n + 1)) = c (Fin.last (n + 1))
    · rw [if_pos hlast, Finset.sum_eq_single (c (Fin.last (n + 1)))]
      · refine Finset.sum_congr rfl fun u _ => ?_
        have hs_last : Fin.snocEquiv (fun _ : Fin (n + 2) => Fin d) (c (Fin.last (n + 1)), u)
            (Fin.last (n + 1)) = c (Fin.last (n + 1)) := by
          simp [Fin.snocEquiv]
        have hs_init : Fin.init (Fin.snocEquiv (fun _ : Fin (n + 2) => Fin d)
            (c (Fin.last (n + 1)), u)) = u := by
          simp [Fin.snocEquiv]
        rw [if_pos hs_last, if_pos (hlast.trans hs_last.symm), hs_init]
      · intro b _ hb
        refine Finset.sum_eq_zero fun u _ => ?_
        have hs_last : Fin.snocEquiv (fun _ : Fin (n + 2) => Fin d) (b, u)
            (Fin.last (n + 1)) = b := by
          simp [Fin.snocEquiv]
        rw [if_neg (by rw [hs_last]; exact hb), zero_mul]
      · intro h; exact absurd (Finset.mem_univ _) h
    · rw [if_neg hlast]
      symm
      refine Finset.sum_eq_zero fun b _ => Finset.sum_eq_zero fun u _ => ?_
      have hs_last : Fin.snocEquiv (fun _ : Fin (n + 2) => Fin d) (b, u)
          (Fin.last (n + 1)) = b := by
        simp [Fin.snocEquiv]
      by_cases hb : b = c (Fin.last (n + 1))
      · have h2 : c'' (Fin.last (n + 1)) ≠
            Fin.snocEquiv (fun _ : Fin (n + 2) => Fin d) (b, u) (Fin.last (n + 1)) := by
          rw [hs_last, hb]; exact hlast
        rw [if_neg h2, mul_zero]
      · have h1 : Fin.snocEquiv (fun _ : Fin (n + 2) => Fin d) (b, u) (Fin.last (n + 1)) ≠
            c (Fin.last (n + 1)) := by
          rw [hs_last]; exact hb
        rw [if_neg h1, zero_mul]
  map_zero' := by ext; simp
  map_add' A B := by
    ext c c'
    simp only [Matrix.of_apply, Matrix.add_apply]
    split_ifs <;> simp
  commutes' r := by
    ext c c'
    simp only [Matrix.of_apply, Matrix.algebraMap_eq_diagonal, Matrix.diagonal_apply]
    by_cases hlast : c' (Fin.last (n + 1)) = c (Fin.last (n + 1))
    · rw [if_pos hlast]
      by_cases hinit : Fin.init c = Fin.init c'
      · have heq : c = c' := by
          rw [← Fin.snoc_init_self c, ← Fin.snoc_init_self c', hinit, hlast]
        simp [heq]
      · have hne : c ≠ c' := fun h => hinit (congrArg Fin.init h)
        simp [hinit, hne]
    · have hne : c ≠ c' := fun h => hlast (congrArg (fun f => f (Fin.last (n + 1))) h).symm
      simp [hlast, hne]

/-- **Intertwining of `heckeEmbed` with `tensorRightId` (`jimboHeckeHom_embed`):**
`ρ_{d, n+1}(heckeEmbed x) = ρ_{d, n}(x) ⊗ I_d` for every `x : Hecke R q qi n`. -/
theorem jimboHeckeHom_embed {q qi : R} (hqi : q * qi = 1) (d n : ℕ) (x : Hecke R q qi n) :
    jimboHeckeHom R hqi d (n + 1) (heckeEmbed R q qi n x) =
      tensorRightId R d n (jimboHeckeHom R hqi d n x) := by
  have hhom :
      (jimboHeckeHom R hqi d (n + 1)).comp (heckeEmbed R q qi n) =
        (tensorRightId R d n).comp (jimboHeckeHom R hqi d n) := by
    apply Hecke.hom_ext
    intro k
    simp only [AlgHom.comp_apply, heckeEmbed_σ, jimboHeckeHom_σ]
    classical
    ext c c'
    unfold jimboGen liftLocal2AlgHom tensorRightId
    simp only [AlgHom.coe_mk, RingHom.coe_mk, MonoidHom.coe_mk, OneHom.coe_mk, Matrix.of_apply]
    have hlast0 : Fin.last (n + 1) ≠ k.castSucc.castSucc :=
      Fin.ne_of_val_ne (by simp; omega)
    have hlast1 : Fin.last (n + 1) ≠ k.castSucc.succ :=
      Fin.ne_of_val_ne (by simp; omega)
    have hsucc_eq : k.castSucc.succ = k.succ.castSucc := by
      ext; simp
    by_cases hlast : c' (Fin.last (n + 1)) = c (Fin.last (n + 1))
    · rw [if_pos hlast]
      have hiff : AgreeOffPair k.castSucc c c' ↔ AgreeOffPair k (Fin.init c) (Fin.init c') := by
        constructor
        · intro h m hm0 hm1
          simp only [Fin.init]
          refine h m.castSucc ?_ ?_
          · intro hc; exact hm0 (Fin.castSucc_inj.mp hc)
          · rw [hsucc_eq]; intro hc; exact hm1 (Fin.castSucc_inj.mp hc)
        · intro h m
          refine Fin.lastCases ?_ (fun m' => ?_) m
          · intro _ _; exact hlast
          · intro hm0 hm1
            have hm0' : m' ≠ k.castSucc := fun hc => hm0 (congrArg Fin.castSucc hc)
            have hm1' : m' ≠ k.succ := fun hc => hm1 (by rw [hsucc_eq, hc])
            exact h m' hm0' hm1'
      by_cases hp : AgreeOffPair k (Fin.init c) (Fin.init c')
      · rw [if_pos (hiff.mpr hp), if_pos hp]
        simp only [Fin.init, hsucc_eq]
      · rw [if_neg (mt hiff.mp hp), if_neg hp]
    · rw [if_neg hlast, if_neg]
      intro hp
      exact hlast (hp (Fin.last (n + 1)) hlast0 hlast1)
  exact AlgHom.congr_fun hhom x

/-- Diagonal-right entry of the top Jimbo generator `jimboGen (Fin.last n)` on `Fin.snoc`:
`jimboGen (Fin.last n) (Fin.snoc v b) (Fin.snoc u b)` vanishes unless `v = u`, where it equals
`jimboDiag q qi (u (Fin.last n)) b`! -/
theorem jimboGen_last_snoc_same_right (q qi : R) (d n : ℕ)
    (v u : ColorConfig n d) (b : Fin d) :
    jimboGen R q qi d (n + 1) (Fin.last n)
        (Fin.snoc (α := fun _ => Fin d) v b) (Fin.snoc (α := fun _ => Fin d) u b) =
      if v = u then jimboDiag q qi (u (Fin.last n)) b else 0 := by
  classical
  unfold jimboGen liftLocal2AlgHom jimboLocal2
  simp only [AlgHom.coe_mk, RingHom.coe_mk, MonoidHom.coe_mk, OneHom.coe_mk, Matrix.of_apply]
  have hsucc : (Fin.last n : Fin (n + 1)).succ = Fin.last (n + 1) := by
    ext; simp
  rw [hsucc, Fin.snoc_last, Fin.snoc_last, Fin.snoc_castSucc, Fin.snoc_castSucc]
  by_cases hvu : v = u
  · subst hvu
    have hoff : AgreeOffPair (Fin.last n)
        (Fin.snoc (α := fun _ => Fin d) v b) (Fin.snoc (α := fun _ => Fin d) v b) :=
      fun _ _ _ => rfl
    rw [if_pos hoff, if_pos rfl, if_pos rfl]
  · rw [if_neg hvu]
    by_cases hoff : AgreeOffPair (Fin.last n)
        (Fin.snoc (α := fun _ => Fin d) v b) (Fin.snoc (α := fun _ => Fin d) u b)
    · rw [if_pos hoff]
      have hlast_ne : u (Fin.last n) ≠ v (Fin.last n) := by
        intro heq
        apply hvu
        funext m
        rcases eq_or_ne m (Fin.last n) with rfl | hm
        · exact heq.symm
        · have hm0 : m.castSucc ≠ (Fin.last n).castSucc := fun hc => hm (Fin.castSucc_inj.mp hc)
          have hm1 : m.castSucc ≠ (Fin.last n).succ := by
            rw [hsucc]; exact (Fin.castSucc_lt_last m).ne
          simpa [Fin.snoc_castSucc] using (hoff m.castSucc hm0 hm1).symm
      have h1 : (u (Fin.last n), b) ≠ (v (Fin.last n), b) :=
        fun h => hlast_ne (Prod.mk.inj h).1
      have h2 : (u (Fin.last n), b) ≠ (v (Fin.last n), b).swap := by
        intro h
        obtain ⟨hub, hbv⟩ := Prod.mk.inj h
        exact hlast_ne (hub.trans hbv)
      rw [if_neg h1, if_neg h2]
    · rw [if_neg hoff]

/-- **General-`n` Tower Stabilization (`ocneanuRankTrace_embed`):**
For **every** `d, n : ℕ` and **every** `x : Hecke R q qi n` (`q * qi = 1`),
`τ_{d, n+1}(heckeEmbed x) = qDimPoly q d * τ_{d, n}(x)`. -/
theorem ocneanuRankTrace_embed {q qi : R} (hqi : q * qi = 1) (d n : ℕ)
    (x : Hecke R q qi n) :
    ocneanuRankTrace R hqi d (n + 1) (heckeEmbed R q qi n x) =
      qDimPoly q d * ocneanuRankTrace R hqi d n x := by
  rw [ocneanuRankTrace_apply, ocneanuRankTrace_apply, jimboHeckeHom_embed]
  rw [← Equiv.sum_comp (Fin.snocEquiv (fun _ : Fin (n + 2) => Fin d)), Fintype.sum_prod_type]
  unfold qDimPoly
  rw [Finset.sum_mul]
  refine Finset.sum_congr rfl fun b _ => ?_
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun u _ => ?_
  unfold tensorRightId
  simp only [AlgHom.coe_mk, RingHom.coe_mk, MonoidHom.coe_mk, OneHom.coe_mk, Matrix.of_apply,
    Fin.snocEquiv, Equiv.coe_fn_mk, ↓reduceIte, Fin.init_snoc, configWeight_snoc]
  ring

/-- **General-`n` Markov Type-II Positive Crossing Theorem (`ocneanuRankTrace_markov_pos`):**
For **every** `d ≥ 1`, **every** `n : ℕ`, and **every** `x : Hecke R q qi n` (`q * qi = 1`),
`τ_{d, n+1}(heckeEmbed x * T_n) = q ^ (2 * d - 1) * τ_{d, n}(x)`. -/
theorem ocneanuRankTrace_markov_pos {q qi : R} (hqi : q * qi = 1) {d : ℕ} (hd : 1 ≤ d)
    (n : ℕ) (x : Hecke R q qi n) :
    ocneanuRankTrace R hqi d (n + 1)
        (heckeEmbed R q qi n x * Hecke.σ R q qi (n + 1) (Fin.last n)) =
      q ^ (2 * d - 1) * ocneanuRankTrace R hqi d n x := by
  classical
  rw [ocneanuRankTrace_apply, ocneanuRankTrace_apply, map_mul, jimboHeckeHom_embed,
    jimboHeckeHom_σ]
  rw [← Equiv.sum_comp (Fin.snocEquiv (fun _ : Fin (n + 2) => Fin d)), Fintype.sum_prod_type,
    Finset.sum_comm]
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun u _ => ?_
  have hdiag : ∀ b : Fin d,
      (tensorRightId R d n (jimboHeckeHom R hqi d n x) *
          jimboGen R q qi d (n + 1) (Fin.last n))
        (Fin.snoc (α := fun _ => Fin d) u b) (Fin.snoc (α := fun _ => Fin d) u b) =
        jimboHeckeHom R hqi d n x u u * jimboDiag q qi (u (Fin.last n)) b := by
    intro b
    simp only [Matrix.mul_apply]
    rw [← Equiv.sum_comp (Fin.snocEquiv (fun _ : Fin (n + 2) => Fin d)), Fintype.sum_prod_type]
    rw [Finset.sum_eq_single b]
    · rw [Finset.sum_eq_single u]
      · simp [tensorRightId, Fin.snocEquiv, jimboGen_last_snoc_same_right]
      · intro v _ hvu
        simp [tensorRightId, Fin.snocEquiv, jimboGen_last_snoc_same_right, hvu]
      · intro h; exact absurd (Finset.mem_univ _) h
    · intro b' _ hb'
      refine Finset.sum_eq_zero fun v _ => ?_
      simp [tensorRightId, Fin.snocEquiv, hb']
    · intro h; exact absurd (Finset.mem_univ _) h
  have hsum :
      (∑ b : Fin d,
          configWeight q (Fin.snocEquiv (fun _ : Fin (n + 2) => Fin d) (b, u)) *
            (tensorRightId R d n (jimboHeckeHom R hqi d n x) *
                jimboGen R q qi d (n + 1) (Fin.last n))
              (Fin.snocEquiv (fun _ : Fin (n + 2) => Fin d) (b, u))
              (Fin.snocEquiv (fun _ : Fin (n + 2) => Fin d) (b, u))) =
        (configWeight q u * jimboHeckeHom R hqi d n x u u) *
          (∑ b : Fin d, strandWeight q b * jimboDiag q qi (u (Fin.last n)) b) := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun b _ => ?_
    simp only [Fin.snocEquiv, Equiv.coe_fn_mk, configWeight_snoc, hdiag b]
    ring
  rw [hsum, jimbo_pos_curl_sum R hqi hd (u (Fin.last n))]
  ring

/-- **General-`n` Markov Type-II Negative Crossing Theorem (`ocneanuRankTrace_markov_neg`):**
For **every** `d ≥ 1`, **every** `n : ℕ`, and **every** `x : Hecke R q qi n` (`q * qi = 1`),
`τ_{d, n+1}(heckeEmbed x * T_n⁻¹) = qi * τ_{d, n}(x)`. -/
theorem ocneanuRankTrace_markov_neg {q qi : R} (hqi : q * qi = 1) {d : ℕ} (hd : 1 ≤ d)
    (n : ℕ) (x : Hecke R q qi n) :
    ocneanuRankTrace R hqi d (n + 1)
        (heckeEmbed R q qi n x * Hecke.σInv R q qi (n + 1) (Fin.last n)) =
      qi * ocneanuRankTrace R hqi d n x := by
  unfold Hecke.σInv
  rw [mul_sub, mul_smul_comm, mul_one, map_sub, map_smul,
    ocneanuRankTrace_markov_pos R hqi hd n x, ocneanuRankTrace_embed R hqi d n x,
    smul_eq_mul, ← mul_assoc, qDimPoly_mul_diff R hqi hd]
  ring

/-! ### §2C. Loop-Normalized Ocneanu–Markov Trace Tower (`τNorm_n(1) = 1`, Convention D at `d = 2`) -/

/-- Loop-normalized Ocneanu–Markov trace `τNorm_{d, n}(x) = dinv ^ (n + 1) * τ_{d, n}(x)`
for any explicit loop inverse `dinv : R` satisfying `qDimPoly q d * dinv = 1`. -/
noncomputable def normalizedOcneanuTrace {q qi : R} (hqi : q * qi = 1) (d : ℕ) (dinv : R)
    (n : ℕ) : Hecke R q qi n →ₗ[R] R :=
  (dinv ^ (n + 1)) • ocneanuRankTrace R hqi d n

/-- Normalized trace satisfies `τNorm_{d, n}(1) = 1`, trace symmetry, exact `1×` strand-addition
stabilization, and Markov Type-II moves with parameters `z₊ = q^{2d - 1} * dinv` (equal to
`q³ * (1 + q²)⁻¹ = z_D` at `d = 2`!) and `z₋ = qi * dinv`. -/
theorem normalizedOcneanuTrace_axioms {q qi : R} (hqi : q * qi = 1) {d : ℕ} (hd : 1 ≤ d)
    {dinv : R} (hdinv : qDimPoly q d * dinv = 1) (n : ℕ) (x y : Hecke R q qi n) :
    normalizedOcneanuTrace R hqi d dinv n 1 = 1 ∧
      normalizedOcneanuTrace R hqi d dinv n (x * y) =
        normalizedOcneanuTrace R hqi d dinv n (y * x) ∧
      normalizedOcneanuTrace R hqi d dinv (n + 1) (heckeEmbed R q qi n x) =
        normalizedOcneanuTrace R hqi d dinv n x ∧
      normalizedOcneanuTrace R hqi d dinv (n + 1)
          (heckeEmbed R q qi n x * Hecke.σ R q qi (n + 1) (Fin.last n)) =
        (q ^ (2 * d - 1) * dinv) * normalizedOcneanuTrace R hqi d dinv n x ∧
      normalizedOcneanuTrace R hqi d dinv (n + 1)
          (heckeEmbed R q qi n x * Hecke.σInv R q qi (n + 1) (Fin.last n)) =
        (qi * dinv) * normalizedOcneanuTrace R hqi d dinv n x := by
  unfold normalizedOcneanuTrace
  simp only [LinearMap.smul_apply, smul_eq_mul]
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rw [ocneanuRankTrace_one, ← mul_pow, mul_comm dinv, hdinv, one_pow]
  · rw [ocneanuRankTrace_symm]
  · rw [ocneanuRankTrace_embed, pow_succ]
    calc (dinv ^ (n + 1) * dinv) * (qDimPoly q d * ocneanuRankTrace R hqi d n x)
        = dinv ^ (n + 1) * (qDimPoly q d * dinv) * ocneanuRankTrace R hqi d n x := by ring
      _ = dinv ^ (n + 1) * ocneanuRankTrace R hqi d n x := by rw [hdinv, mul_one]
  · rw [ocneanuRankTrace_markov_pos R hqi hd n x, pow_succ]
    ring
  · rw [ocneanuRankTrace_markov_neg R hqi hd n x, pow_succ]
    ring

/-- Explicit Convention-D cross-check at `d = 2`: `qDimPoly q 2 = 1 + q²` and `q ^ (2 * 2 - 1) = q³`. -/
theorem conventionD_d2_parameters (q : R) :
    qDimPoly q 2 = 1 + q ^ 2 ∧ q ^ (2 * 2 - 1) = q ^ 3 := by
  refine ⟨?_, rfl⟩
  unfold qDimPoly strandWeight
  rw [Fin.sum_univ_two]
  simp

end OcneanuMarkovTraceTower

end HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower
