/-
# Candidate definitions of `E₀⁽ⁿ⁾`, and which of them give the tower factor `1/(1 - ℏ_q²)`

Bean `qou-y3bm`. `qbeta_e0.canonical` multiplies the order-zero energy scale
`E₀⁽⁰⁾ = m_e/(q(q-1))` by `1/(1 - ℏ_q²)`, `ℏ_q = 1 - q⁻¹`. That factor is canonical by
owner ruling (2026-09-03, 2026-09-12, 2026-11-25 card 4), not derived, and no level-`n`
energy `E₀⁽ⁿ⁾` is defined in the corpus. This file does NOT choose a definition. It takes
the candidate readings the corpus offers and, for each precise one, proves whether
`Σₙ E₀⁽ⁿ⁾ = E₀⁽⁰⁾/(1 - ℏ_q²)` follows. Throughout `t = q⁻¹`, so `ℏ_q = 1 - t` and
`E₀⁽⁰⁾/m_e = t²/(1 - t)`.

## Results (sorry-free)

1. **Every jet level of the ruled tower has a negative word coefficient.**
   `levelPoly_coeff_three`: the level-`n` term `ℏ_q^{2n} E₀⁽⁰⁾/m_e = t²(1-t)^{2n-1}`
   (`levelPoly_eval`) has coefficient `-(2n-1)` on `t³`, for every `n ≥ 1`. So no
   grading of a set of words with nonnegative weights has the ruled levels as its
   levels. This extends `E0TowerWords.levelOne_coeff_neg` (#8648) from `n = 1` to all `n`.
2. **The two-label reading of #8648 has its own grading, and it is not the tower's.**
   Label each letter of a one-generator word by one of two channels, each of weight
   `s = t/2`. The words with at least one `b`-label sum to `E₀^tower/m_e`
   (`labelLevels_tsum`). Graded by the number `j` of `b`-labels, level `j` is
   `s^j/(1-s)^{j+1}` (`labelLevel_eq`), a geometric sequence of ratio
   `χ_q = 1/(2q-1)` (`labelLevel_succ`), the corpus's `q`-Lyapunov exponent, not `ℏ_q²`.
   Its bottom level is not `E₀⁽⁰⁾`, and its ratio is not `ℏ_q²`, anywhere in `1 < q ≤ 2`
   (`labelRatio_ne_hbar_sq`, `labelBottom_ne_orderZero`; both reduce to the cubic
   `2q³ - 6q² + 4q - 1`, negative there).
3. **The ruled level object `T(A) = Sym_A(Ω¹)` gives `(1 - ℏ_q²)^{-r}`, `r = rank Ω¹`.**
   If each symmetric degree costs `ℏ_q²` (the weight stated in `prop:jet-tower-convergence`)
   and each basis element of `Symⁿ` carries `E₀⁽⁰⁾`, the tower factor is
   `Σₙ C(n+r-1, r-1) ℏ_q^{2n} = (1 - ℏ_q²)^{-r}` (`symTower_factor`), equal to the ruled
   factor iff `r = 1` (`symTower_eq_ruled_iff`).
   * `A = O(U(1)) = R[z, z⁻¹]` (the fibre of `TowerFibreLaplacian.lean`): `r = 1`, the
     ruled factor (cited rank, standard).
   * `A = O(SU(2))`: `r = 3`, factor `(1 - ℏ_q²)^{-3}` (cited rank, standard).
   * `A = H₂(q) = R[σ]/(σ² - hσ - 1)`, the algebra on which #8608 reads `E₀⁽⁰⁾`: every
     derivation kills `σ` (`derivation_sigma_eq_zero`), because
     `(2σ - h)² = h² + 4 = (q + q⁻¹)²` is a unit (`two_sigma_sub_sq`, `h_sq_add_four`).
     So `Ω¹ = 0`, `r = 0` and the tower is trivial: factor `1`, i.e. order zero.
4. **Prolonging `E₀⁽⁰⁾` alone cannot give the tower.** In the variable `ℏ = ℏ_q`,
   `E₀⁽⁰⁾/m_e = (1-ℏ)²/ℏ` and `E₀^tower/m_e = (1-ℏ)/(ℏ(1+ℏ))` (`orderZero_in_hbar`,
   `tower_in_hbar`); their difference is `(1-ℏ)ℏ/(1+ℏ)` (`tower_sub_orderZero`), nonzero
   for `0 < ℏ < 1`. The jets of one function sum back to that function, so a tower that is
   "the jets of `E₀⁽⁰⁾`" is `E₀⁽⁰⁾`; the extra `1/(1-ℏ²)` must be put in as a level weight.
5. **The decay rate the corpus reports for `Δ⁽ⁿ⁾` gives a different factor.**
   `jet-tower-uniform-delta-max.md` says the measured `Δ⁽ⁿ⁾` decays by `ℏ_q²` per level; with
   the `ℏ_q^{2n}` grading that is `Σ ℏ_q^{4n} = 1/(1 - ℏ_q⁴)` (`quarticTower_factor`), not the
   ruled factor for any `0 < ℏ_q < 1` (`quarticTower_ne_ruled`).

## Scope

Nothing here derives the tower. Items 1, 2, 4 and 5 are negatives for the definitions
named. Item 3 is conditional on two premises that are NOT proved and are stated in the
theorem statements, not assumed silently: the weight `ℏ_q²` per symmetric degree, and the
amplitude `E₀⁽⁰⁾` per basis element. Which algebra `A` the tower of `E₀` lives on is a
modelling choice that belongs to the owner. The ranks of `Ω¹` for `O(U(1))` and `O(SU(2))`
are the standard ones (Ω¹ of a smooth affine group scheme of dimension `d` is free of rank
`d`) and are cited, not proved here. No measured value enters any statement.
-/
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.RingTheory.Derivation.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

namespace QOU.QBeta.E0TowerCandidates

open Polynomial

/-! ## 1. The ruled jet levels are not positive word counts -/

/-- The level-`n` term `t²(1-t)^{2n-1}` of the ruled tower, as a polynomial in `t`. -/
noncomputable def levelPoly (n : ℕ) : ℤ[X] := X ^ 2 * (1 - X) ^ (2 * n - 1)

/-- Coefficients of `(1 - X)^m` in degrees `0` and `1`. -/
theorem one_sub_X_pow_coeff (m : ℕ) :
    ((1 - X : ℤ[X]) ^ m).coeff 0 = 1 ∧ ((1 - X : ℤ[X]) ^ m).coeff 1 = -(m : ℤ) := by
  induction m with
  | zero => simp [coeff_one]
  | succ m ih =>
    obtain ⟨h0, h1⟩ := ih
    have e : (1 - X : ℤ[X]) ^ (m + 1) = (1 - X) ^ m - (1 - X) ^ m * X := by ring
    rw [e]
    refine ⟨?_, ?_⟩
    · simp [coeff_sub, h0]
    · rw [coeff_sub, coeff_mul_X, h1, h0]
      push_cast; ring

/-- **Every ruled jet level `n ≥ 1` has coefficient `-(2n-1)` on `t³`.** -/
theorem levelPoly_coeff_three (n : ℕ) (_hn : 1 ≤ n) :
    (levelPoly n).coeff 3 = -((2 * n - 1 : ℕ) : ℤ) := by
  unfold levelPoly
  rw [show (3 : ℕ) = 1 + 2 from rfl, coeff_X_pow_mul']
  simp only [show 2 ≤ 1 + 2 from by norm_num, if_true, show 1 + 2 - 2 = 1 from rfl]
  exact (one_sub_X_pow_coeff _).2

/-- So the level is not a nonnegative count of words. -/
theorem levelPoly_has_neg_coeff (n : ℕ) (hn : 1 ≤ n) : (levelPoly n).coeff 3 < 0 := by
  rw [levelPoly_coeff_three n hn]
  have : (1 : ℤ) ≤ ((2 * n - 1 : ℕ) : ℤ) := by
    have : 1 ≤ 2 * n - 1 := by omega
    exact_mod_cast this
  linarith

/-- The polynomial is the ruled level: `ℏ_q^{2n} · E₀⁽⁰⁾/m_e = t²(1-t)^{2n-1}` with
`t = 1/q`, `ℏ_q = 1 - t`, `E₀⁽⁰⁾/m_e = 1/(q(q-1)) = t²/(1-t)`. -/
theorem levelPoly_eval {q : ℝ} (hq : 1 < q) (n : ℕ) (hn : 1 ≤ n) :
    (1 - 1 / q) ^ (2 * n) * (1 / (q * (q - 1)))
      = ((levelPoly n).map (Int.castRingHom ℝ)).eval (1 / q) := by
  have hq0 : q ≠ 0 := by positivity
  have hq1 : q - 1 ≠ 0 := sub_ne_zero.mpr (ne_of_gt hq)
  have h1t : 1 - 1 / q ≠ 0 := by
    rw [one_sub_div hq0]; exact div_ne_zero hq1 hq0
  unfold levelPoly
  simp only [Polynomial.map_mul, Polynomial.map_pow, Polynomial.map_sub, Polynomial.map_one,
    Polynomial.map_X, eval_mul, eval_pow, eval_sub, eval_one, eval_X]
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  rw [show 2 * (m + 1) - 1 = 2 * m + 1 by omega, show 2 * (m + 1) = (2 * m + 1) + 1 by ring,
    pow_succ]
  have e : 1 / (q * (q - 1)) = (1 / q) ^ 2 / (1 - 1 / q) := by
    field_simp
  rw [e]
  field_simp

/-! ## 2. The two-label grading -/

/-- Level `j` of the two-label reading: labelled words with exactly `j` letters labelled
`b`, length `n + j`, there are `C(n+j, j)` of them, each of weight `s^{n+j}`. -/
noncomputable def labelLevel (s : ℝ) (j : ℕ) : ℝ := ∑' n : ℕ, ((n + j).choose j : ℝ) * s ^ (n + j)

theorem labelLevel_eq {s : ℝ} (hs0 : 0 ≤ s) (hs1 : s < 1) (j : ℕ) :
    labelLevel s j = s ^ j / (1 - s) ^ (j + 1) := by
  unfold labelLevel
  have hn : ‖s‖ < 1 := by rw [Real.norm_eq_abs, abs_of_nonneg hs0]; exact hs1
  have e : ∀ n : ℕ, ((n + j).choose j : ℝ) * s ^ (n + j) = s ^ j * (((n + j).choose j : ℝ) * s ^ n) := by
    intro n; rw [pow_add]; ring
  rw [tsum_congr e, tsum_mul_left, tsum_choose_mul_geometric_of_norm_lt_one j hn]
  ring

/-- **Successive two-label levels have ratio `s/(1-s)`.** -/
theorem labelLevel_succ {s : ℝ} (hs0 : 0 ≤ s) (hs1 : s < 1) (j : ℕ) :
    labelLevel s (j + 1) = s / (1 - s) * labelLevel s j := by
  have h1 : (1 - s) ≠ 0 := by linarith
  rw [labelLevel_eq hs0 hs1, labelLevel_eq hs0 hs1]
  field_simp
  ring

/-- At `s = t/2 = 1/(2q)` that ratio is `χ_q = 1/(2q-1)`. -/
theorem labelRatio_eq_chi {q : ℝ} (hq : 1 < q) :
    (1 / (2 * q)) / (1 - 1 / (2 * q)) = 1 / (2 * q - 1) := by
  have hq0 : q ≠ 0 := by positivity
  have h2 : 2 * q - 1 ≠ 0 := by linarith
  field_simp

/-- The levels `j ≥ 1` of the two-label grading sum to `s/((1-s)(1-2s))`, for `0 ≤ s < 1/2`. -/
theorem labelLevels_tsum_generic {s : ℝ} (hs0 : 0 ≤ s) (hs2 : 2 * s < 1) :
    ∑' j : ℕ, labelLevel s (j + 1) = s / ((1 - s) * (1 - 2 * s)) := by
  have hs1 : s < 1 := by linarith
  have h1s : 0 < 1 - s := by linarith
  have h12 : 0 < 1 - 2 * s := by linarith
  have hr0 : 0 ≤ s / (1 - s) := div_nonneg hs0 h1s.le
  have hr1 : s / (1 - s) < 1 := by rw [div_lt_one h1s]; linarith
  have e : ∀ j : ℕ, labelLevel s (j + 1) = s / (1 - s) ^ 2 * (s / (1 - s)) ^ j := by
    intro j
    rw [labelLevel_eq hs0 hs1, div_pow]
    field_simp
    ring
  rw [tsum_congr e, tsum_mul_left, tsum_geometric_of_lt_one hr0 hr1]
  have : 1 - s / (1 - s) = (1 - 2 * s) / (1 - s) := by field_simp; ring
  rw [this]
  field_simp

/-- **The levels `j ≥ 1` sum to the tower-summed `E₀/m_e = q/((q-1)(2q-1))`** at `s = 1/(2q)`. -/
theorem labelLevels_tsum {q : ℝ} (hq : 1 < q) :
    ∑' j : ℕ, labelLevel (1 / (2 * q)) (j + 1) = q / ((q - 1) * (2 * q - 1)) := by
  have hq0 : (0 : ℝ) < q := by linarith
  have hs0 : (0 : ℝ) ≤ 1 / (2 * q) := by positivity
  have hs2 : 2 * (1 / (2 * q)) < 1 := by
    rw [show 2 * (1 / (2 * q)) = 1 / q by field_simp, div_lt_one hq0]; exact hq
  rw [labelLevels_tsum_generic hs0 hs2]
  have hq1 : q - 1 ≠ 0 := by linarith
  have h2 : 2 * q - 1 ≠ 0 := by linarith
  have hq0' : q ≠ 0 := ne_of_gt hq0
  field_simp

/-- The cubic behind both mismatches is negative on `1 < q ≤ 2`. -/
theorem cubic_neg {q : ℝ} (hq : 1 < q) (hq2 : q ≤ 2) : 2 * q ^ 3 - 6 * q ^ 2 + 4 * q - 1 < 0 := by
  have : 2 * q * (q - 1) * (q - 2) ≤ 0 := by
    have a : 0 ≤ 2 * q * (q - 1) := by nlinarith
    exact mul_nonpos_of_nonneg_of_nonpos a (by linarith)
  nlinarith

/-- **The two-label ratio is not `ℏ_q²` on `1 < q ≤ 2`.** -/
theorem labelRatio_ne_hbar_sq {q : ℝ} (hq : 1 < q) (hq2 : q ≤ 2) :
    1 / (2 * q - 1) ≠ (1 - 1 / q) ^ 2 := by
  intro h
  have hq0 : q ≠ 0 := by positivity
  have h2 : 2 * q - 1 ≠ 0 := by linarith
  field_simp at h
  have := cubic_neg hq hq2
  nlinarith

/-- **The bottom two-label level (`j = 1`) is not `E₀⁽⁰⁾/m_e` on `1 < q ≤ 2`.** -/
theorem labelBottom_ne_orderZero {q : ℝ} (hq : 1 < q) (hq2 : q ≤ 2) :
    labelLevel (1 / (2 * q)) 1 ≠ 1 / (q * (q - 1)) := by
  have hq0 : (0 : ℝ) < q := by linarith
  have hs0 : (0 : ℝ) ≤ 1 / (2 * q) := by positivity
  have hs1 : 1 / (2 * q) < 1 := by rw [div_lt_one (by positivity)]; linarith
  rw [labelLevel_eq hs0 hs1]
  have hq0' : q ≠ 0 := ne_of_gt hq0
  have hq1 : q - 1 ≠ 0 := by linarith
  have h2 : 2 * q - 1 ≠ 0 := by linarith
  have closed : (1 / (2 * q)) ^ 1 / (1 - 1 / (2 * q)) ^ (1 + 1) = 2 * q / (2 * q - 1) ^ 2 := by
    have h2q : 2 * q ≠ 0 := by positivity
    rw [one_sub_div h2q, pow_one, div_pow]
    field_simp
    ring
  rw [closed]
  intro h
  rw [div_eq_div_iff (pow_ne_zero 2 h2) (mul_ne_zero hq0' hq1)] at h
  have := cubic_neg hq hq2
  nlinarith

/-! ## 3. The tangent-algebra tower `Sym_A(Ω¹)` of rank `r = k + 1` -/

/-- **`Σₙ C(n+k, k) x^n = (1 - x)^{-(k+1)}`**: the tower factor when `Ω¹` has rank `k + 1`,
each symmetric degree costs `x = ℏ_q²`, and each basis element of `Symⁿ` carries `E₀⁽⁰⁾`. -/
theorem symTower_factor (k : ℕ) {x : ℝ} (hx0 : 0 ≤ x) (hx1 : x < 1) :
    ∑' n : ℕ, ((n + k).choose k : ℝ) * x ^ n = 1 / (1 - x) ^ (k + 1) := by
  have hn : ‖x‖ < 1 := by rw [Real.norm_eq_abs, abs_of_nonneg hx0]; exact hx1
  exact tsum_choose_mul_geometric_of_norm_lt_one k hn

/-- **The rank-`(k+1)` factor equals the ruled `1/(1-x)` iff the rank is `1`**, for `0 < x < 1`. -/
theorem symTower_eq_ruled_iff (k : ℕ) {x : ℝ} (hx0 : 0 < x) (hx1 : x < 1) :
    1 / (1 - x) ^ (k + 1) = 1 / (1 - x) ↔ k = 0 := by
  constructor
  · intro h
    by_contra hk
    have hb0 : 0 < 1 - x := by linarith
    have hb1 : 1 - x < 1 := by linarith
    have hlt : (1 - x) ^ (k + 1) < (1 - x) ^ 1 :=
      pow_lt_pow_right_of_lt_one₀ hb0 hb1 (by omega)
    rw [pow_one] at hlt
    have : 1 / (1 - x) < 1 / (1 - x) ^ (k + 1) :=
      one_div_lt_one_div_of_lt (by positivity) hlt
    linarith
  · rintro rfl; simp

/-- In `H₂(q)`: from `σ² = hσ + 1`, `(2σ - h)² = h² + 4`. -/
theorem two_sigma_sub_sq {A : Type*} [CommRing A] (σ h : A) (hσ : σ * σ = h * σ + 1) :
    (2 * σ - h) ^ 2 = h ^ 2 + 4 := by
  have : (2 * σ - h) ^ 2 = 4 * (σ * σ) - 4 * h * σ + h ^ 2 := by ring
  rw [this, hσ]; ring

/-- With `h = q - q⁻¹`, `h² + 4 = (q + q⁻¹)²`, nonzero for real `q > 0`. -/
theorem h_sq_add_four {K : Type*} [Field K] (q : K) (hq : q ≠ 0) :
    (q - q⁻¹) ^ 2 + 4 = (q + q⁻¹) ^ 2 := by
  field_simp; ring

/-- **Every derivation of the commutative Hecke algebra `H₂` kills `σ`** when `h² + 4` is a
unit. Hence `Ω¹_{H₂/R} = 0` (`H₂` is generated by `σ`), `Sym(Ω¹) = H₂`, and the
tangent-algebra tower of `H₂` is trivial. -/
theorem derivation_sigma_eq_zero {R A M : Type*} [CommRing R] [CommRing A] [Algebra R A]
    [AddCommGroup M] [Module A M] [Module R M] [IsScalarTower R A M]
    (D : Derivation R A M) (σ : A) (h : R)
    (hσ : σ * σ = algebraMap R A h * σ + 1) (hu : IsUnit (algebraMap R A h ^ 2 + 4)) :
    D σ = 0 := by
  set hA := algebraMap R A h
  have hD : (2 * σ - hA) • D σ = 0 := by
    have e1 : D (σ * σ) = D (hA * σ + 1) := by rw [hσ]
    rw [Derivation.leibniz, map_add, Derivation.map_one_eq_zero, add_zero,
      Derivation.leibniz, Derivation.map_algebraMap, smul_zero, add_zero] at e1
    have : (2 * σ - hA) • D σ = σ • D σ + σ • D σ - hA • D σ := by
      rw [sub_smul, two_mul, add_smul]
    rw [this, e1]; abel
  have hsq : (hA ^ 2 + 4) • D σ = 0 := by
    rw [← two_sigma_sub_sq σ hA hσ, pow_two, mul_smul, hD, smul_zero]
  obtain ⟨u, hu'⟩ := hu
  have : D σ = (↑u⁻¹ : A) • ((hA ^ 2 + 4) • D σ) := by
    rw [← hu', smul_smul, Units.inv_mul, one_smul]
  rw [this, hsq, smul_zero]

/-! ## 4. Order zero and the tower in the variable `ℏ` -/

theorem orderZero_in_hbar {q : ℝ} (hq : 1 < q) :
    1 / (q * (q - 1)) = (1 - (1 - 1 / q)) ^ 2 / (1 - 1 / q) := by
  have hq0 : q ≠ 0 := by positivity
  have hq1 : q - 1 ≠ 0 := by linarith
  field_simp; ring

theorem tower_in_hbar {q : ℝ} (hq : 1 < q) :
    1 / (q * (q - 1)) / (1 - (1 - 1 / q) ^ 2)
      = (1 - (1 - 1 / q)) / ((1 - 1 / q) * (1 + (1 - 1 / q))) := by
  have hq0 : q ≠ 0 := by positivity
  have hq1 : q - 1 ≠ 0 := by linarith
  have h2 : 2 * q - 1 ≠ 0 := by linarith
  have e : 1 - (1 - 1 / q) ^ 2 = (2 * q - 1) / q ^ 2 := by field_simp; ring
  have e2 : 1 + (1 - 1 / q) = (2 * q - 1) / q := by field_simp; ring
  rw [e, e2]
  field_simp
  ring

/-- **Tower minus order zero is `ℏ(1-ℏ)/(1+ℏ)`**, as a rational identity in `ℏ`. -/
theorem tower_sub_orderZero (ℏ : ℝ) (h0 : 0 < ℏ) (h1 : ℏ < 1) :
    (1 - ℏ) ^ 2 / ℏ / (1 - ℏ ^ 2) - (1 - ℏ) ^ 2 / ℏ = ℏ * (1 - ℏ) / (1 + ℏ) := by
  have a : ℏ ≠ 0 := ne_of_gt h0
  have b : 1 + ℏ ≠ 0 := by linarith
  have c : 1 - ℏ ^ 2 ≠ 0 := by nlinarith
  field_simp
  ring

theorem tower_sub_orderZero_pos (ℏ : ℝ) (h0 : 0 < ℏ) (h1 : ℏ < 1) :
    0 < ℏ * (1 - ℏ) / (1 + ℏ) := by
  apply div_pos (mul_pos h0 (by linarith)) (by linarith)

/-! ## 5. The reported `ℏ_q²` decay of `Δ⁽ⁿ⁾` -/

theorem quarticTower_factor {x : ℝ} (hx0 : 0 ≤ x) (hx1 : x < 1) :
    ∑' n : ℕ, x ^ (2 * n) * x ^ (2 * n) = 1 / (1 - x ^ 4) := by
  have e : ∀ n : ℕ, x ^ (2 * n) * x ^ (2 * n) = (x ^ 4) ^ n := by
    intro n; rw [← pow_add, ← pow_mul]; ring_nf
  have h40 : 0 ≤ x ^ 4 := by positivity
  have h41 : x ^ 4 < 1 := by
    calc x ^ 4 < 1 ^ 4 := by
          exact pow_lt_pow_left₀ hx1 hx0 (by norm_num)
      _ = 1 := one_pow 4
  rw [tsum_congr e, tsum_geometric_of_lt_one h40 h41, one_div]

/-- `1/(1 - ℏ⁴) ≠ 1/(1 - ℏ²)` for `0 < ℏ < 1`. -/
theorem quarticTower_ne_ruled {x : ℝ} (hx0 : 0 < x) (hx1 : x < 1) :
    1 / (1 - x ^ 4) ≠ 1 / (1 - x ^ 2) := by
  intro h
  have hx2 : x ^ 2 < 1 := by nlinarith
  have a : 0 < 1 - x ^ 4 := by
    have : x ^ 4 = x ^ 2 * x ^ 2 := by ring
    nlinarith [pow_pos hx0 2]
  have b : 0 < 1 - x ^ 2 := by nlinarith
  rw [div_eq_div_iff a.ne' b.ne'] at h
  nlinarith [pow_pos hx0 2, pow_pos hx0 4]

end QOU.QBeta.E0TowerCandidates
