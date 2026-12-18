/-
# Candidate definitions of `E₀⁽ⁿ⁾`, and which of them give the tower factor `1/(1 - ℏ_q²)`

Bean `qou-y3bm`. `qbeta_e0.canonical` multiplies the order-zero energy scale
`E₀⁽⁰⁾ = m_e/(q(q-1))` by `1/(1 - ℏ_q²)`, `ℏ_q = 1 - q⁻¹`. That factor is canonical by
owner ruling (2026-09-03, 2026-09-12, 2026-11-25 card 4), not derived, and no level-`n`
energy `E₀⁽ⁿ⁾` is defined in the corpus. This file does NOT choose a definition. It takes
the candidate readings the corpus offers and, for each precise one, proves whether
`Σₙ E₀⁽ⁿ⁾ = E₀⁽⁰⁾/(1 - ℏ_q²)` follows. Throughout `t = q⁻¹`, so `ℏ_q = 1 - t` and
`E₀⁽⁰⁾/m_e = t²/(1 - t)`.

## Ring-first form (2026-12-11)

Everything here is stated over a commutative ring `R` (inequalities over an ordered commutative
ring), with every quotient written through an explicit inverse given as a hypothesis:
`q·t = 1`, `w·(1 - t) = 1`, `v·(1 - s) = 1`, and so on. The only analytic step, the sum
`Σₙ C(n+k, k) xⁿ = (1 - x)^{-(k+1)}` at a real `0 ≤ x < 1`, is the one theorem of
`QOU.Transcendental.Nuclear.E0TowerGeometricSeries`; here it is the formal identity
`(1 - X)^{k+1} · Σₙ C(n+k, k) Xⁿ = 1` (`symTower_formal`). The two-label levels, the level
ratio and the level sum are stated by their closed forms, and the real sums that produce them
are that series at `k = j` and `k = 0`.

## Results (sorry-free)

1. **Every jet level of the ruled tower has a negative word coefficient.**
   `levelPoly_coeff_three`: the level-`n` term `ℏ_q^{2n} E₀⁽⁰⁾/m_e = t²(1-t)^{2n-1}`
   (`levelPoly_eval`) has coefficient `-(2n-1)` on `t³`, for every `n ≥ 1`. So no
   grading of a set of words with nonnegative weights has the ruled levels as its
   levels. This extends `E0TowerWords.levelOne_coeff_neg` (#8648) from `n = 1` to all `n`.
2. **The two-label reading of #8648 has its own grading, and it is not the tower's.**
   Label each letter of a one-generator word by one of two channels, each of weight
   `s = t/2`. The words with at least one `b`-label sum to `E₀^tower/m_e`
   (`labelLevels_sum_closed`, `labelLevels_at_q`). Graded by the number `j` of `b`-labels, level `j` is
   `s^j/(1-s)^{j+1}` (`labelLevelClosed`), a geometric sequence of ratio
   `χ_q = 1/(2q-1)` (`labelLevelClosed_succ`, `labelRatio_eq_chi`), the corpus's `q`-Lyapunov exponent, not `ℏ_q²`.
   Its bottom level is not `E₀⁽⁰⁾`, and its ratio is not `ℏ_q²`, anywhere in `1 < q ≤ 2`
   (`labelRatio_ne_hbar_sq`, `labelBottom_ne_orderZero`; both reduce to the cubic
   `2q³ - 6q² + 4q - 1`, negative there).
3. **The ruled level object `T(A) = Sym_A(Ω¹)` gives `(1 - ℏ_q²)^{-r}`, `r = rank Ω¹`.**
   If each symmetric degree costs `ℏ_q²` (the weight stated in `prop:jet-tower-convergence`)
   and each basis element of `Symⁿ` carries `E₀⁽⁰⁾`, the tower factor is
   `Σₙ C(n+r-1, r-1) ℏ_q^{2n} = (1 - ℏ_q²)^{-r}` (`symTower_formal`), equal to the ruled
   factor iff `r = 1` (`symTower_eq_ruled_iff`).
   * `A = O(U(1)) = R[z, z⁻¹]` (the fibre of `TowerFibreLaplacian.lean`): `r = 1`, the
     ruled factor (cited rank, standard).
   * `A = O(SU(2))`: `r = 3`, factor `(1 - ℏ_q²)^{-3}` (cited rank, standard).
   * `A = H₂(q) = R[σ]/(σ² - hσ - 1)`, the algebra on which #8608 reads `E₀⁽⁰⁾`: every
     derivation into any `H₂`-module kills `σ` (`derivation_sigma_eq_zero`, with the module laws
     it uses stated as hypotheses on an action), because
     `(2σ - h)² = h² + 4 = (q + q⁻¹)²` is a unit (`two_sigma_sub_sq`, `h_sq_add_four`).
     So `Ω¹ = 0`, `r = 0` and the tower is trivial: factor `1`, i.e. order zero.
4. **Prolonging `E₀⁽⁰⁾` alone cannot give the tower.** In the variable `ℏ = ℏ_q`,
   `E₀⁽⁰⁾/m_e = (1-ℏ)²/ℏ` and `E₀^tower/m_e = (1-ℏ)/(ℏ(1+ℏ))` (`orderZero_in_hbar`,
   `tower_in_hbar`); their difference is `(1-ℏ)ℏ/(1+ℏ)` (`tower_sub_orderZero`), nonzero
   for `0 < ℏ < 1`. The jets of one function sum back to that function, so a tower that is
   "the jets of `E₀⁽⁰⁾`" is `E₀⁽⁰⁾`; the extra `1/(1-ℏ²)` must be put in as a level weight.
5. **The decay rate the corpus reports for `Δ⁽ⁿ⁾` gives a different factor.**
   `jet-tower-uniform-delta-max.md` says the measured `Δ⁽ⁿ⁾` decays by `ℏ_q²` per level; with
   the `ℏ_q^{2n}` grading that is `Σ ℏ_q^{4n} = 1/(1 - ℏ_q⁴)` (the geometric series at `ℏ_q⁴`), not
   the ruled factor for any `0 < ℏ_q < 1` (`quarticTower_ne_ruled`).

## Scope

Nothing here derives the tower. Items 1, 2, 4 and 5 are negatives for the definitions
named. Item 3 is conditional on two premises that are NOT proved and are stated in the
theorem statements, not assumed silently: the weight `ℏ_q²` per symmetric degree, and the
amplitude `E₀⁽⁰⁾` per basis element. Which algebra `A` the tower of `E₀` lives on is a
modelling choice that belongs to the owner. The ranks of `Ω¹` for `O(U(1))` and `O(SU(2))`
are the standard ones (Ω¹ of a smooth affine group scheme of dimension `d` is free of rank
`d`) and are cited, not proved here. No measured value enters any statement.
-/
import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.RingTheory.PowerSeries.WellKnown
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

set_option autoImplicit false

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

/-- The polynomial is the ruled level: `ℏ_q^{2n} · E₀⁽⁰⁾/m_e = t²(1-t)^{2n-1}` with `t = q⁻¹`,
`ℏ_q = 1 - t` and `E₀⁽⁰⁾/m_e = t²/(1-t)`, the inverse of `1 - t` written `w`. -/
theorem levelPoly_eval {R : Type*} [CommRing R] {t w : R} (hw : w * (1 - t) = 1) (n : ℕ)
    (hn : 1 ≤ n) :
    (1 - t) ^ (2 * n) * (t ^ 2 * w) = ((levelPoly n).map (Int.castRingHom R)).eval t := by
  unfold levelPoly
  simp only [Polynomial.map_mul, Polynomial.map_pow, Polynomial.map_sub, Polynomial.map_one,
    Polynomial.map_X, eval_mul, eval_pow, eval_sub, eval_one, eval_X]
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  rw [show 2 * (m + 1) - 1 = 2 * m + 1 by omega, show 2 * (m + 1) = (2 * m + 1) + 1 by ring,
    pow_succ]
  generalize (1 - t) ^ (2 * m + 1) = u
  linear_combination (t ^ 2 * u) * hw

/-! ## 2. The two-label grading -/

section Labels

variable {R : Type*} [CommRing R]

/-- Level `j` of the two-label reading, in closed form: `s^j/(1-s)^{j+1}`, with `v` the inverse
of `1 - s`. (The real sum `Σₙ C(n+j, j) s^{n+j}` of the `C(n+j, j)` labelled words of length
`n + j`, each of weight `s^{n+j}`, is `s^j` times the series of
`E0TowerGeometricSeries` at `k = j`.) -/
def labelLevelClosed (s v : R) (j : ℕ) : R := s ^ j * v ^ (j + 1)

/-- **Successive two-label levels have ratio `s/(1-s)`.** -/
theorem labelLevelClosed_succ (s v : R) (j : ℕ) :
    labelLevelClosed s v (j + 1) = s * v * labelLevelClosed s v j := by
  unfold labelLevelClosed; ring

/-- At `s = 1/(2q)` that ratio is `χ_q = 1/(2q-1)`. -/
theorem labelRatio_eq_chi {q s v c : R} (hs : s * (2 * q) = 1) (hv : v * (1 - s) = 1)
    (hc : c * (2 * q - 1) = 1) : s * v = c := by
  linear_combination (-s * v) * hc + c * hv + c * v * hs

/-- The levels `j ≥ 1` sum to `s/((1-s)(1-2s))`: with `g` the inverse of `1 - s/(1-s)` (the
geometric sum of the ratio) and `z` that of `1 - 2s`, `(s v²)·g = s v z`. -/
theorem labelLevels_sum_closed {s v g z : R} (hv : v * (1 - s) = 1)
    (hg : g * (1 - s * v) = 1) (hz : z * (1 - 2 * s) = 1) :
    labelLevelClosed s v 1 * g = s * v * z := by
  unfold labelLevelClosed
  linear_combination s * v * (-(g * v) * hz + z * hg + z * g * hv)

/-- **At `s = 1/(2q)` the levels `j ≥ 1` sum to `q/((q-1)(2q-1))`, the tower-summed `E₀/m_e`.** -/
theorem labelLevels_at_q {q s v z c e : R} (hs : s * (2 * q) = 1) (hv : v * (1 - s) = 1)
    (hz : z * (1 - 2 * s) = 1) (hc : c * (2 * q - 1) = 1) (he : e * (q - 1) = 1) :
    s * v * z = q * e * c := by
  have h1 : s * v = c := labelRatio_eq_chi hs hv hc
  have h2 : z = q * e := by linear_combination (-z) * he + e * z * hs + e * q * hz
  rw [h1, h2]; ring

end Labels

section LabelOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The cubic behind both mismatches is negative on `1 < q ≤ 2`. -/
theorem cubic_neg {q : R} (hq : 1 < q) (hq2 : q ≤ 2) : 2 * q ^ 3 - 6 * q ^ 2 + 4 * q - 1 < 0 := by
  have : 2 * q * (q - 1) * (q - 2) ≤ 0 := by
    have a : 0 ≤ 2 * q * (q - 1) := by nlinarith
    exact mul_nonpos_of_nonneg_of_nonpos a (by linarith)
  nlinarith

/-- **The two-label ratio `χ_q = 1/(2q-1)` is not `ℏ_q² = (1 - q⁻¹)²` on `1 < q ≤ 2`.** -/
theorem labelRatio_ne_hbar_sq {q t c : R} (hq : 1 < q) (hq2 : q ≤ 2) (ht : q * t = 1)
    (hc : c * (2 * q - 1) = 1) : c ≠ (1 - t) ^ 2 := by
  intro h
  have e : 2 * q ^ 3 - 6 * q ^ 2 + 4 * q - 1 = 0 := by
    linear_combination (2 * q - 1) * (2 * q - 1 - q * t) * ht - q ^ 2 * (2 * q - 1) * h + q ^ 2 * hc
  have := cubic_neg hq hq2
  linarith

/-- **The bottom two-label level (`j = 1`) is not `E₀⁽⁰⁾/m_e = t²/(1-t)` on `1 < q ≤ 2`.** -/
theorem labelBottom_ne_orderZero {q s v t w : R} (hq : 1 < q) (hq2 : q ≤ 2)
    (hs : s * (2 * q) = 1) (hv : v * (1 - s) = 1) (ht : q * t = 1) (hw : w * (1 - t) = 1) :
    labelLevelClosed s v 1 ≠ t ^ 2 * w := by
  unfold labelLevelClosed
  intro h
  have hv' : v * (2 * q - 1) = 2 * q := by linear_combination (2 * q) * hv + v * hs
  have hw' : w * (q - 1) = q := by linear_combination q * hw + w * ht
  have e : 2 * q ^ 3 - 6 * q ^ 2 + 4 * q - 1 = 0 := by
    linear_combination (q * (q - 1) * (2 * q - 1) ^ 2) * h - (2 * q ^ 2 * (q - 1)) * hs
      - (s * q * (q - 1) * (4 * q + (v * (2 * q - 1) - 2 * q))) * hv'
      + ((2 * q - 1) ^ 2 * (2 + (q * t - 1))) * ht + (t ^ 2 * q * (2 * q - 1) ^ 2) * hw'
  have := cubic_neg hq hq2
  linarith

end LabelOrder

/-! ## 3. The tangent-algebra tower `Sym_A(Ω¹)` of rank `r = k + 1` -/

/-- **`(1 - X)^{k+1} · Σₙ C(n+k, k) Xⁿ = 1`** in `R⟦X⟧`: the tower factor when `Ω¹` has rank
`k + 1`, each symmetric degree costs `X = ℏ_q²`, and each basis element of `Symⁿ` carries
`E₀⁽⁰⁾`. Its value at a real `0 ≤ x < 1` is `E0TowerGeometricSeries`. -/
theorem symTower_formal (R : Type*) [CommRing R] (k : ℕ) :
    (1 - PowerSeries.X : PowerSeries R) ^ (k + 1) *
      PowerSeries.mk (fun n => ((n + k).choose k : R)) = 1 := by
  have h := (PowerSeries.invOneSubPow R (k + 1)).inv_val
  rw [PowerSeries.invOneSubPow_inv_eq_one_sub_pow,
    PowerSeries.invOneSubPow_val_succ_eq_mk_add_choose] at h
  simpa [add_comm] using h

/-- **The rank-`(k+1)` factor `a = (1-x)^{-(k+1)}` equals the ruled `b = (1-x)^{-1}` iff the rank
is `1`**, for `y = 1 - x` with `0 < y < 1`. -/
theorem symTower_eq_ruled_iff {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (k : ℕ) {y a b : R} (hy0 : 0 < y) (hy1 : y < 1) (ha : a * y ^ (k + 1) = 1)
    (hb : b * y = 1) : a = b ↔ k = 0 := by
  constructor
  · intro hab
    by_contra hk
    subst hab
    have hlt : y ^ k < 1 := pow_lt_one₀ hy0.le hy1 hk
    have hlt' : y ^ (k + 1) < y := by
      rw [pow_succ]; nlinarith
    have ha0 : 0 < a := by
      by_contra hneg; push_neg at hneg; nlinarith
    have : a * (y - y ^ (k + 1)) = 0 := by linear_combination hb - ha
    nlinarith [mul_pos ha0 (sub_pos.mpr hlt')]
  · rintro rfl
    rw [zero_add, pow_one] at ha
    linear_combination (-a) * hb + b * ha

/-- In `H₂(q)`: from `σ² = hσ + 1`, `(2σ - h)² = h² + 4`. -/
theorem two_sigma_sub_sq {A : Type*} [CommRing A] (σ h : A) (hσ : σ * σ = h * σ + 1) :
    (2 * σ - h) ^ 2 = h ^ 2 + 4 := by
  have : (2 * σ - h) ^ 2 = 4 * (σ * σ) - 4 * h * σ + h ^ 2 := by ring
  rw [this, hσ]; ring

/-- With `h = q - q⁻¹`, `h² + 4 = (q + q⁻¹)²`; `qi` is the inverse of `q`. -/
theorem h_sq_add_four {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) :
    (q - qi) ^ 2 + 4 = (q + qi) ^ 2 := by
  linear_combination (-4) * hq

/-- **Every derivation of the commutative Hecke algebra `H₂` kills `σ`** when `h² + 4` is a
unit. The derivation is an additive map `D : A → M` with the Leibniz rule and `D(R) = 0`, into
an additive group with an action of `A` satisfying the module laws used (stated as hypotheses).
Hence `Ω¹_{H₂/R} = 0` (`H₂` is generated by `σ`), `Sym(Ω¹) = H₂`, and the tangent-algebra
tower of `H₂` is trivial. -/
theorem derivation_sigma_eq_zero {R A M : Type*} [CommRing R] [CommRing A] [Algebra R A]
    [AddCommGroup M] [SMul A M]
    (hadd : ∀ (a b : A) (m : M), (a + b) • m = a • m + b • m)
    (hsub : ∀ (a b : A) (m : M), (a - b) • m = a • m - b • m)
    (hmul : ∀ (a b : A) (m : M), (a * b) • m = a • b • m)
    (hone : ∀ m : M, (1 : A) • m = m) (hzero : ∀ a : A, a • (0 : M) = 0)
    (D : A →+ M) (hleib : ∀ a b : A, D (a * b) = a • D b + b • D a)
    (halg : ∀ r : R, D (algebraMap R A r) = 0)
    (σ : A) (h : R) (hσ : σ * σ = algebraMap R A h * σ + 1)
    (hu : IsUnit (algebraMap R A h ^ 2 + 4)) :
    D σ = 0 := by
  set hA := algebraMap R A h
  have hD1 : D 1 = 0 := by simpa using halg 1
  have e1 : σ • D σ + σ • D σ = hA • D σ := by
    have := congrArg D hσ
    rw [hleib, map_add, hleib, halg, hzero, add_zero, hD1, add_zero] at this
    exact this
  have hD : (2 * σ - hA) • D σ = 0 := by
    rw [hsub, two_mul, hadd, e1, sub_self]
  have hsq : (hA ^ 2 + 4) • D σ = 0 := by
    rw [← two_sigma_sub_sq σ hA hσ, pow_two, hmul, hD, hzero]
  obtain ⟨u, hu'⟩ := hu
  have : D σ = (↑u⁻¹ : A) • ((hA ^ 2 + 4) • D σ) := by
    rw [← hu', ← hmul, Units.inv_mul, hone]
  rw [this, hsq, hzero]

/-! ## 4. Order zero and the tower in the variable `ℏ` -/

section Hbar

variable {R : Type*} [CommRing R]

/-- `E₀⁽⁰⁾/m_e = 1/(q(q-1))` is `(1-ℏ)²/ℏ` in `ℏ = 1 - t`: with `q t = 1`, `e(q-1) = 1` and
`a ℏ = 1`, `t e = t² a`. -/
theorem orderZero_in_hbar {q t e a : R} (ht : q * t = 1) (he : e * (q - 1) = 1)
    (ha : a * (1 - t) = 1) : t * e = (1 - (1 - t)) ^ 2 * a := by
  linear_combination (-t * e) * ha - a * t * e * ht + a * t ^ 2 * he

/-- The tower in `ℏ`: `E₀⁽⁰⁾/(1-ℏ²) = (1-ℏ)/(ℏ(1+ℏ))`; with `aℏ = 1`, `b(1-ℏ²) = 1`,
`c(1+ℏ) = 1`. -/
theorem tower_in_hbar {ℏ a b c : R} (ha : a * ℏ = 1) (hb : b * (1 - ℏ ^ 2) = 1)
    (hc : c * (1 + ℏ) = 1) : (1 - ℏ) ^ 2 * a * b = (1 - ℏ) * a * c := by
  have _ := ha
  linear_combination (1 - ℏ) * a * (-(1 - ℏ) * b * hc + c * hb)

/-- **Tower minus order zero is `ℏ(1-ℏ)/(1+ℏ)`**, as a ring identity in `ℏ`. -/
theorem tower_sub_orderZero {ℏ a b c : R} (ha : a * ℏ = 1) (hb : b * (1 - ℏ ^ 2) = 1)
    (hc : c * (1 + ℏ) = 1) : (1 - ℏ) ^ 2 * a * b - (1 - ℏ) ^ 2 * a = ℏ * (1 - ℏ) * c := by
  linear_combination ((1 - ℏ) ^ 2 * b * ℏ) * ha + ((1 - ℏ) ^ 2 * a) * hb
    + ℏ * (1 - ℏ) * (-(1 - ℏ) * b * hc + c * hb)

theorem tower_sub_orderZero_pos [LinearOrder R] [IsStrictOrderedRing R] {ℏ c : R}
    (h0 : 0 < ℏ) (h1 : ℏ < 1) (hc : c * (1 + ℏ) = 1) : 0 < ℏ * (1 - ℏ) * c := by
  have hc0 : 0 < c := by
    by_contra hneg; push_neg at hneg; nlinarith
  exact mul_pos (mul_pos h0 (by linarith)) hc0

end Hbar

/-! ## 5. The reported `ℏ_q²` decay of `Δ⁽ⁿ⁾`

The `ℏ_q^{4n}` levels sum to `1/(1 - ℏ_q⁴)` (the series of `E0TowerGeometricSeries` at `k = 0`,
`x = ℏ_q⁴`); that factor is not the ruled one. -/

/-- `1/(1 - x⁴) ≠ 1/(1 - x²)` for `0 < x < 1`: inverses `a`, `b` of `1 - x⁴`, `1 - x²` differ. -/
theorem quarticTower_ne_ruled {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {x a b : R} (hx0 : 0 < x) (hx1 : x < 1) (ha : a * (1 - x ^ 4) = 1)
    (hb : b * (1 - x ^ 2) = 1) : a ≠ b := by
  intro hab
  subst hab
  have hx2 : x ^ 2 < 1 := by nlinarith
  have h0 : 0 < 1 - x ^ 2 := by linarith
  have ha0 : 0 < a := by
    by_contra hneg; push_neg at hneg; nlinarith
  have hpos : 0 < x ^ 2 - x ^ 4 := by
    have : x ^ 4 = x ^ 2 * x ^ 2 := by ring
    nlinarith [pow_pos hx0 2]
  have : a * (x ^ 2 - x ^ 4) = 0 := by linear_combination ha - hb
  nlinarith [mul_pos ha0 hpos]

end QOU.QBeta.E0TowerCandidates
