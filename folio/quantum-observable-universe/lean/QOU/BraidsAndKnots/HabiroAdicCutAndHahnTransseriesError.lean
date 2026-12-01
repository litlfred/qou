/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.RingTheory.HahnSeries.Multiplication
import QOU.Observations.HahnOmegaOrder
import QOU.Core.QuantaleCut
import QCalculus.BraidKnot.QuantumDilogarithm
import QCalculus.HabiroDoubleTwist
import QCalculus.HabiroOhtsukiExpansion

/-!
# Habiro `AdicCut` Twist-Knot Tower, Formal `[CommRing]` Rogers Pentagon, & `HahnSeries` Error Valuation (`qou-dk7p`, `qou-gfsr`, `qou-tr5s`)

Constructive `[CommRing R]` / `HahnSeries Γ R` formalization for Beans `qou-dk7p`, `qou-gfsr`, and
`qou-tr5s` (`0 sorry`, `0` custom axioms, `0 [Field]`, `0 field_simp`, `0 ℝ/ℂ`, `0 [Coev]`):

1. **§1 Habiro `AdicCut` & Ohtsuki `h`-Adic `AdicCut` for Dilogarithms & Double-Twist Knots (`qou-dk7p`, `qou-gfsr`, `0 Coev`):**
   - `habiroDilogAdicCut`: packages `QOU.BraidKnot.habiroDilogStage q a` as an `AdicCut R` over
     `habiroIdeal q` (`((q; q)_N)`), proving `LocatedAt (fun _ => True)` with `0 [Coev]`.
   - `habiroPolyAdicCut` & `ohtsukiPolyAdicCut`: equips any polynomial coefficient thread `a : ℕ → R[X]`
     with an `AdicCut R[X]` over `habiroIdeal X` (`I_N = ((X; X)_N)`) and Ohtsuki `hLevel R` (`(h^N)`),
     proving stage-reduction agreement with `HabiroSeries.series (fun n => ofPoly (a n))` and free
     locatedness `LocatedAt (fun _ => True)` (`0 [Coev]`)!
   - `fiveTwo` (`K_2 = doubleTwistPos 0 1` in `Habiro R`): proves its exact Ohtsuki `q = 1 + h`
     mod-`h²` expansion `ohtsukiLevel 2 fiveTwo = 1` (every knot invariant has trivial-connection
     leading Ohtsuki term `1 + O(h²)`, matching Habiro–Ohtsuki!).

2. **§2 Denominator-Cleared `[CommRing R]` Rogers Pentagon Algebra (`qou-gfsr`):**
   - `rogersAlphaNum`, `rogersBetaNum`, `rogersDen`: proves symmetry `rogersAlphaNum u v = rogersBetaNum v u`,
     diagonal coincidence, vanishing at `(0, 0)`, and the exact `[CommRing R]` complement identity
     `(rogersDen u v - rogersAlphaNum u v) * (rogersDen u v - rogersBetaNum u v) = (1 - u) * (1 - v)`
     with zero division or real completion.

3. **§3 Formal `HahnSeries Γ R` Truncation Error Valuation & `4₁` Period-4 Borelian Phase Oscillation (`qou-tr5s`):**
   - `hahnTruncLt f M`: restricts `f : HahnSeries Γ R` to exponents `< M` over **any**
     `[AddCommGroup Γ] [LinearOrder Γ]` and `[CommRing R]`, proving
     `f = hahnTruncLt f M + hahnRemGe f M` and the exact non-archimedean error bound
     `(M : WithTop Γ) ≤ (f - hahnTruncLt f M).orderTop` (no `ε`-`δ` analysis!).
   - `QSqrtNeg3`: constructive `ℚ[√-3]` ring `(a, b) ↦ a + b √-3` (`(√-3)² = -3`), proving the
     `qou-tr5s` Stage-3 `4₁` conjugate-saddle Borelian rotation law:
     `(72 √-3)^{2m} = (-15552)^m · 1` (purely rational with alternating sign `(-1)^m`) and
     `(72 √-3)^{2m+1} = (-15552)^m · (72 √-3)` (purely imaginary `√-3` with alternating sign `(-1)^m`),
     yielding exact period-`4` real/imaginary phase oscillation across `k mod 4 ∈ {0, 1, 2, 3}`!

-- Ref: [habiro2004cyclotomic] K. Habiro, Cyclotomic completions of polynomial rings, Publ. RIMS 40 (2004), 1127–1146.
-- Ref: [masbaum2003] G. Masbaum, Skein-theoretical derivation of some formulas of Habiro, Algebr. Geom. Topol. 3 (2003), 537–556.
-- Ref: [berarducci-mantova2018] A. Berarducci & V. Mantova, Surreal numbers, derivations and transseries, J. Eur. Math. Soc. 20 (2018), 339–390.
-- Ref: [garoufalidis-zagier2023] S. Garoufalidis & D. Zagier, Knots, perturbative series and quantum modularity, SIGMA 20 (2024), 055.
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.HabiroAdicCutAndHahnTransseriesError

open Polynomial Finset HahnSeries
open QOU.Core.LawvereCut QCalculus.HabiroSeries

/-! ## §1. Habiro `AdicCut`, Ohtsuki `h`-Adic `AdicCut`, & `5₂` Twist-Knot Expansion (`0 Coev`) -/

section HabiroAndOhtsukiAdicCuts

variable {R : Type*} [CommRing R]

/-- **Habiro `AdicCut` presentation of a cyclotomic dilogarithm expansion**
`stage N = habiroDilogStage q a N = ∑_{n < N} a_n (q; q)_n` over `habiroDilogIdeal q` (`0 [Coev]`). -/
def habiroDilogAdicCut (q : R) (a : ℕ → R) : AdicCut R where
  ideal := QOU.BraidKnot.habiroDilogIdeal q
  ideal_anti := QOU.BraidKnot.habiroDilogIdeal_antitone q
  stage := QOU.BraidKnot.habiroDilogStage q a
  compat := QOU.BraidKnot.habiroDilogStage_compat q a

/-- Every later partial sum agrees with stage `N` modulo `((q; q)_N)` (`0 Coev`). -/
theorem habiroDilogAdicCut_stage_sub_mem (q : R) (a : ℕ → R) {N M : ℕ} (h : N ≤ M) :
    (habiroDilogAdicCut q a).stage M - (habiroDilogAdicCut q a).stage N ∈
      QOU.BraidKnot.habiroDilogIdeal q N :=
  (habiroDilogAdicCut q a).stage_sub_mem h

/-- **Free adic locatedness (`0 Coev`):** `habiroDilogAdicCut` is located at every `AdicLevel`. -/
theorem habiroDilogAdicCut_located (q : R) (a : ℕ → R) :
    (habiroDilogAdicCut q a).toLCut.LocatedAt (fun _ => True) :=
  (habiroDilogAdicCut q a).toLCut_locatedAt

theorem qPoch_eq_lawvere_qPoch (N : ℕ) :
    QCalculus.HabiroSeries.qPoch R N = QOU.Core.LawvereCut.qPoch (X : R[X]) N := rfl

theorem level_eq_habiroIdeal (N : ℕ) :
    QCalculus.HabiroSeries.level R N = QOU.Core.LawvereCut.habiroIdeal (X : R[X]) N := rfl

/-- **Habiro `AdicCut` in `R[X]`** associated to a polynomial coefficient sequence `a : ℕ → R[X]`:
`stage N = ∑_{n < N} a_n · (X; X)_n`, agreeing modulo `((X; X)_N)` (`0 [Coev]`). -/
noncomputable def habiroPolyAdicCut (a : ℕ → R[X]) : AdicCut R[X] :=
  { ideal := QCalculus.HabiroSeries.level R
    ideal_anti := fun _ _ h => QCalculus.HabiroSeries.level_le h
    stage := fun N => ∑ n ∈ range N, a n * QCalculus.HabiroSeries.qPoch R n
    compat := fun N => by
      rw [sum_range_succ, add_sub_cancel_left]
      exact Ideal.mul_mem_left _ (a N) (Ideal.mem_span_singleton_self _) }

/-- Projecting `habiroPolyAdicCut a` at level `N` recovers `HabiroSeries.series (fun n => ofPoly (a n))` at `N`. -/
theorem mk_habiroPolyAdicCut_stage (a : ℕ → R[X]) (N : ℕ) :
    Ideal.Quotient.mk (QCalculus.HabiroSeries.level R N) ((habiroPolyAdicCut a).stage N) =
      ((QCalculus.HabiroSeries.series (fun n => QCalculus.HabiroSeries.ofPoly (a n)) : Habiro R) :
        ∀ M, R[X] ⧸ QCalculus.HabiroSeries.level R M) N := by
  simp [habiroPolyAdicCut, QCalculus.HabiroSeries.series_apply,
    QCalculus.HabiroSeries.seriesLevel, map_sum, map_mul]

/-- **Free Habiro `AdicCut` Locatedness (`0 Coev`):** every `habiroPolyAdicCut` is constructively located. -/
theorem habiroPolyAdicCut_located (a : ℕ → R[X]) :
    (habiroPolyAdicCut a).toLCut.LocatedAt (fun _ => True) :=
  (habiroPolyAdicCut a).toLCut_locatedAt

/-- **Ohtsuki `h`-Adic `AdicCut` in `R[X]`** over `hLevel R N = (h^N)` (`q = 1 + h`). -/
noncomputable def ohtsukiPolyAdicCut (a : ℕ → R[X]) : AdicCut R[X] :=
  { ideal := QCalculus.HabiroSeries.hLevel R
    ideal_anti := fun _ _ h => QCalculus.HabiroSeries.hLevel_le h
    stage := fun N => ∑ n ∈ range N, shiftOne (a n) * shiftOne (QCalculus.HabiroSeries.qPoch R n)
    compat := fun N => by
      rw [sum_range_succ, add_sub_cancel_left]
      exact Ideal.mul_mem_left _ (shiftOne (a N))
        (Ideal.mem_span_singleton.mpr (QCalculus.HabiroSeries.x_pow_dvd_qPoch_comp N)) }

/-- **Free Ohtsuki `AdicCut` Locatedness (`0 Coev`).** -/
theorem ohtsukiPolyAdicCut_located (a : ℕ → R[X]) :
    (ohtsukiPolyAdicCut a).toLCut.LocatedAt (fun _ => True) :=
  (ohtsukiPolyAdicCut a).toLCut_locatedAt

/-- **The `5₂` twist knot (`K_2 = K_{1, 2}`)** in the Habiro ring `R̂[q]` (`doubleTwistPos 0 1`). -/
noncomputable def fiveTwo : Habiro R :=
  QCalculus.HabiroSeries.doubleTwistPos 0 1

/-- At `q = 1 + h`, `fiveTwo(1 + h) ≡ 1 (mod h²)` in `R[h]/(h²)`: every `(q; q)_n²` term with
`n ≥ 1` vanishes modulo `h²` because `h ∣ (1 + h; 1 + h)_1`. -/
theorem ohtsuki_fiveTwo_two :
    QCalculus.HabiroSeries.ohtsukiLevel 2 (fiveTwo : Habiro R) = 1 := by
  unfold fiveTwo QCalculus.HabiroSeries.doubleTwistPos
  rw [QCalculus.HabiroSeries.ohtsukiLevel_series,
    sum_range_succ, sum_range_succ, sum_range_zero, zero_add]
  have hp0 : poch (QCalculus.HabiroSeries.q : Habiro R) 0 = 1 := by simp [poch]
  have hp1 : poch (QCalculus.HabiroSeries.q : Habiro R) 1 = 1 - QCalculus.HabiroSeries.q := by
    simp [poch]
  have hc0 : coeffPos 0 1 0 = (1 : Habiro R) := by
    simp [coeffPos, chainPos, QOU.QBeta.HabiroTailStar.gaussBinom]
  have q0 : shiftOne (QCalculus.HabiroSeries.qPoch R 0) = 1 := by
    simp [QCalculus.HabiroSeries.qPoch, shiftOne_apply]
  have q1 : shiftOne (QCalculus.HabiroSeries.qPoch R 1) = -X := by
    simp [QCalculus.HabiroSeries.qPoch, shiftOne_apply]
  have h1subq : ohtsukiLevel 2 (1 - (QCalculus.HabiroSeries.q : Habiro R)) =
      Ideal.Quotient.mk (hLevel R 2) (-X) := by
    rw [RingHom.map_sub, RingHom.map_one, QCalculus.HabiroSeries.q, ohtsukiLevel_ofPoly,
      shiftOne_apply, X_comp, RingHom.map_add, RingHom.map_one, RingHom.map_neg]
    ring
  have hX2 : Ideal.Quotient.mk (hLevel R 2) X ^ 2 = 0 := by
    rw [← RingHom.map_pow]
    exact Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.mem_span_singleton_self _)
  rw [hp0, hp1, hc0, q0, q1, mul_one, RingHom.map_one, RingHom.map_one, one_mul,
    RingHom.map_mul, h1subq, RingHom.map_neg]
  linear_combination (ohtsukiLevel 2 (coeffPos 0 1 1 : Habiro R)) * hX2

end HabiroAndOhtsukiAdicCuts

/-! ## §2. Denominator-Cleared `[CommRing R]` Rogers Pentagon Substitutions -/

section FormalRogersPentagon

variable {R : Type*} [CommRing R]

/-- Cleared Rogers `α` numerator `u (1 - v)`. -/
def rogersAlphaNum (u v : R) : R := u * (1 - v)

/-- Cleared Rogers `β` numerator `v (1 - u)`. -/
def rogersBetaNum (u v : R) : R := v * (1 - u)

/-- Shared Rogers pentagon denominator `1 - u v`. -/
def rogersDen (u v : R) : R := 1 - u * v

theorem rogersAlphaNum_betaNum_symm (u v : R) :
    rogersAlphaNum u v = rogersBetaNum v u ∧ rogersDen u v = rogersDen v u := by
  unfold rogersAlphaNum rogersBetaNum rogersDen
  exact ⟨rfl, by ring⟩

theorem rogersAlphaNum_eq_betaNum_diag (u : R) :
    rogersAlphaNum u u = rogersBetaNum u u := rfl

@[simp]
theorem rogersAlphaBetaNum_at_zero :
    rogersAlphaNum (0 : R) 0 = 0 ∧ rogersBetaNum (0 : R) 0 = 0 ∧ rogersDen (0 : R) 0 = 1 := by
  simp [rogersAlphaNum, rogersBetaNum, rogersDen]

/-- **Denominator-Cleared `[CommRing R]` Rogers Complement Identity:**
`((1 - u v) - u(1 - v)) = 1 - u` and `((1 - u v) - v(1 - u)) = 1 - v`, hence
`(rogersDen u v - rogersAlphaNum u v) * (rogersDen u v - rogersBetaNum u v) = (1 - u) * (1 - v)`
over **every `[CommRing R]`** with zero division or invertibility hypotheses! -/
theorem rogers_complement_cleared (u v : R) :
    rogersDen u v - rogersAlphaNum u v = 1 - u ∧
      rogersDen u v - rogersBetaNum u v = 1 - v ∧
      (rogersDen u v - rogersAlphaNum u v) * (rogersDen u v - rogersBetaNum u v) =
        (1 - u) * (1 - v) := by
  unfold rogersDen rogersAlphaNum rogersBetaNum
  exact ⟨by ring, by ring, by ring⟩

end FormalRogersPentagon

/-! ## §3. Formal `HahnSeries Γ R` Truncation Error Valuation & `4₁` Period-4 Borelian Oscillation -/

section HahnValuationErrorTracking

variable {Γ : Type*} [AddCommGroup Γ] [LinearOrder Γ]
variable {R : Type*} [CommRing R]

/-- **Formal `< M` truncation of a Hahn series** `f : HahnSeries Γ R` over any linearly ordered
abelian group `Γ`: keeps all monomials of exponent `g < M` and zeroes `g ≥ M`. -/
noncomputable def hahnTruncLt (f : HahnSeries Γ R) (M : Γ) : HahnSeries Γ R where
  coeff g := by
    classical
    exact if g < M then f.coeff g else 0
  isPWO_support' := by
    refine f.isPWO_support.mono fun g hg => ?_
    simp only [Function.mem_support] at hg ⊢
    classical
    by_cases hlt : g < M
    · rwa [if_pos hlt] at hg
    · rw [if_neg hlt] at hg
      exact absurd rfl hg

/-- Remainder tail `hahnRemGe f M = f - hahnTruncLt f M` supported on `{g | M ≤ g}`. -/
noncomputable def hahnRemGe (f : HahnSeries Γ R) (M : Γ) : HahnSeries Γ R :=
  f - hahnTruncLt f M

omit [AddCommGroup Γ] in
theorem coeff_hahnTruncLt_of_lt (f : HahnSeries Γ R) {g M : Γ} (h : g < M) :
    (hahnTruncLt f M).coeff g = f.coeff g := by
  classical
  simp [hahnTruncLt, h]

omit [AddCommGroup Γ] in
theorem coeff_hahnTruncLt_of_ge (f : HahnSeries Γ R) {g M : Γ} (h : M ≤ g) :
    (hahnTruncLt f M).coeff g = 0 := by
  classical
  simp [hahnTruncLt, not_lt.mpr h]

omit [AddCommGroup Γ] in
theorem hahnTruncLt_add_hahnRemGe (f : HahnSeries Γ R) (M : Γ) :
    hahnTruncLt f M + hahnRemGe f M = f :=
  add_sub_cancel _ _

omit [AddCommGroup Γ] in
theorem coeff_hahnRemGe_of_lt_eq_zero (f : HahnSeries Γ R) {g M : Γ} (h : g < M) :
    (hahnRemGe f M).coeff g = 0 := by
  change f.coeff g - (hahnTruncLt f M).coeff g = 0
  rw [coeff_hahnTruncLt_of_lt f h, sub_self]

/-- **Exact Non-Archimedean Truncation Valuation Bound (`qou-tr5s`, Zero `ε`-`δ` Analysis):**
Every Hahn series `f` agrees with its `< M` truncation to valuation order at least `M`:
`(M : WithTop Γ) ≤ (f - hahnTruncLt f M).orderTop`. -/
theorem le_orderTop_sub_hahnTruncLt (f : HahnSeries Γ R) (M : Γ) :
    (M : WithTop Γ) ≤ (f - hahnTruncLt f M).orderTop := by
  change (M : WithTop Γ) ≤ (hahnRemGe f M).orderTop
  by_cases h0 : hahnRemGe f M = 0
  · rw [h0, orderTop_zero]
    exact le_top
  · rw [← order_eq_orderTop_of_ne_zero h0]
    exact WithTop.coe_le_coe.mpr (le_of_not_gt fun hlt =>
      coeff_order_ne_zero h0 (coeff_hahnRemGe_of_lt_eq_zero f hlt))

end HahnValuationErrorTracking

section BorelianPeriodFourOscillation

/-- Constructive `ℚ[√-3]` quadratic ring (`re + im · √-3` with `(√-3)² = -3`), carrying the
conjugate-volume Borel action of the figure-eight knot `4₁` (`qou-tr5s` Stage 3) with zero floats. -/
@[ext]
structure QSqrtNeg3 where
  re : ℚ
  im : ℚ
  deriving DecidableEq

namespace QSqrtNeg3

def zero : QSqrtNeg3 := ⟨0, 0⟩
def one : QSqrtNeg3 := ⟨1, 0⟩
def mul (x y : QSqrtNeg3) : QSqrtNeg3 :=
  ⟨x.re * y.re - 3 * x.im * y.im, x.re * y.im + x.im * y.re⟩

def npow : ℕ → QSqrtNeg3 → QSqrtNeg3
  | 0, _ => one
  | k + 1, x => mul (npow k x) x

/-- The Garoufalidis–Zagier `4₁` Borelian denominator base `72 √-3 ∈ ℚ[√-3]`. -/
def borelBase41 : QSqrtNeg3 := ⟨0, 72⟩

/-- `(72 √-3)² = -15552` (`= -3 · 72²`, purely rational and strictly negative!). -/
theorem borelBase41_sq : npow 2 borelBase41 = ⟨-15552, 0⟩ := by
  ext <;> norm_num [npow, mul, one, borelBase41]

/-- **Exact Period-4 Borelian Phase Law of `(72 √-3)^k` (`qou-tr5s` Stage 3):**
- Even orders `k = 2m` are purely rational `(-15552)^m` (alternating sign `(-1)^m`: `+` at `4j`, `-` at `4j + 2`);
- Odd orders `k = 2m + 1` are purely imaginary `72 · (-15552)^m · √-3` (alternating sign `(-1)^m`: `+` at `4j + 1`, `-` at `4j + 3`). -/
theorem borelBase41_even_odd (m : ℕ) :
    npow (2 * m) borelBase41 = ⟨(-15552 : ℚ) ^ m, 0⟩ ∧
      npow (2 * m + 1) borelBase41 = ⟨0, 72 * (-15552 : ℚ) ^ m⟩ := by
  induction m with
  | zero =>
    simp [npow, one, mul, borelBase41]
  | succ k ih =>
    rcases ih with ⟨hev, hodd⟩
    have hstep1 : npow (2 * (k + 1)) borelBase41 = mul (npow (2 * k + 1) borelBase41) borelBase41 := by
      rw [show 2 * (k + 1) = (2 * k + 1) + 1 by omega, npow]
    have hstep2 : npow (2 * (k + 1) + 1) borelBase41 =
        mul (npow (2 * (k + 1)) borelBase41) borelBase41 := rfl
    rw [hstep1, hstep2, hodd]
    refine ⟨?_, ?_⟩
    · ext
      · simp only [mul, borelBase41, pow_succ]; ring
      · simp only [mul, borelBase41]; ring
    · rw [hstep1, hodd]
      ext
      · simp only [mul, borelBase41]; ring
      · simp only [mul, borelBase41, pow_succ]; ring

/-- **Period-4 Sign Characterization:** multiplying any positive rational Garoufalidis–Zagier
coefficient `c > 0` by `(72 √-3)^k` cycles through the four quadrant rays
`(+ℚ, +ℚ√-3, -ℚ, -ℚ√-3)` for `k = 4j, 4j+1, 4j+2, 4j+3`. -/
theorem borelBase41_period_four_signs (j : ℕ) {c : ℚ} (hc : 0 < c) :
    0 < c * (npow (4 * j) borelBase41).re ∧ (npow (4 * j) borelBase41).im = 0 ∧
      (npow (4 * j + 1) borelBase41).re = 0 ∧ 0 < c * (npow (4 * j + 1) borelBase41).im ∧
      c * (npow (4 * j + 2) borelBase41).re < 0 ∧ (npow (4 * j + 2) borelBase41).im = 0 ∧
      (npow (4 * j + 3) borelBase41).re = 0 ∧ c * (npow (4 * j + 3) borelBase41).im < 0 := by
  have hsq_pos : (0 : ℚ) < (-15552 : ℚ) ^ (2 * j) := by
    rw [pow_mul]
    have hb : (0 : ℚ) < (-15552 : ℚ) ^ 2 := by norm_num
    exact pow_pos hb j
  have hsq_neg : (-15552 : ℚ) ^ (2 * j + 1) < 0 := by
    rw [pow_succ]
    nlinarith [hsq_pos]
  have e0 := (borelBase41_even_odd (2 * j)).1
  have e1 := (borelBase41_even_odd (2 * j)).2
  have e2 := (borelBase41_even_odd (2 * j + 1)).1
  have e3 := (borelBase41_even_odd (2 * j + 1)).2
  rw [show 2 * (2 * j) = 4 * j by omega] at e0 e1
  rw [show 2 * (2 * j + 1) = 4 * j + 2 by omega] at e2
  rw [show 2 * (2 * j + 1) + 1 = 4 * j + 3 by omega] at e3
  rw [e0, e1, e2, e3]
  refine ⟨mul_pos hc hsq_pos, rfl, rfl, ?_, mul_neg_of_pos_of_neg hc hsq_neg, rfl, rfl, ?_⟩
  · nlinarith
  · nlinarith

end QSqrtNeg3

end BorelianPeriodFourOscillation

end QOU.BraidsAndKnots.HabiroAdicCutAndHahnTransseriesError
