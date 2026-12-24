/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under MIT license. Authors: Claude (Anthropic).

# Level-selection is logarithmic — conditional on tower growth (GAP-A-3)

Formalises the **argument** of the conditional theorem in
`docs/audits/2026-07-11-wlambda-level-selection-log-structural.md`: the
brane-tower level-selection rule `k(A)` is **logarithmic** (`k ∝ A` and
`k ∝ bond-count` excluded), *conditional on* the (super-)exponential growth of the
branched tower weight `w_std(k) = 𝔼_Planch[f^{λ/(2,1)}]` established numerically in
`computations/deltalambda/wlambda_wstd_growth_bound_probe.py` (exact, `k ≤ 10`).

**Scope (updated 2026-09-02).** This header used to say the combinatorial core "is
**not** proved here: a faithful proof needs SYT + skew-tableau + Plancherel-measure
Mathlib infrastructure that does not yet exist (a multi-session build)", and that the
class had "**no global instance** (the open state)".

**Both statements are now false, and the second was false in a way worth naming.**

* The bound *is* proved, and it needed none of that infrastructure — see
  `QOU.Mass.WStd.wStd_geometric_from_three`, which routes through the skew branching
  rule and the up-operator identity (finite combinatorics on `YoungDiagram`).
* The class had no instance not merely because none had been supplied, but because in
  its previous `∀ k` form **it was unsatisfiable at the actual `w_std`**:
  `w_std(k) = 0` for `k < 3`, since no diagram of fewer than three cells contains
  `(2,1)` and `fDimSkew` guards on containment. `QOU.Mass.WStd` proves that refutation
  outright. The class therefore carries a **threshold `k₀`**, which is what makes it
  a true statement rather than a conditional over a falsehood.

The threshold costs the downstream theorems nothing: `no_linear_selection` and
`no_superlinear_selection` keep their statements verbatim, because both already select
a large enough `A` (since 2026-12-04 by the elementary `exists_linear_lt_pow`, not a
filter). `level_geometric_bound` and `linear_selection_bound`
gain an explicit `k₀ ≤ …` hypothesis.

What this file proves remains the **downstream** implication: given the lower bound plus
extensive (linear-in-`A`) binding, the exponential of the selected level is at most
linear in `A` — i.e. the level is at most logarithmic — so linear / bond-count selection
is excluded.

Base ring `ℝ` (archimedean: `1 < r`, real order); no other archimedean input.
-/
import Mathlib.Data.Real.Basic
import Mathlib.Data.Real.Archimedean
import Mathlib.Tactic

namespace QOU.Mass.LevelSelection

/-- **The tower growth lower bound, above a threshold.** A geometric lower bound
`c · r^k ≤ w k` on the branched tower weight `w = w_std`, holding for `k ≥ k₀`, with
base `r`, constant `c` and threshold `k₀` carried as **parameters**.

**Why the threshold is not cosmetic.** This class previously demanded the bound for
*every* `k`, and in that form it is **false** at the real `w_std`: at `k = 0` it reads
`c ≤ w_std 0 = 0`, against `c_pos`. `QOU.Mass.WStd.not_towerGeometricLowerBound_wStd`
proves that refutation for every `r` and `c`, so no choice of constants repaired it —
the threshold is the fix. The vanishing is structural: no diagram of fewer than three
cells contains `(2,1)`, and `fDimSkew` guards on containment.

**Its intended instance is `k₀ = 3`** — exactly where `w_std` stops vanishing, so the
class covers the entire range on which any lower bound is possible. See
`QOU.Mass.WStd.towerGeometricLowerBound_wStd`.

The *measured* growth is strictly stronger than geometric — successive ratios strictly
increasing, `1.38 → 2.88` for `k ≤ 10` (`wlambda_wstd_growth_bound_probe.py`), and the
proved square bound `k!/(81·2^k) ≤ w_std(k)²` is genuinely super-exponential. The
geometric form here is the weaker shadow of that, and is all the logarithmic conclusion
below needs. -/
class TowerGeometricLowerBound (w : ℕ → ℝ) (r c : ℝ) (k₀ : ℕ) : Prop where
  /-- `r > 1` — the bound is genuinely growing (the verified growth is
      super-exponential, with `r` effectively unbounded; any fixed `r > 1` is a
      valid — weaker — lower-bound base). -/
  one_lt_r : 1 < r
  /-- `c > 0` — positive leading constant. -/
  c_pos : 0 < c
  /-- The lower bound: `c · r^k ≤ w k` for every jet level `k ≥ k₀`. -/
  lower_bound : ∀ k, k₀ ≤ k → c * r ^ k ≤ w k

/-- **Conditional theorem — the level's exponential is at most linear in `A`.**
Given the tower lower bound (`TowerGeometricLowerBound w r c`) and *extensive*
binding `w (kA A) ≤ M · A` at the selected level `kA A`, we get

  `c · r^(kA A) ≤ M · A`.

Dividing by `c > 0` gives `r^(kA A) ≤ (M/c)·A`; since `r > 1`, taking `log_r`
(monotone) then gives `kA A ≤ log_r((M/c)·A)` — the level grows **at most
logarithmically** in `A`. A linear rule `kA A = A` would force `c · r^A ≤ M · A`
(exponential ≤ linear), impossible for large `A`; bond-count `A(A−1)/2` is worse.
Both are excluded — matching the scale-free probe (`k∝A` R²=0.67, `k∝`bonds R²=0.49
vs log-type R²≈0.88). Proved outright from the class hypothesis. -/
theorem level_geometric_bound (w : ℕ → ℝ) (r c : ℝ) (k₀ : ℕ) [T : TowerGeometricLowerBound w r c k₀]
    (M : ℝ) (kA : ℕ → ℕ) (A : ℕ) (hk : k₀ ≤ kA A) (hext : w (kA A) ≤ M * (A : ℝ)) :
    c * r ^ (kA A) ≤ M * (A : ℝ) :=
  le_trans (T.lower_bound (kA A) hk) hext

/-- **Linear selection is excluded.** The `kA A = A` (linear) instance of the bound:
extensivity forces `c · r^A ≤ M · A` for every `A` — the exponential-vs-linear
inequality that fails for large `A` when `r > 1` (`r^A` outgrows any linear `M·A`).
So no linear level-selection rule is consistent with extensive binding; bond-count
`k = A(A−1)/2` is a fortiori excluded. -/
theorem linear_selection_bound (w : ℕ → ℝ) (r c : ℝ) (k₀ : ℕ) [T : TowerGeometricLowerBound w r c k₀]
    (M : ℝ) (A : ℕ) (hk : k₀ ≤ A) (hext : w A ≤ M * (A : ℝ)) :
    c * r ^ A ≤ M * (A : ℝ) :=
  le_trans (T.lower_bound A hk) hext

/-- **A geometric sequence eventually beats any linear one (elementary).**  For
`r > 1`, every slope `K` and every threshold `N` there is `A ≥ N` with `K·A < r^A`.

Proved by Bernoulli and the archimedean property alone, with no limit: write
`r = 1 + d`, so `n·d < r^n`; squaring gives `n²d² < r^{2n}`, and `A = 2n` with
`n > max(2K/d², N)` gives `K·2n < n²d² < r^{2n}`.  This replaces Mathlib's
`isLittleO_coe_const_pow_of_one_lt` (an `atTop` little-o) in the two exclusion
theorems below (transcendental strangler, epic `qou-dk7p`, 2026-12-04). -/
theorem exists_linear_lt_pow {r : ℝ} (hr : 1 < r) (K : ℝ) (N : ℕ) :
    ∃ A : ℕ, N ≤ A ∧ K * (A : ℝ) < r ^ A := by
  have hd : (0:ℝ) < r - 1 := by linarith
  obtain ⟨n, hn⟩ := exists_nat_gt (max (2 * K / (r - 1) ^ 2) (N : ℝ))
  have hn1 : 2 * K / (r - 1) ^ 2 < n := lt_of_le_of_lt (le_max_left _ _) hn
  have hn2 : (N : ℝ) < n := lt_of_le_of_lt (le_max_right _ _) hn
  have hNn : N < n := by exact_mod_cast hn2
  refine ⟨2 * n, by omega, ?_⟩
  have hnpos : (0:ℝ) < n := lt_of_le_of_lt (Nat.cast_nonneg N) hn2
  have hb : 1 + (n:ℝ) * (r - 1) ≤ r ^ n := by
    have := one_add_mul_le_pow (by linarith : (-2:ℝ) ≤ r - 1) n
    simpa using this
  have h2 : (n:ℝ) * (r - 1) < r ^ n := by linarith
  have hnd : (0:ℝ) < (n:ℝ) * (r - 1) := mul_pos hnpos hd
  have hsq : ((n:ℝ) * (r - 1)) ^ 2 < (r ^ n) ^ 2 := by
    exact pow_lt_pow_left₀ h2 hnd.le (by norm_num)
  have hK : 2 * K < n * (r - 1) ^ 2 := by
    rwa [div_lt_iff₀ (by positivity)] at hn1
  have hrn : r ^ (2 * n) = (r ^ n) ^ 2 := by rw [pow_mul']
  rw [hrn]; push_cast
  nlinarith [mul_lt_mul_of_pos_left hK hnpos, hsq]

/-- **Linear selection is genuinely impossible (exponential beats linear).** The
`linear_selection_bound` inequality `c·r^A ≤ M·A` cannot hold for *all* `A ≥ 1`:
since `r > 1`, the geometric `c·r^A` eventually outgrows any linear `M·A`
(`exists_linear_lt_pow`, an elementary Bernoulli bound). So no
extensive (linear-in-`A`) binding law is consistent with the tower lower bound —
the level-selection rule cannot be linear (nor bond-count `A(A−1)/2`, a fortiori).
This converts the file's "linear excluded" argument into an actual theorem.

Extensivity is required only for `A ≥ 1` (the physical regime); the `A = 0` case is
deliberately excluded — there it would collapse to a boundary artifact
(`w 0 ≥ c > 0` vs `M·0 = 0`) that does **not** capture the exponential-vs-linear
content. The proof genuinely uses the growth lemma, not the boundary. -/
theorem no_linear_selection (w : ℕ → ℝ) (r c : ℝ) (k₀ : ℕ) [T : TowerGeometricLowerBound w r c k₀]
    (M : ℝ) (hext : ∀ A : ℕ, 1 ≤ A → w A ≤ M * (A : ℝ)) : False := by
  have hr := T.one_lt_r
  have hc := T.c_pos
  have hr0 : (0:ℝ) < r := by linarith
  obtain ⟨A, hAN, hlt⟩ := exists_linear_lt_pow hr (2 * (|M| + 1) / c) (max 1 k₀)
  have hA1 : 1 ≤ A := le_trans (le_max_left _ _) hAN
  have hAk : k₀ ≤ A := le_trans (le_max_right _ _) hAN
  have hApos : (0:ℝ) < (A:ℝ) := by exact_mod_cast hA1
  have hrpos : (0:ℝ) < r ^ A := pow_pos hr0 A
  have hcombine : c * r ^ A ≤ M * (A:ℝ) := le_trans (T.lower_bound A hAk) (hext A hA1)
  have hlt' : 2 * (|M| + 1) * (A:ℝ) < c * r ^ A := by
    rw [div_mul_eq_mul_div, div_lt_iff₀ hc] at hlt; linarith
  nlinarith [le_abs_self M, abs_nonneg M, mul_pos hc hrpos]

/-- **Super-linear (incl. bond-count) selection is excluded too.** Generalises
`no_linear_selection`: for any level rule `kA` that is eventually at least linear
(`A ≤ kA A` for `A ≥ A₀`), extensive binding `w (kA A) ≤ M·A` on the same tail is
impossible — because `c·r^A ≤ c·r^{kA A}` (monotonicity, `r > 1`) reduces it to the same
geometric-beats-linear contradiction. In particular the **bond-count** rule
`kA A = A(A−1)/2` satisfies `A ≤ kA A` for `A ≥ 3`, so it is excluded (with `A₀ = 3`,
its physical deuteron-and-up regime) — discharging the "`A(A−1)/2` a fortiori excluded"
claim that `no_linear_selection`'s docstring only asserted in prose. The threshold `A₀`
plays the same honest role as the `A ≥ 1` restriction: it is the physical domain, not a
boundary artifact. -/
theorem no_superlinear_selection (w : ℕ → ℝ) (r c : ℝ) (k₀ : ℕ) [T : TowerGeometricLowerBound w r c k₀]
    (M : ℝ) (kA : ℕ → ℕ) (A₀ : ℕ) (hsuper : ∀ A, A₀ ≤ A → A ≤ kA A)
    (hext : ∀ A, A₀ ≤ A → w (kA A) ≤ M * (A : ℝ)) : False := by
  have hr := T.one_lt_r
  have hc := T.c_pos
  have hr0 : (0:ℝ) < r := by linarith
  obtain ⟨A, hAN, hlt⟩ := exists_linear_lt_pow hr (2 * (|M| + 1) / c) (max (max A₀ 1) k₀)
  have hA0 : A₀ ≤ A := le_trans (le_trans (le_max_left _ _) (le_max_left _ _)) hAN
  have hA1 : 1 ≤ A := le_trans (le_trans (le_max_right _ _) (le_max_left _ _)) hAN
  have hAk : k₀ ≤ A := le_trans (le_max_right _ _) hAN
  have hApos : (0:ℝ) < (A:ℝ) := by exact_mod_cast hA1
  have hrpos : (0:ℝ) < r ^ A := pow_pos hr0 A
  have hmono : c * r ^ A ≤ c * r ^ (kA A) :=
    mul_le_mul_of_nonneg_left (pow_le_pow_right₀ (le_of_lt hr) (hsuper A hA0)) (le_of_lt hc)
  have hcombine : c * r ^ A ≤ M * (A:ℝ) :=
    le_trans hmono (le_trans (T.lower_bound (kA A) (le_trans hAk (hsuper A hA0))) (hext A hA0))
  have hlt' : 2 * (|M| + 1) * (A:ℝ) < c * r ^ A := by
    rw [div_mul_eq_mul_div, div_lt_iff₀ hc] at hlt; linarith
  nlinarith [le_abs_self M, abs_nonneg M, mul_pos hc hrpos]

end QOU.Mass.LevelSelection
