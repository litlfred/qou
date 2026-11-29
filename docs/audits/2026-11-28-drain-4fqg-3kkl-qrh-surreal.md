# Conjecture-Audit Drain Report — Sub-Epics `qou-4fqg` ($q$-RH / Explicit Formula) & `qou-3kkl` (Surreal / Infinitesimal)

**Date:** 2026-11-28  
**Beans addressed:** `qou-4fqg` (`qou-qspc`, `cj504`, `#9764` follow-up) and `qou-3kkl` (`cj1b7`, `bday`, finite-halo vs transfinite endpoint separation) under `qou-s028`  
**Strict guardrails:** `0 sorry`, `0` custom axioms (`[propext, Classical.choice, Quot.sound]` only across all 26 exported theorems), `0` global instances on open §3b conjecture classes (`AGENTS.md` §3b-tax), `[CommRing R]` with `0` `[Field]` / `0` `Real.*` on all algebraic modules.

---

## 1. Sub-Epic `qou-4fqg` — $q$-RH, `#9764` Uniform Trivial-Zero Regularization, & `qou-qspc` Periodicity Falsification

### 1.1 `BraidKnotOctonion/ClassicalRiemannHypothesis.lean` (`cj504`)
- Preserves `ClassicalRiemannHypothesis` in honest §3b state (`0` global instances) and lands the sorry-free conditional critical-line consumer suite:
  - `two_mul_re_eq_one` (`2 * s.re = 1`),
  - `re_pos_of_nontrivial_zero` & `re_lt_one_of_nontrivial_zero` (`0 < s.re < 1`),
  - `one_sub_re_eq_re_of_nontrivial_zero` (`(1 - s).re = s.re`),
  - `nontrivial_zero_ne_intCast` (`riemannZeta (m : ℂ) ≠ 0` for every non-trivial integer argument `m : ℤ`).

### 1.2 `QOU/BringsSurface/QRHExplicitFormulaAndReebPeriodicity.lean` (`[CommRing R]`, `0` `Real.*`, `0` `[Field]`)
- **Balanced `[2m]_q` & `#9764` Trivial-Zero Algebra:** Over any `[CommRing R]` and unit `q : Rˣ`, defines `qEvenBracket q m` (`[2m]_q`) and proves:
  - `qBalancedOneDiff_mul_qEvenBracket`: `(q - q⁻¹) * [2m]_q = q^{2m} - (q⁻¹)^{2m}`;
  - `qEvenBracket_one`: `[2m]_1 = 2m` (algebraic $q \to 1$ specialization of `#9764`'s uniform spectral weights `1/[2(k+1)]_q` to the classical Riemann–von Mangoldt tail weights `1/(2(k+1))`);
  - `qEvenBracket_inv`: bar-involution symmetry `[2m]_{q⁻¹} = [2m]_q`;
  - `one_sub_pow_mul_lambertOddLayerSum` & `one_sub_C_X_mul_lambertLayerSeries`: `[CommRing R]` Lambert geometric telescoping `(1 - p^{2m}) ∑_{r<K} p^{(2r+1)m} = p^m (1 - p^{2m K})` and `PowerSeries R` layer resummation.
- **Cyclotomic-6 Reeb Algebra (`qou-qspc`):** Proves `cyclotomic6_pow_identities` (`ζ^2 - ζ + 1 = 0 ⟹ ζ^3 = -1 ∧ ζ^6 = 1 ∧ (2ζ - 1)^2 = -3`) and `six_dvd_of_cyclotomic6_pow_eq_one` (`ζ^Ω = 1 ⟹ 6 ∣ Ω`) over any `[CommRing R]`.

### 1.3 `QOU/Transcendental/BringsSurface/QRHReebPeriodicityAndExplicitTail.lean`
- **`six_dvd_reeb_period` & `reeb_periodic_spec_cyclotomic6` (`qou-qspc`):** Discharges in Lean (`0 sorry`) the period-divisibility corollary previously recorded only in prose (`spectral-half-line.lean:581`): for any Weil datum `Z` (`Z.q > 1`, `[IsWeilZeta Z]`) and any periodic `ReebSpectrum` `R` (`Ω ≠ 0`, `R.op ^ Ω = id`) satisfying `[HasReebSpectralCoords Z R]`, every `R.spec i` satisfies `(R.spec i)^2 - R.spec i + 1 = 0` and **`6 ∣ Ω`**.
- **`not_periodic_hasReebSpectralCoords_weilZetaExample` (`qou-qspc` falsification):** Proves unconditionally that `weilZetaExample` (`q = 4`, supersingular `α_i = 2`) admits **no** periodic `ReebSpectrum` satisfying `HasReebSpectralCoords weilZetaExample R` (since `|(R.spec 0).im| * log 4 = (√3/2) log 4 ∈ (0, 2) ⊆ (0, π)`, forcing `Im(4^{R.spec 0}) ≠ 0 = Im(2)`).
- **`summable_uniform_trivialZero_qTail` & `uniformTrivialZeroTerm_bounds` (`#9764`):** Proves that `#9764`'s uniform trivial-zero series `∑_{k≥0} X^{-2(k+1)} / [2(k+1)]_q` converges **absolutely** for every `q > 1` and **every `X ≥ 1` (including right at the classical logarithmic barrier `X = 1`)**, bounded uniformly by `q^3 / (q^4 - 1)`.

---

## 2. Sub-Epic `qou-3kkl` — Constructive Surreal Halo Separation, Genuine Dyadic Birthdays, & `StagedCut` Disjointness

### 2.1 `QOU/Core/SurrealInfinitesimalTautochroneAndDyadicCuts.lean` (`[CommRing R]` / `ℚ`, `0` `Real.*`, `0` `[Field]`, `0 Coev`)
- **`LaurentPolynomial R` Finite Halo vs Transfinite Endpoint Separation:** Defines `IsLaurentFinite`, `IsLaurentInfinitesimal`, and `laurentSt`, proving over **every** `[CommRing R]` (`bigBang_vs_heatDeath_laurent_separation`, `not_isLaurentFinite_qHeatDeath`) that `q_BB = 1 + T (-1)` satisfies `(q_BB - 1) * T 1 = 1`, lies in the finite halo with `laurentSt q_BB = 1` and strictly infinitesimal `q_BB - 1`, whereas `q_HD = T 1` lies strictly outside the finite halo (`[Nontrivial R]`) with strictly infinitesimal reciprocal `T (-1)`.
- **`[CommRing R]` Genuine Dyadic Birthday Lower Bound (`cj1b7` / `bday`):** Proves `centralBinom_lt_four_pow` (`C(2n, n) < 4^n` for `n ≥ 1`) and `abelCatalan_inv16_dyadic_birthday_ge_two_mul_add_one`: over **every** `[CommRing R]` with `u2 : Rˣ` (`(u2 : R) = 2`) and `[RingBirthday R] [DyadicBirthdayLowerBound R]`, `2n + 1 ≤ birthday (dyadicElem u2 (C(2n, n)) (4n))` for all `n ≥ 1`.
- **Finite Dyadic Chord vs Transfinite Euler-Resolvent Jump on `ℚ` (`catalanChord_vs_vol41Term_conwayBirthday`):** Under `ratConwayBirthday`, proves `2n + 2 ≤ ratConwayBirthday (catalanChordKernel n) < ω₀` for all `n ≥ 1`, whereas applying `(2 θ_X + 1)^{-2}` at `n = 1` (`vol41CatalanTerm 1 = 1 / 36`) exits `IsRatDyadic` and jumps to `ratConwayBirthday (vol41CatalanTerm 1) = ω₀`.
- **Exact Summand Bridge & All-Stage `StagedCut` Disjointness (`0 Coev`, `0 ℝ`):** Identifies `piCatalanTerm = abelPiSummandAtInv16` and `vol41CatalanTerm = abelVol41SummandAtInv16`, and proves `vol41CatalanHi N < piCatalanLo M` (`56 / 27 < 3`) for all `N, M : ℕ`.
- **Infinitesimal Cycloid Stationarity & Curvature (`huygens_cycloid_infinitesimal_stationarity_and_curvature`):** Proves that bottom-of-bowl displacement `δs = C(v₀) * T (-1)` yields `IsLaurentInfinitesimal (δs^2)` with vanishing grade-`(-1)` linear slope and exact grade-`(-2)` curvature `v₀^2`.
