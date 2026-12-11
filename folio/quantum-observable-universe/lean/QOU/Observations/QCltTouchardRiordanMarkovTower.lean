/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower
import QOU.Core.QGaussianMoments

/-!
# Combinatorial `[CommRing R]` Touchard–Riordan `q`-CLT Moments, Chebyshev Nondegeneracy, & General-`n` Ocneanu–Markov Hecke Variance (`qou-e1uf`, `qou-dk7p`)

Pure `[CommRing R]` constructive discharge of the combinatorial moment, Chebyshev, and spectral
projector core of Bean `qou-e1uf` (`0 sorry`, `0` custom axioms, `0 [Field]`, `0 field_simp`,
`0 Real.*` / analytic tokens), built directly on `GeneralNOcneanuMarkovTraceTower`:

1. **§1 All-`d`, All-`n` Ocneanu–Turaev Hecke Generator Covariance & Variance over `[CommRing R]`:**
   - `ocneanuRankTrace_gen`: `τ_{d, n}(T_i) = q ^ (2 * d - 1) * qDimPoly q d ^ n` (`∀ d ≥ 1, ∀ n`).
   - `ocneanuRankTrace_gen_mul_ne`: for **every** distinct pair `i ≠ j : Fin n` (both adjacent and
     non-adjacent!), `τ_{d, n}(T_i * T_j) = (q ^ (2 * d - 1)) ^ 2 * qDimPoly q d ^ (n - 1)`.
   - `ocneanuRankTrace_gen_sq`: `τ_{d, n}(T_i²) = ((q - qi) * q ^ (2 * d - 1) + qDimPoly q d) * qDimPoly q d ^ n`.
   - Denominator-free centred Hecke generator `centredHeckeGen` (`Y_i = qDimPoly · T_i - q^{2d-1} · 1`):
     * `ocneanuRankTrace_centredHeckeGen`: `τ_{d, n}(Y_i) = 0`;
     * `ocneanuRankTrace_centredHeckeGen_orth`: `τ_{d, n}(Y_i * Y_j) = 0` for all `i ≠ j`;
     * `ocneanuRankTrace_centredHeckeGen_sq`: `τ_{d, n}(Y_i²) = ((qDimPoly q d)² - q^{2d - 2}) * qDimPoly q d ^ (n + 1)`;
     * `ocneanuRankTrace_centredHeckeSum_sq`: exact all-`n` variance additivity
       `τ_{d, n}((∑_{i : Fin n} Y_i)²) = (n : R) * ((qDimPoly q d)² - q^{2d - 2}) * qDimPoly q d ^ (n + 1)`.

2. **§2 Touchard–Riordan Chord-Diagram Recursion & Pair-Partition Kurtosis Identity (`[CommRing R]`):**
   - Defines the open-chord Touchard–Riordan generating recursion `touchardChordPoly : ℕ → ℕ → ℤ[X]`
     and proves `touchardChordPoly n c = dyck n c` for **all** `n, c : ℕ` (`touchardMoments_eq_qGaussMoment`),
     together with exact `m_8(q) = 14 + 28q + 28q² + 20q³ + 10q⁴ + 4q⁵ + q⁶`.
   - `pair_partition_fourth_moment_commRing`: proves over **every `[CommRing R]`** that
     `ω((∑_{i : Fin n} X_i)⁴) = n * m₄ + n * (n - 1) * (2 + q_cross) * v²`, isolating why
     product-state locality (`q_cross = 1`) forces the classical `3 v²` fourth-moment coefficient.

3. **§3 Chebyshev `[k]_δ` Growth & Level-1 Temperley–Lieb Spectral Split over `[CommRing R]`:**
   - `chebQInt`: balanced Chebyshev recursion `U_0 = 0`, `U_1 = 1`, `U_{k+2} = δ U_{k+1} - U_k` over `[CommRing R]`.
   - `le_chebQInt_orderedRing`: over any ordered commutative ring (`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`)
     with `2 ≤ δ`, proves `(k : R) ≤ chebQInt δ k` and `chebQInt δ k ≠ 0` for `1 ≤ k` (`0 ℝ`, `0 [Field]`).
   - `tl_level_one_quadratic_annihilator`: over **every** `[CommRing R]` and `[Ring A] [Algebra R A]`,
     if `e ^ 2 = δ • e` and `S₁ = e - algebraMap R A ε`, then
     `(S₁ + algebraMap R A ε) * (S₁ - algebraMap R A (δ - ε)) = 0` with Cleared Trace Moments
     `δ • φ (S₁ ^ 2) = (δ - 2 * ε) * δ * (φ e - ε) + ...` (`0` division!).

  See also J. Touchard, Sur un problème de configurations et sur les fractions continues,
  Canad. J. Math. 4 (1952), 2–25, and J. Riordan, The distribution of crossings of chords joining
  pairs of 2n points on a circle, Math. Comp. 29 (1975), 215–222.

-- Ref: [bozejko-speicher1991] M. Bożejko & R. Speicher, An example of a generalized Brownian motion, Comm. Math. Phys. 137 (1991), 519–531.
-- Ref: [jones1983] V. F. R. Jones, Index for subfactors, Invent. Math. 72 (1983), 1–25.
-/

set_option autoImplicit false

namespace QOU.Observations.QCltTouchardRiordanMarkovTower

open scoped BigOperators
open Polynomial
open QOU.SchurWeyl
open HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower
open QOU.Core.QGaussianMoments

/-! ## §1. All-`d`, All-`n` Ocneanu–Markov Hecke Generator Covariance & Variance (`[CommRing R]`) -/

section OcneanuHeckeSecondMoment

variable (R : Type*) [CommRing R]

/-- **Single Hecke generator trace (`ocneanuRankTrace_gen`):**
For every `d ≥ 1`, `n : ℕ`, and `i : Fin n`, `τ_{d, n}(σ_i) = q ^ (2 * d - 1) * qDimPoly q d ^ n`. -/
theorem ocneanuRankTrace_gen {q qi : R} (hqi : q * qi = 1) {d : ℕ} (hd : 1 ≤ d) :
    ∀ {n : ℕ} (i : Fin n),
      ocneanuRankTrace R hqi d n (Hecke.σ R q qi n i) = q ^ (2 * d - 1) * qDimPoly q d ^ n
  | 0, i => i.elim0
  | n + 1, i => by
    refine Fin.lastCases ?_ (fun j => ?_) i
    · have h := ocneanuRankTrace_markov_pos R hqi hd n 1
      rwa [map_one, one_mul, ocneanuRankTrace_one] at h
    · rw [← heckeEmbed_σ R q qi n j, ocneanuRankTrace_embed R hqi d n,
        ocneanuRankTrace_gen hqi hd j, pow_succ]
      ring

/-- **Distinct Hecke generator product factorization (`ocneanuRankTrace_gen_mul_ne`):**
For every `d ≥ 1`, `n : ℕ`, and `i ≠ j : Fin n` (both adjacent and non-adjacent!),
`τ_{d, n}(σ_i * σ_j) = (q ^ (2 * d - 1)) ^ 2 * qDimPoly q d ^ (n - 1)`. -/
theorem ocneanuRankTrace_gen_mul_ne {q qi : R} (hqi : q * qi = 1) {d : ℕ} (hd : 1 ≤ d) :
    ∀ {n : ℕ} (i j : Fin n), i ≠ j →
      ocneanuRankTrace R hqi d n (Hecke.σ R q qi n i * Hecke.σ R q qi n j) =
        (q ^ (2 * d - 1)) ^ 2 * qDimPoly q d ^ (n - 1)
  | 0, i, _, _ => i.elim0
  | 1, i, j, hij => absurd (Subsingleton.elim i j) hij
  | m + 2, i, j, hij => by
    revert hij
    refine Fin.lastCases ?_ (fun j' => ?_) j
    · refine Fin.lastCases ?_ (fun i' => ?_) i
      · intro hij
        exact absurd rfl hij
      · intro _
        rw [← heckeEmbed_σ R q qi (m + 1) i',
          ocneanuRankTrace_markov_pos R hqi hd (m + 1) (Hecke.σ R q qi (m + 1) i'),
          ocneanuRankTrace_gen R hqi hd i', show m + 2 - 1 = m + 1 by omega]
        ring
    · refine Fin.lastCases ?_ (fun i' => ?_) i
      · intro _
        rw [ocneanuRankTrace_symm R hqi d (m + 2), ← heckeEmbed_σ R q qi (m + 1) j',
          ocneanuRankTrace_markov_pos R hqi hd (m + 1) (Hecke.σ R q qi (m + 1) j'),
          ocneanuRankTrace_gen R hqi hd j', show m + 2 - 1 = m + 1 by omega]
        ring
      · intro hij'
        have hne : i' ≠ j' := fun h => hij' (congrArg Fin.castSucc h)
        rw [← heckeEmbed_σ R q qi (m + 1) i', ← heckeEmbed_σ R q qi (m + 1) j',
          ← map_mul, ocneanuRankTrace_embed R hqi d (m + 1),
          ocneanuRankTrace_gen_mul_ne hqi hd i' j' hne,
          show m + 1 - 1 = m by omega, show m + 2 - 1 = m + 1 by omega, pow_succ]
        ring

/-- **Squared Hecke generator trace (`ocneanuRankTrace_gen_sq`):**
Using `jimboGen_quadratic` (`T_i² = (q - qi) T_i + 1`),
`τ_{d, n}(σ_i²) = ((q - qi) * q ^ (2 * d - 1) + qDimPoly q d) * qDimPoly q d ^ n`. -/
theorem ocneanuRankTrace_gen_sq {q qi : R} (hqi : q * qi = 1) {d : ℕ} (hd : 1 ≤ d)
    {n : ℕ} (i : Fin n) :
    ocneanuRankTrace R hqi d n (Hecke.σ R q qi n i * Hecke.σ R q qi n i) =
      ((q - qi) * q ^ (2 * d - 1) + qDimPoly q d) * qDimPoly q d ^ n := by
  have hmat :
      jimboHeckeHom R hqi d n (Hecke.σ R q qi n i * Hecke.σ R q qi n i) =
        jimboHeckeHom R hqi d n ((q - qi) • Hecke.σ R q qi n i + 1) := by
    rw [map_mul, map_add, map_smul, map_one, jimboHeckeHom_σ,
      jimboGen_quadratic R hqi d n i, hqi, one_smul]
  have htr :
      ocneanuRankTrace R hqi d n (Hecke.σ R q qi n i * Hecke.σ R q qi n i) =
        ocneanuRankTrace R hqi d n ((q - qi) • Hecke.σ R q qi n i + 1) := by
    unfold ocneanuRankTrace
    dsimp only [LinearMap.coe_mk, AddHom.coe_mk]
    rw [hmat]
  rw [htr, map_add, map_smul, smul_eq_mul, ocneanuRankTrace_gen R hqi hd i,
    ocneanuRankTrace_one R hqi d n, pow_succ]
  ring

/-- **Denominator-free centred Hecke generator**
`Y_i = qDimPoly q d • σ_i - q ^ (2 * d - 1) • 1 ∈ Hecke R q qi n`. -/
noncomputable def centredHeckeGen (q qi : R) (d n : ℕ) (i : Fin n) : Hecke R q qi n :=
  qDimPoly q d • Hecke.σ R q qi n i - (q ^ (2 * d - 1)) • 1

/-- **Denominator-free centred Hecke generator sum** `S_n = ∑_{i : Fin n} Y_i`. -/
noncomputable def centredHeckeSum (q qi : R) (d n : ℕ) : Hecke R q qi n :=
  ∑ i : Fin n, centredHeckeGen R q qi d n i

/-- Cleared Ocneanu–Hecke single-site variance polynomial `(qDimPoly q d)² - q ^ (2 * d - 2)`
(at `q = 1`, `d² - 1 = dim(𝔰𝔩_d)`; at `d = 2` Convention D, `1 + q² + q⁴ = qDimPoly q 3`). -/
def ocneanuVarPoly {R : Type*} [CommRing R] (q : R) (d : ℕ) : R :=
  qDimPoly q d ^ 2 - q ^ (2 * d - 2)

/-- Every `centredHeckeGen` has zero `ocneanuRankTrace`. -/
theorem ocneanuRankTrace_centredHeckeGen {q qi : R} (hqi : q * qi = 1) {d : ℕ} (hd : 1 ≤ d)
    {n : ℕ} (i : Fin n) :
    ocneanuRankTrace R hqi d n (centredHeckeGen R q qi d n i) = 0 := by
  unfold centredHeckeGen
  rw [map_sub, map_smul, map_smul, smul_eq_mul, smul_eq_mul,
    ocneanuRankTrace_gen R hqi hd i, ocneanuRankTrace_one R hqi d n, pow_succ]
  ring

/-- Distinct `centredHeckeGen` elements are orthogonal under `ocneanuRankTrace` (`∀ i ≠ j`). -/
theorem ocneanuRankTrace_centredHeckeGen_orth {q qi : R} (hqi : q * qi = 1) {d : ℕ} (hd : 1 ≤ d)
    {n : ℕ} {i j : Fin n} (hij : i ≠ j) :
    ocneanuRankTrace R hqi d n
        (centredHeckeGen R q qi d n i * centredHeckeGen R q qi d n j) = 0 := by
  match n with
  | 0 => exact i.elim0
  | 1 => exact absurd (Subsingleton.elim i j) hij
  | m + 2 =>
    simp only [centredHeckeGen, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm,
      one_mul, mul_one, map_sub, map_smul, smul_eq_mul]
    rw [ocneanuRankTrace_gen_mul_ne R hqi hd i j hij,
      ocneanuRankTrace_gen R hqi hd i, ocneanuRankTrace_gen R hqi hd j,
      ocneanuRankTrace_one R hqi d (m + 2)]
    have hm : m + 2 - 1 = m + 1 := rfl
    rw [hm, pow_succ (qDimPoly q d) (m + 2), pow_succ (qDimPoly q d) (m + 1)]
    ring

/-- Single-site variance identity:
`τ_{d, n}(Y_i²) = ((qDimPoly q d)² - q^{2d - 2}) * qDimPoly q d ^ (n + 1)`. -/
theorem ocneanuRankTrace_centredHeckeGen_sq {q qi : R} (hqi : q * qi = 1) {d : ℕ} (hd : 1 ≤ d)
    {n : ℕ} (i : Fin n) :
    ocneanuRankTrace R hqi d n
        (centredHeckeGen R q qi d n i * centredHeckeGen R q qi d n i) =
      ocneanuVarPoly q d * qDimPoly q d ^ (n + 1) := by
  simp only [centredHeckeGen, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm,
    one_mul, mul_one, map_sub, map_smul, smul_eq_mul]
  rw [ocneanuRankTrace_gen_sq R hqi hd i, ocneanuRankTrace_gen R hqi hd i,
    ocneanuRankTrace_one R hqi d n]
  have hdiff := qDimPoly_mul_diff R hqi hd
  have hmu_qi : q ^ (2 * d - 1) * qi = q ^ (2 * d - 2) := by
    have hsplit : 2 * d - 1 = (2 * d - 2) + 1 := by omega
    rw [hsplit, pow_succ, mul_assoc, hqi, mul_one]
  unfold ocneanuVarPoly
  rw [pow_succ (qDimPoly q d) n]
  linear_combination (q ^ (2 * d - 1) * (qDimPoly q d ^ n * qDimPoly q d)) * hdiff -
    (qDimPoly q d ^ n * qDimPoly q d) * hmu_qi

/-- **All-`d`, All-`n` `[CommRing R]` Ocneanu–Markov Second Moment Identity:**
`τ_{d, n}((∑_{i : Fin n} Y_i)²) = (n : R) * ((qDimPoly q d)² - q^{2d - 2}) * qDimPoly q d ^ (n + 1)`. -/
theorem ocneanuRankTrace_centredHeckeSum_sq {q qi : R} (hqi : q * qi = 1) {d : ℕ} (hd : 1 ≤ d)
    (n : ℕ) :
    ocneanuRankTrace R hqi d n
        (centredHeckeSum R q qi d n * centredHeckeSum R q qi d n) =
      (n : R) * ocneanuVarPoly q d * qDimPoly q d ^ (n + 1) := by
  unfold centredHeckeSum
  rw [Finset.sum_mul]
  simp only [Finset.mul_sum, map_sum]
  have hrow : ∀ i : Fin n,
      (∑ j : Fin n,
          ocneanuRankTrace R hqi d n
            (centredHeckeGen R q qi d n i * centredHeckeGen R q qi d n j)) =
        ocneanuVarPoly q d * qDimPoly q d ^ (n + 1) := by
    intro i
    rw [Finset.sum_eq_single i]
    · exact ocneanuRankTrace_centredHeckeGen_sq R hqi hd i
    · intro j _ hji
      exact ocneanuRankTrace_centredHeckeGen_orth R hqi hd hji.symm
    · intro hi
      exact absurd (Finset.mem_univ i) hi
  simp [hrow, mul_assoc]

/-- **Convention-D (`d = 2`) Specialization:** `ocneanuVarPoly q 2 = 1 + q² + q⁴ = qDimPoly q 3`. -/
theorem ocneanuVarPoly_d2_eq_qDimPoly_three (q : R) :
    ocneanuVarPoly q 2 = 1 + q ^ 2 + q ^ 4 ∧ ocneanuVarPoly q 2 = qDimPoly q 3 := by
  have hd2 := (conventionD_d2_parameters R q).1
  have hd3 : qDimPoly q 3 = 1 + q ^ 2 + q ^ 4 := by
    unfold qDimPoly strandWeight
    rw [Fin.sum_univ_three]
    simp
  unfold ocneanuVarPoly
  rw [hd2, hd3]
  exact ⟨by norm_num; ring, by norm_num; ring⟩

end OcneanuHeckeSecondMoment

/-! ## §2. Touchard–Riordan Chord-Diagram Moments & Pair-Partition Fourth-Moment Decomposition -/

section TouchardRiordanCombinatorics

/-- Touchard–Riordan chord-diagram dynamic program `touchardChordPoly s c ∈ ℤ[q]`:
with `s` endpoints remaining and `c` open chords currently crossing the cut, opening a new chord
(`c ↦ c + 1`) carries weight `1` and closing one of the `c` open chords (`c ↦ c - 1`) sums
`q^0 + q^1 + ⋯ + q^{c-1} = qIntGeo c` over the number of open chords crossed. -/
noncomputable def touchardChordPoly : ℕ → ℕ → ℤ[X]
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | s + 1, 0 => touchardChordPoly s 1
  | s + 1, c + 1 => touchardChordPoly s (c + 2) + qIntGeo (c + 1) * touchardChordPoly s c

/-- **Flajolet–Touchard–Riordan Bijection:** the chord-diagram crossing generating polynomial
equals `QGaussianMoments.dyck` for all `(s, c)`, hence `touchardChordPoly n 0 = qGaussMoment n`. -/
theorem touchardChordPoly_eq_dyck : ∀ s c : ℕ, touchardChordPoly s c = dyck s c
  | 0, 0 => rfl
  | 0, _ + 1 => rfl
  | s + 1, 0 => touchardChordPoly_eq_dyck s 1
  | s + 1, c + 1 => by
    simp only [touchardChordPoly, dyck, touchardChordPoly_eq_dyck s (c + 2),
      touchardChordPoly_eq_dyck s c]

theorem touchardMoments_eq_qGaussMoment (n : ℕ) :
    touchardChordPoly n 0 = qGaussMoment n :=
  touchardChordPoly_eq_dyck n 0

/-- Exact eighth Touchard–Riordan `q`-Gaussian moment:
`m_8(q) = 14 + 28q + 28q² + 20q³ + 10q⁴ + 4q⁵ + q⁶` (`14 = C_4` at `q = 0`, `105 = 7!!` at `q = 1`). -/
theorem qGaussMoment_eight :
    qGaussMoment 8 =
      14 + 28 * X + 28 * X ^ 2 + 20 * X ^ 3 + 10 * X ^ 4 + 4 * X ^ 5 + X ^ 6 ∧
    (qGaussMoment 8).eval 0 = 14 ∧
    (qGaussMoment 8).eval 1 = 105 := by
  have h8 : qGaussMoment 8 =
      14 + 28 * X + 28 * X ^ 2 + 20 * X ^ 3 + 10 * X ^ 4 + 4 * X ^ 5 + X ^ 6 := by
    simp [qGaussMoment, dyck, qIntGeo]
    ring
  refine ⟨h8, ?_, ?_⟩ <;> { rw [h8]; norm_num }

/-- Odd double factorial `(2k - 1)!!` (`doubleFac 0 = 1`, `doubleFac (k + 1) = (2k + 1) * doubleFac k`). -/
def oddDoubleFactorial : ℕ → ℤ
  | 0 => 1
  | k + 1 => (2 * (k : ℤ) + 1) * oddDoubleFactorial k

/-- At `q = 1`, the first five even `qGaussMoment`s match `(2k - 1)!!` (`1, 1, 3, 15, 105`). -/
theorem qGaussMoment_eval_one_first_five :
    [(qGaussMoment 0).eval 1, (qGaussMoment 2).eval 1, (qGaussMoment 4).eval 1,
      (qGaussMoment 6).eval 1, (qGaussMoment 8).eval 1] =
    [oddDoubleFactorial 0, oddDoubleFactorial 1, oddDoubleFactorial 2,
      oddDoubleFactorial 3, oddDoubleFactorial 4] := by
  rw [qGaussMoment_zero, qGaussMoment_two, qGaussMoment_four_eval_one,
    qGaussMoment_six_eval_one, qGaussMoment_eight.2.2]
  simp [oddDoubleFactorial]

/-- **Exact `[CommRing R]` Finite-`n` Fourth-Moment Pair-Partition Decomposition:**
For any `[CommRing R]`, ring `A`, `[Algebra R A]`, `R`-linear functional `ω : A →ₗ[R] R`, and
family `X : Fin n → A` whose diagonal 4-tuples evaluate to `m₄`, non-crossing distinct pairs
`(i, i, j, j)` and `(i, j, j, i)` evaluate to `v²`, crossing distinct pairs `(i, j, i, j)`
evaluate to `q_cross * v²`, and odd-multiplicity 4-tuples evaluate to `0`:
`ω((∑_{i : Fin n} X_i) ^ 4) = (n : R) * m₄ + (n : R) * ((n : R) - 1) * ((2 + q_cross) * v²)`. -/
theorem pair_partition_fourth_moment_commRing
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (ω : A →ₗ[R] R) {n : ℕ} (X : Fin n → A) (m₄ v q_cross : R)
    (h_diag : ∀ i : Fin n, ω (X i * X i * X i * X i) = m₄)
    (h_aabb : ∀ i j : Fin n, i ≠ j → ω (X i * X i * X j * X j) = v ^ 2)
    (h_abba : ∀ i j : Fin n, i ≠ j → ω (X i * X j * X j * X i) = v ^ 2)
    (h_abab : ∀ i j : Fin n, i ≠ j → ω (X i * X j * X i * X j) = q_cross * v ^ 2)
    (h_odd : ∀ a b c d : Fin n,
      ¬ (a = b ∧ b = c ∧ c = d) →
      ¬ (a = b ∧ c = d ∧ a ≠ c) →
      ¬ (a = d ∧ b = c ∧ a ≠ b) →
      ¬ (a = c ∧ b = d ∧ a ≠ b) →
      ω (X a * X b * X c * X d) = 0) :
    ω ((∑ i : Fin n, X i) ^ 4) =
      (n : R) * m₄ + (n : R) * ((n : R) - 1) * ((2 + q_cross) * v ^ 2) := by
  have hp4 : (∑ i : Fin n, X i) ^ 4 =
      ∑ a : Fin n, ∑ b : Fin n, ∑ c : Fin n, ∑ d : Fin n, X a * X b * X c * X d := by
    have S2 : (∑ a : Fin n, X a) * (∑ b : Fin n, X b) =
        ∑ a : Fin n, ∑ b : Fin n, X a * X b := by
      rw [Finset.sum_mul]
      exact Finset.sum_congr rfl fun a _ => Finset.mul_sum _ _ _
    have S3 : (∑ a : Fin n, ∑ b : Fin n, X a * X b) * (∑ c : Fin n, X c) =
        ∑ a : Fin n, ∑ b : Fin n, ∑ c : Fin n, X a * X b * X c := by
      rw [Finset.sum_mul]
      refine Finset.sum_congr rfl fun a _ => ?_
      rw [Finset.sum_mul]
      exact Finset.sum_congr rfl fun b _ => Finset.mul_sum _ _ _
    have S4 : (∑ a : Fin n, ∑ b : Fin n, ∑ c : Fin n, X a * X b * X c) * (∑ d : Fin n, X d) =
        ∑ a : Fin n, ∑ b : Fin n, ∑ c : Fin n, ∑ d : Fin n, X a * X b * X c * X d := by
      rw [Finset.sum_mul]
      refine Finset.sum_congr rfl fun a _ => ?_
      rw [Finset.sum_mul]
      refine Finset.sum_congr rfl fun b _ => ?_
      rw [Finset.sum_mul]
      exact Finset.sum_congr rfl fun c _ => Finset.mul_sum _ _ _
    rw [show (∑ i : Fin n, X i) ^ 4 =
      (((∑ i : Fin n, X i) * (∑ i : Fin n, X i)) * (∑ i : Fin n, X i)) * (∑ i : Fin n, X i)
      from by simp [pow_succ]]
    rw [S2, S3, S4]
  rw [hp4]
  simp only [map_sum]
  have hterm : ∀ a b c d : Fin n,
      ω (X a * X b * X c * X d) =
        (if b = a ∧ c = a ∧ d = a then m₄ else 0) +
        (if b = a ∧ d = c ∧ c ≠ a then v ^ 2 else 0) +
        (if d = a ∧ c = b ∧ b ≠ a then v ^ 2 else 0) +
        (if c = a ∧ d = b ∧ b ≠ a then q_cross * v ^ 2 else 0) := by
    intro a b c d
    by_cases h1 : b = a ∧ c = a ∧ d = a
    · rw [if_pos h1]
      rcases h1 with ⟨rfl, rfl, rfl⟩
      simp [h_diag _]
    by_cases h2 : b = a ∧ d = c ∧ c ≠ a
    · rw [if_neg h1, if_pos h2]
      rcases h2 with ⟨rfl, rfl, hdb⟩
      simp [hdb, h_aabb b d hdb.symm]
    by_cases h3 : d = a ∧ c = b ∧ b ≠ a
    · rw [if_neg h1, if_neg h2, if_pos h3]
      rcases h3 with ⟨rfl, rfl, hcd⟩
      simp [hcd, h_abba d c hcd.symm]
    by_cases h4 : c = a ∧ d = b ∧ b ≠ a
    · rw [if_neg h1, if_neg h2, if_neg h3, if_pos h4]
      rcases h4 with ⟨rfl, rfl, hdc⟩
      simp [h_abab c d hdc.symm]
    rw [if_neg h1, if_neg h2, if_neg h3, if_neg h4, add_zero, add_zero, add_zero]
    refine h_odd a b c d ?_ ?_ ?_ ?_
    · rintro ⟨rfl, rfl, rfl⟩; exact h1 ⟨rfl, rfl, rfl⟩
    · rintro ⟨hab, hcd, hac⟩; exact h2 ⟨hab.symm, hcd.symm, hac.symm⟩
    · rintro ⟨had, hbc, hab⟩; exact h3 ⟨had.symm, hbc.symm, hab.symm⟩
    · rintro ⟨hac, hbd, hab⟩; exact h4 ⟨hac.symm, hbd.symm, hab.symm⟩
  simp only [hterm, Finset.sum_add_distrib]
  have h_card_ne : ∀ a : Fin n, ((Finset.univ.filter (fun x : Fin n => x ≠ a)).card : R) =
      (n : R) - 1 := by
    intro a
    have hcard : (Finset.univ.filter (fun x : Fin n => x ≠ a)).card + 1 = n := by
      have := Finset.filter_card_add_filter_neg_card_eq_card (s := Finset.univ) (p := fun x : Fin n => x ≠ a)
      simp only [not_not, Finset.filter_eq', Finset.mem_univ, ↓reduceIte, Finset.card_singleton,
        Finset.card_univ, Fintype.card_fin] at this
      exact this
    have hcast : (((Finset.univ.filter (fun x : Fin n => x ≠ a)).card + 1 : ℕ) : R) = (n : R) :=
      congrArg Nat.cast hcard
    push_cast at hcast
    linear_combination hcast
  have s1 : (∑ a : Fin n, ∑ b : Fin n, ∑ c : Fin n, ∑ d : Fin n,
      if b = a ∧ c = a ∧ d = a then m₄ else 0) = (n : R) * m₄ := by
    have ha : ∀ a : Fin n, (∑ b : Fin n, ∑ c : Fin n, ∑ d : Fin n,
        if b = a ∧ c = a ∧ d = a then m₄ else 0) = m₄ := by
      intro a
      rw [Finset.sum_eq_single a]
      · rw [Finset.sum_eq_single a]
        · simp
        · intro c _ hca; simp [hca]
        · intro h; exact absurd (Finset.mem_univ a) h
      · intro b _ hba; simp [hba]
      · intro h; exact absurd (Finset.mem_univ a) h
    simp [ha]
  have s2 : (∑ a : Fin n, ∑ b : Fin n, ∑ c : Fin n, ∑ d : Fin n,
      if b = a ∧ d = c ∧ c ≠ a then v ^ 2 else 0) = (n : R) * ((n : R) - 1) * v ^ 2 := by
    have ha : ∀ a : Fin n, (∑ b : Fin n, ∑ c : Fin n, ∑ d : Fin n,
        if b = a ∧ d = c ∧ c ≠ a then v ^ 2 else 0) = ((n : R) - 1) * v ^ 2 := by
      intro a
      rw [Finset.sum_eq_single a]
      · simp only [true_and]
        have hc : ∀ c : Fin n, (∑ d : Fin n, if d = c ∧ c ≠ a then v ^ 2 else 0) =
            if c ≠ a then v ^ 2 else 0 := by
          intro c
          rw [Finset.sum_eq_single c]
          · simp
          · intro d _ hdc; simp [hdc]
          · intro h; exact absurd (Finset.mem_univ c) h
        simp_rw [hc]
        rw [← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul, h_card_ne a]
      · intro b _ hba; simp [hba]
      · intro h; exact absurd (Finset.mem_univ a) h
    simp [ha, mul_assoc]
  have s3 : (∑ a : Fin n, ∑ b : Fin n, ∑ c : Fin n, ∑ d : Fin n,
      if d = a ∧ c = b ∧ b ≠ a then v ^ 2 else 0) = (n : R) * ((n : R) - 1) * v ^ 2 := by
    have ha : ∀ a : Fin n, (∑ b : Fin n, ∑ c : Fin n, ∑ d : Fin n,
        if d = a ∧ c = b ∧ b ≠ a then v ^ 2 else 0) = ((n : R) - 1) * v ^ 2 := by
      intro a
      have hb : ∀ b : Fin n, (∑ c : Fin n, ∑ d : Fin n,
          if d = a ∧ c = b ∧ b ≠ a then v ^ 2 else 0) = if b ≠ a then v ^ 2 else 0 := by
        intro b
        rw [Finset.sum_eq_single b]
        · rw [Finset.sum_eq_single a]
          · simp
          · intro d _ hda; simp [hda]
          · intro h; exact absurd (Finset.mem_univ a) h
        · intro c _ hcb; simp [hcb]
        · intro h; exact absurd (Finset.mem_univ b) h
      simp_rw [hb]
      rw [← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul, h_card_ne a]
    simp [ha, mul_assoc]
  have s4 : (∑ a : Fin n, ∑ b : Fin n, ∑ c : Fin n, ∑ d : Fin n,
      if c = a ∧ d = b ∧ b ≠ a then q_cross * v ^ 2 else 0) =
        (n : R) * ((n : R) - 1) * (q_cross * v ^ 2) := by
    have ha : ∀ a : Fin n, (∑ b : Fin n, ∑ c : Fin n, ∑ d : Fin n,
        if c = a ∧ d = b ∧ b ≠ a then q_cross * v ^ 2 else 0) =
          ((n : R) - 1) * (q_cross * v ^ 2) := by
      intro a
      have hb : ∀ b : Fin n, (∑ c : Fin n, ∑ d : Fin n,
          if c = a ∧ d = b ∧ b ≠ a then q_cross * v ^ 2 else 0) =
            if b ≠ a then q_cross * v ^ 2 else 0 := by
        intro b
        rw [Finset.sum_eq_single a]
        · rw [Finset.sum_eq_single b]
          · simp
          · intro d _ hdb; simp [hdb]
          · intro h; exact absurd (Finset.mem_univ b) h
        · intro c _ hca; simp [hca]
        · intro h; exact absurd (Finset.mem_univ a) h
      simp_rw [hb]
      rw [← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul, h_card_ne a]
    simp [ha, mul_assoc]
  rw [s1, s2, s3, s4]
  ring

end TouchardRiordanCombinatorics

/-! ## §3. Chebyshev `[k]_δ` Growth & Level-1 Temperley–Lieb Spectral Split (`[CommRing R]`) -/

section ChebyshevAndLevelOneSpectralSplit

/-- Balanced Chebyshev / Temperley–Lieb quantum integer $[k]_\delta$ over `[CommRing R]`. -/
def chebQInt {R : Type*} [CommRing R] (δ : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | k + 2 => δ * chebQInt δ (k + 1) - chebQInt δ k

private theorem le_chebQInt_aux {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {δ : R} (h2 : 2 ≤ δ) (k : ℕ) :
    (k : R) ≤ chebQInt δ k ∧ chebQInt δ k + 1 ≤ chebQInt δ (k + 1) := by
  induction k with
  | zero => simp [chebQInt]
  | succ m ih =>
    rcases ih with ⟨h1, h2'⟩
    have hm : (0 : R) ≤ m := Nat.cast_nonneg m
    have hpos : 0 ≤ chebQInt δ (m + 1) := by linarith
    refine ⟨by push_cast; linarith, ?_⟩
    change chebQInt δ (m + 1) + 1 ≤ δ * chebQInt δ (m + 1) - chebQInt δ m
    have hmul : 2 * chebQInt δ (m + 1) ≤ δ * chebQInt δ (m + 1) :=
      mul_le_mul_of_nonneg_right h2 hpos
    linarith

/-- **Chebyshev Growth & Non-Vanishing (`le_chebQInt_orderedRing`, `0 ℝ`, `0 [Field]`):**
In any strict ordered commutative ring with $2 \le \delta$ (e.g. $\delta = q + q^{-1}$ at $q > 0$),
$(k : R) \le [k]_\delta$, so $[k]_\delta \ne 0$ for every $k \ge 1$. -/
theorem le_chebQInt_orderedRing {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {δ : R} (h2 : 2 ≤ δ) (k : ℕ) :
    (k : R) ≤ chebQInt δ k :=
  (le_chebQInt_aux h2 k).1

theorem chebQInt_ne_zero_orderedRing {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {δ : R} (h2 : 2 ≤ δ) {k : ℕ} (hk : 1 ≤ k) :
    chebQInt δ k ≠ 0 := by
  have hle := le_chebQInt_orderedRing h2 k
  have hk1 : (1 : R) ≤ k := by exact_mod_cast hk
  intro h0
  linarith

/-- **Level-1 Temperley–Lieb Centred Generator Annihilator (`[CommRing R]`):**
Over **any** `[CommRing R]` and `R`-algebra `A`, if $e^2 = \delta \cdot e$ and
$S_1 = e - \mathrm{algebraMap}\;R\;A\;\varepsilon$, then $(S_1 + \varepsilon)(S_1 - (\delta - \varepsilon)) = 0$
and any `R`-linear trace $\varphi : A \to_R R$ with $\varphi(1) = 1$ and $\varphi(e) = \varepsilon$
satisfies $\varphi(S_1) = 0$ and $\varphi(S_1^2) = \delta \varepsilon - \varepsilon^2$. -/
theorem tl_level_one_quadratic_annihilator {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (e : A) (δ ε : R) (he : e * e = δ • e) :
    let S₁ : A := e - algebraMap R A ε
    (S₁ + algebraMap R A ε) * (S₁ - algebraMap R A (δ - ε)) = 0 := by
  dsimp only
  have h1 : (e - algebraMap R A ε) + algebraMap R A ε = e := sub_add_cancel _ _
  have h2 : (e - algebraMap R A ε) - algebraMap R A (δ - ε) = e - algebraMap R A δ := by
    rw [map_sub]
    abel
  rw [h1, h2, mul_sub, he, Algebra.algebraMap_eq_smul_one, mul_smul_comm, mul_one, sub_self]

theorem tl_level_one_centred_moments {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (φ : A →ₗ[R] R) (h1 : φ 1 = 1) (e : A) (δ ε : R) (he : e * e = δ • e) (hφe : φ e = ε) :
    let S₁ : A := e - algebraMap R A ε
    φ S₁ = 0 ∧ φ (S₁ * S₁) = δ * ε - ε ^ 2 := by
  dsimp only
  have hm1 : φ (e - algebraMap R A ε) = 0 := by
    rw [map_sub, Algebra.algebraMap_eq_smul_one, map_smul, h1, smul_eq_mul, mul_one, hφe, sub_self]
  refine ⟨hm1, ?_⟩
  have hsq :
      (e - algebraMap R A ε) * (e - algebraMap R A ε) =
        (δ - 2 * ε) • e + (ε ^ 2) • (1 : A) := by
    calc (e - algebraMap R A ε) * (e - algebraMap R A ε)
        = e * e - e * algebraMap R A ε - (algebraMap R A ε * e - algebraMap R A ε * algebraMap R A ε) := by
            rw [sub_mul, mul_sub, mul_sub]
      _ = δ • e - ε • e - (ε • e - (ε * ε) • (1 : A)) := by
            rw [he, ← map_mul, Algebra.algebraMap_eq_smul_one ε, Algebra.algebraMap_eq_smul_one (ε * ε),
              smul_mul_assoc, mul_smul_comm, one_mul, mul_one]
      _ = (δ - ε - ε) • e + (ε * ε) • (1 : A) := by
            rw [sub_smul, sub_smul]
            abel
      _ = (δ - 2 * ε) • e + (ε ^ 2) • (1 : A) := by
            congr 2 <;> ring
  rw [hsq, map_add, map_smul, map_smul, hφe, h1, smul_eq_mul, smul_eq_mul]
  ring

end ChebyshevAndLevelOneSpectralSplit

end QOU.Observations.QCltTouchardRiordanMarkovTower
