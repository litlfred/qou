/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import QOU.StandardModel.F2F6BringCeilingAndDoubletSeesaw

/-!
# `qou-qk25` Reconciliation Bridge: Exact Mathematical Resolution of the `k_R = 14` & `F19` Contradiction

Pure ring-first Stage-`T2` formalization over `[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0 sorry`, `0` custom axioms, `0` `[Field]`,
`0` `ℝ`/`ℂ`/`ℚ`, `0` `Matrix`, `0` `Classical`, `0` `by_contra`, `0` empirical literals,
`fake_retirements = 0`, `fitted_parameters = 0`, `selected = "none"`) resolving cross-swarm bean
`qou-qk25` (`docs/audits/2026-12-25-kr14-and-f19-fit-audit.md`, PRs `#19238` & `#19250`).

## Exact Theorems Proved (Brutal Scientific Honesty, Zero Sugarcoating)
1. **`qou_qk25_gauge_patisalam_geometric_mean_contradiction` (Structural Conflict `X`):**
   Over every ordered commutative ring with `0 < M_Z < M_R` and `0 < M_4C`, the Pati–Salam
   geometric-mean lock `M_4C² = M_Z M_R` forces `M_4C < M_R` strictly, directly contradicting
   the gauge Cartan-subgroup hierarchy `M_R = M_{B-L} ≤ M_4C` required by `U(1)_{B-L} ⊂ SU(4)_C`.
2. **`qou_qk25_sweedler_rung_parity_vs_gauge_order_contradiction`:**
   On any Sweedler ladder `M(k) · w^k = M_Z` (`0 < M_Z`, `0 < w < 1`):
   - `M(k₁) < M(k₂) ↔ k₁ < k₂` and `M(k₁) ≤ M(k₂) ↔ k₁ ≤ k₂`;
   - `M(k_4C)² = M_Z M(k_R) ↔ 2 k_4C = k_R` identically for ALL `(k, 2 k)` (proving `#18945`
     Thm 2.3 selects zero integers);
   - `(2 k_4C = k_R ∧ k_R ≤ k_4C) ↔ (k_R = 0 ∧ k_4C = 0)`: NO positive rung pair satisfies both
     the geometric mean and gauge `SU(4)_C` ordering.
3. **`qou_qk25_f19_gauge_vs_clebsch_dichotomy`:**
   Formalizes the exact refutation of `#18966`'s `F19` retirement: gauge `SU(4)_C` excludes the
   geometric mean, whereas PR `#15476` Option A (`M_4C := M_U > M_R`) satisfies gauge `SU(4)_C`
   consistently while refuting the geometric mean.
4. **`qou_qk25_optionA_e871_decoupling_bound`:**
   Under PR `#15476` Option A (`M_4C = M_U ≥ 10⁹ M_7`), proves `M_U⁴ ≥ 10³⁶ M_7⁴`, confirming
   that quartic vector-leptoquark `K_L → μ e` decay decouples by `≥ 10³⁶×` and E871 places zero
   lower bound on `k_R`.
5. **`qou_qk25_n70_ceiling_is_15_and_knife_edge_sign_flip`:**
   Concedes and proves `#19238` §2.1 cleanly:
   - Without the withdrawn `F19` evenness lock, on `1109978 ≤ 10⁶ q ≤ 1109979` the `N70` Bring
     ceiling is `0 < D_k(q, qi) ↔ k ≤ 15` (`n_max = 15`, NOT `14`);
   - Exact 6th-decimal knife-edge sign flip: `D₁₅(1109979 / 10⁶) > 0` while `D₁₅(1109980 / 10⁶) < 0`
     (sign flip within `+1.42 ppm` of `q₀`, whereas `D₁₄ > 0` on `[1106/1000, 1114/1000]` and
     `D₁₆ < 0` on `[1106/1000, ∞)`).
6. **`qou_qk25_bar_involution_fixes_at_most_parity`:**
   Proves `w(qi) = -qi² w(q)`, `w(qi)^(2m) = qi^(4m) w(q)^(2m)` (all even rungs share sign `+1`),
   and `w(qi)^(2m+1) = -qi^(4m+2) w(q)^(2m+1)` (all odd rungs share sign `-1`): bar-involution
   parity fixes at most `k mod 2` and never isolates `k_R = 14` from `2, 4, 6, 8, 10, 12`.
7. **`qou_qk25_preserved_pure_ring_facts`:**
   Separates what DOES survive unconditionally (`F2F6BringCeilingAndDoubletSeesaw.f2_n70_even_rung_ceiling_k4c_le_7`
   as a pure `D_{2k}` theorem, plus `#19222` Part B's Diophantine no-go `∀ k_U : ℕ, (65·14 + 44 k_U) ΔL_S ≠ 109 t_F`)
   from what is conceded as fit/premise-carried.
8. **`QouQk25OpenDerivationTargets` (`§3b-cond`, zero global instances) & `qou_qk25_reconciliation_capstone`:**
   Isolates the exact three open derivation targets of `#19238` §4.7 (`selected = "none"`):
   (i) declared bar-character of the `M_R` operator, (ii) proved map `k_R ↦ n` into `N70`,
   (iii) non-empirical termination principle.

-- Ref: [leitner2026-qk25] docs/audits/2026-12-25-kr14-and-f19-fit-audit.md (#19238, #19250).
-- Ref: [leitner2026-reconcile] docs/audits/2026-12-25-qou-qk25-kr14-f19-reconciliation.md.
-/

set_option autoImplicit false

namespace QOU.StandardModel.QouQk25KR14F19ReconciliationBridge

open QOU.StandardModel.F2F6BringCeilingAndDoubletSeesaw

/-! ## §0. Shared Definitions & Pure `[CommRing R]` Bar-Involution Algebra -/

section PureCommRing

variable {R : Type*} [CommRing R]

/-- Sweedler step `w(q) = q² - 1`. -/
def sweedlerStep (q : R) : R := q ^ 2 - 1

/-- Gauge `SU(4)_C ⊃ U(1)_{B-L}` Cartan-subgroup threshold inequality `M_R ≤ M_4C`. -/
def GaugeSU4Reading [LE R] (MR M4C : R) : Prop := MR ≤ M4C

/-- Pati–Salam geometric-mean lock `M_4C² = M_Z M_R` (withdrawn by PR `#15476`). -/
def GeometricMeanLock (MZ MR M4C : R) : Prop := M4C ^ 2 = MZ * MR

/-- PR `#15476` Option A reading: Pati–Salam unification sits at `M_4C = M_U > M_R`
with no separate Pati–Salam stage below `M_R`. -/
def OptionAMUReading [LT R] (MR M4C MU : R) : Prop := M4C = MU ∧ MR < MU

/-- **Theorem 6 (`qou_qk25_bar_involution_fixes_at_most_parity`):**
Over every `[CommRing R]` with `q * qi = 1`, the `N32` bar involution `q ↔ qi` scales the
Sweedler step `w = q² - 1` by `-qi²`, so:
1. `w(qi) = -(qi²) · w(q)`;
2. Every EVEN rung `2 m` obeys `w(qi)^(2m) = qi^(4m) · w(q)^(2m)` (uniform sign `+1` across
   ALL even integers `0, 2, 4, 6, 8, 10, 12, 14, ...`);
3. Every ODD rung `2 m + 1` obeys `w(qi)^(2m+1) = -(qi^(4m+2) · w(q)^(2m+1))` (uniform sign `-1`
   across ALL odd integers `1, 3, 5, ..., 15, ...`).
Hence bar-involution parity fixes at most `k mod 2` and can never distinguish `k_R = 14` from
any other even integer. -/
theorem qou_qk25_bar_involution_fixes_at_most_parity
    {q qi : R} (hinv : q * qi = 1) (m : ℕ) :
    sweedlerStep qi = -(qi ^ 2) * sweedlerStep q ∧
    sweedlerStep qi ^ (2 * m) = qi ^ (4 * m) * sweedlerStep q ^ (2 * m) ∧
    sweedlerStep qi ^ (2 * m + 1) = -(qi ^ (4 * m + 2) * sweedlerStep q ^ (2 * m + 1)) := by
  have hw : sweedlerStep qi = -(qi ^ 2) * sweedlerStep q := by
    unfold sweedlerStep
    have h2 : q ^ 2 * qi ^ 2 = 1 := by rw [← mul_pow, hinv, one_pow]
    linear_combination h2
  have heven : sweedlerStep qi ^ (2 * m) = qi ^ (4 * m) * sweedlerStep q ^ (2 * m) := by
    rw [hw, mul_pow]
    have hneg : (-(qi ^ 2)) ^ (2 * m) = qi ^ (4 * m) := by
      calc
        (-(qi ^ 2)) ^ (2 * m) = ((-(qi ^ 2)) ^ 2) ^ m := by rw [pow_mul]
        _ = (qi ^ 4) ^ m := by ring
        _ = qi ^ (4 * m) := by rw [← pow_mul]
    rw [hneg]
  have hodd : sweedlerStep qi ^ (2 * m + 1) =
      -(qi ^ (4 * m + 2) * sweedlerStep q ^ (2 * m + 1)) := by
    rw [pow_succ (sweedlerStep qi) (2 * m), pow_succ (sweedlerStep q) (2 * m), heven, hw]
    have hexp : qi ^ (4 * m) * qi ^ 2 = qi ^ (4 * m + 2) := by rw [← pow_add]
    calc
      qi ^ (4 * m) * sweedlerStep q ^ (2 * m) * (-(qi ^ 2) * sweedlerStep q)
          = -((qi ^ (4 * m) * qi ^ 2) * (sweedlerStep q ^ (2 * m) * sweedlerStep q)) := by ring
      _ = -(qi ^ (4 * m + 2) * (sweedlerStep q ^ (2 * m) * sweedlerStep q)) := by rw [hexp]
  exact ⟨hw, heven, hodd⟩

end PureCommRing

/-! ## §1. Ordered-Ring Contradiction, Dichotomy, Knife-Edge & Decoupling Theorems -/

section OrderedReconciliation

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma pow_pos_of_pos {a : R} (ha : 0 < a) : ∀ n : ℕ, 0 < a ^ n
  | 0 => by simp [zero_lt_one]
  | n + 1 => by rw [pow_succ]; exact mul_pos (pow_pos_of_pos ha n) ha

private lemma pow_nonneg_of_nonneg {a : R} (ha : 0 ≤ a) : ∀ n : ℕ, 0 ≤ a ^ n
  | 0 => by simp
  | n + 1 => by rw [pow_succ]; exact mul_nonneg (pow_nonneg_of_nonneg ha n) ha

private lemma pow_strict_anti_of_unit {w : R} (hw0 : 0 < w) (hw1 : w < 1) :
    ∀ {a b : ℕ}, a < b → w ^ b < w ^ a := by
  intro a b hab
  induction b with
  | zero => omega
  | succ n ih =>
    have hstep : w ^ (n + 1) < w ^ n := by
      rw [pow_succ]
      have hwn : 0 < w ^ n := pow_pos_of_pos hw0 n
      have hmul : w ^ n * w < w ^ n * 1 := mul_lt_mul_of_pos_left hw1 hwn
      simpa using hmul
    rcases Nat.lt_succ_iff_lt_or_eq.mp hab with hlt | rfl
    · exact lt_trans hstep (ih hlt)
    · exact hstep

private lemma pow_strict_mono_of_gt_one {q : R} (hq1 : 1 < q) :
    ∀ {a b : ℕ}, a < b → q ^ a < q ^ b := by
  intro a b hab
  have hq0 : 0 < q := lt_trans zero_lt_one hq1
  induction b with
  | zero => omega
  | succ n ih =>
    have hstep : q ^ n < q ^ (n + 1) := by
      rw [pow_succ]
      have hqn : 0 < q ^ n := pow_pos_of_pos hq0 n
      have hmul : q ^ n * 1 < q ^ n * q := mul_lt_mul_of_pos_left hq1 hqn
      simpa using hmul
    rcases Nat.lt_succ_iff_lt_or_eq.mp hab with hlt | rfl
    · exact lt_trans (ih hlt) hstep
    · exact hstep

private lemma pow_le_pow_of_le {a b : R} (ha : 0 ≤ a) (hab : a ≤ b) :
    ∀ n : ℕ, a ^ n ≤ b ^ n
  | 0 => by simp
  | n + 1 => by
    have ih := pow_le_pow_of_le ha hab n
    have han : 0 ≤ a ^ n := pow_nonneg_of_nonneg ha n
    rw [pow_succ, pow_succ]
    exact le_trans (mul_le_mul_of_nonneg_right ih ha) (mul_le_mul_of_nonneg_left hab (le_trans han ih))

private lemma bringDenom_strict_anti {q qi : R} (hinv : q * qi = 1) (hq1 : 1 < q)
    {a b : ℕ} (hab : a < b) :
    bringDenom q qi b < bringDenom q qi a := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq1
  have hqi0 : 0 < qi := by
    rcases le_or_gt qi 0 with hle | hpos
    · have h1 : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq0) hle
      rw [hinv] at h1
      linarith [zero_lt_one (α := R)]
    · exact hpos
  have hqi1 : qi < 1 := by
    have h1 : 1 * qi < q * qi := mul_lt_mul_of_pos_right hq1 hqi0
    rw [one_mul, hinv] at h1
    exact h1
  have hh : 0 < q - qi := by linarith
  have hpow : q ^ a < q ^ b := pow_strict_mono_of_gt_one hq1 hab
  have hmul : (q - qi) * q ^ a < (q - qi) * q ^ b := mul_lt_mul_of_pos_left hpow hh
  unfold bringDenom
  linarith

/-- **Theorem 1 (`qou_qk25_gauge_patisalam_geometric_mean_contradiction`):**
Exact proof of Structural Conflict **X** (`qou-qk25` / `#19238`):
Over every ordered commutative ring with `0 < M_Z < M_R` and `0 < M_4C`:
1. The Pati–Salam geometric-mean lock `M_4C² = M_Z M_R` forces `M_4C < M_R` strictly;
2. Therefore `M_4C² = M_Z M_R` and the gauge Cartan-subgroup inequality `M_R ≤ M_4C`
   (`U(1)_{B-L} ⊂ SU(4)_C`) are unconditionally mutually inconsistent (`False`). -/
theorem qou_qk25_gauge_patisalam_geometric_mean_contradiction
    {MZ MR M4C : R} (hMZ : 0 < MZ) (hZR : MZ < MR) (hM4C : 0 < M4C)
    (hGM : GeometricMeanLock MZ MR M4C) :
    M4C < MR ∧ ¬ GaugeSU4Reading MR M4C := by
  have hMR : 0 < MR := lt_trans hMZ hZR
  have hsq : M4C ^ 2 < MR ^ 2 := by
    have hmul : MZ * MR < MR * MR := mul_lt_mul_of_pos_right hZR hMR
    unfold GeometricMeanLock at hGM
    rw [hGM, sq]
    exact hmul
  have hlt : M4C < MR := by
    rcases lt_or_ge M4C MR with h | hge
    · exact h
    · have hge2 : MR ^ 2 ≤ M4C ^ 2 := by
        rw [sq, sq]
        exact le_trans (mul_le_mul_of_nonneg_left hge (le_of_lt hMR))
          (mul_le_mul_of_nonneg_right hge (le_of_lt hM4C))
      linarith
  exact ⟨hlt, fun hG => not_lt_of_ge hG hlt⟩

/-- **Theorem 2 (`qou_qk25_sweedler_rung_parity_vs_gauge_order_contradiction`):**
On any Sweedler scale ladder `M(k) · w^k = M_Z` (`0 < M_Z`, `0 < w < 1`):
1. Strict order equivalence: `M₁ < M₂ ↔ k₁ < k₂` and `M₁ ≤ M₂ ↔ k₁ ≤ k₂`;
2. Universal `k`-free geometric-mean characterization: `M(k_4C)² = M_Z M(k_R) ↔ 2 k_4C = k_R`
   (holding for EVERY `(k, 2k)` — proving `#18945` Thm 2.3 selects no integer);
3. Exact natural-number no-go: `(2 k_4C = k_R ∧ k_R ≤ k_4C) ↔ (k_R = 0 ∧ k_4C = 0)`, so NO
   positive rung pair `(k_4C, k_R)` with `1 ≤ k_R` can satisfy both geometric mean and gauge
   `SU(4)_C` ordering `M_4C ≥ M_R`. -/
theorem qou_qk25_sweedler_rung_parity_vs_gauge_order_contradiction
    {MZ w M1 M2 : R} (hMZ : 0 < MZ) (hw0 : 0 < w) (hw1 : w < 1)
    {k1 k2 : ℕ} (h1 : M1 * w ^ k1 = MZ) (h2 : M2 * w ^ k2 = MZ) :
    (M1 < M2 ↔ k1 < k2) ∧
    (M1 ≤ M2 ↔ k1 ≤ k2) ∧
    (GeometricMeanLock MZ M2 M1 ↔ 2 * k1 = k2) ∧
    ((2 * k1 = k2 ∧ k2 ≤ k1) ↔ (k2 = 0 ∧ k1 = 0)) := by
  have hw1p : 0 < w ^ k1 := pow_pos_of_pos hw0 k1
  have hw2p : 0 < w ^ k2 := pow_pos_of_pos hw0 k2
  have hM1p : 0 < M1 := by
    rcases le_or_gt M1 0 with hle | hpos
    · have := mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt hw1p); linarith
    · exact hpos
  have hM2p : 0 < M2 := by
    rcases le_or_gt M2 0 with hle | hpos
    · have := mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt hw2p); linarith
    · exact hpos
  have hlt_iff : M1 < M2 ↔ k1 < k2 := by
    constructor
    · intro hM
      rcases lt_or_ge k1 k2 with h | hge
      · exact h
      · have hwp : w ^ k1 ≤ w ^ k2 := by
          rcases lt_or_eq_of_le hge with hgt | heq
          · exact le_of_lt (pow_strict_anti_of_unit hw0 hw1 hgt)
          · rw [heq]
        have hmul1 : M1 * w ^ k1 < M2 * w ^ k1 := mul_lt_mul_of_pos_right hM hw1p
        have hmul2 : M2 * w ^ k1 ≤ M2 * w ^ k2 := mul_le_mul_of_nonneg_left hwp (le_of_lt hM2p)
        linarith
    · intro hk
      have hwp : w ^ k2 < w ^ k1 := pow_strict_anti_of_unit hw0 hw1 hk
      rcases lt_or_ge M1 M2 with h | hge
      · exact h
      · have hmul1 : M2 * w ^ k2 < M2 * w ^ k1 := mul_lt_mul_of_pos_left hwp hM2p
        have hmul2 : M2 * w ^ k1 ≤ M1 * w ^ k1 := mul_le_mul_of_nonneg_right hge (le_of_lt hw1p)
        linarith
  have hle_iff : M1 ≤ M2 ↔ k1 ≤ k2 := by
    constructor
    · intro hM
      rcases le_or_gt k1 k2 with h | hgt
      · exact h
      · have hwp : w ^ k1 < w ^ k2 := pow_strict_anti_of_unit hw0 hw1 hgt
        have hmul1 : M1 * w ^ k1 < M1 * w ^ k2 := mul_lt_mul_of_pos_left hwp hM1p
        have hmul2 : M1 * w ^ k2 ≤ M2 * w ^ k2 := mul_le_mul_of_nonneg_right hM (le_of_lt hw2p)
        linarith
    · intro hk
      rcases lt_or_eq_of_le hk with hlt | rfl
      · exact le_of_lt (hlt_iff.mpr hlt)
      · have hdiff : (M1 - M2) * w ^ k1 = 0 := by linear_combination h1 - h2
        rcases lt_trichotomy M1 M2 with hlt | heq | hgt
        · exact le_of_lt hlt
        · exact le_of_eq heq
        · have : 0 < (M1 - M2) * w ^ k1 := mul_pos (by linarith) hw1p
          linarith
  have hgm_iff : GeometricMeanLock MZ M2 M1 ↔ 2 * k1 = k2 := by
    unfold GeometricMeanLock
    have hpow_eq : M1 ^ 2 * w ^ (2 * k1) = MZ ^ 2 := by
      have : w ^ (2 * k1) = (w ^ k1) ^ 2 := by rw [mul_comm, pow_mul]
      rw [this, ← mul_pow, h1]
    have hprod_eq : (MZ * M2) * w ^ k2 = MZ ^ 2 := by
      calc
        MZ * M2 * w ^ k2 = MZ * (M2 * w ^ k2) := by ring
        _ = MZ * MZ := by rw [h2]
        _ = MZ ^ 2 := by ring
    constructor
    · intro hgm
      have hEq : (MZ * M2) * w ^ (2 * k1) = (MZ * M2) * w ^ k2 := by
        calc
          MZ * M2 * w ^ (2 * k1) = M1 ^ 2 * w ^ (2 * k1) := by rw [← hgm]
          _ = MZ ^ 2 := hpow_eq
          _ = MZ * M2 * w ^ k2 := hprod_eq.symm
      have hpos : 0 < MZ * M2 := mul_pos hMZ hM2p
      rcases lt_trichotomy (2 * k1) k2 with hlt | heq | hgt
      · have hwp : w ^ k2 < w ^ (2 * k1) := pow_strict_anti_of_unit hw0 hw1 hlt
        have := mul_lt_mul_of_pos_left hwp hpos
        linarith
      · exact heq
      · have hwp : w ^ (2 * k1) < w ^ k2 := pow_strict_anti_of_unit hw0 hw1 hgt
        have := mul_lt_mul_of_pos_left hwp hpos
        linarith
    · intro hk
      rw [hk] at hpow_eq
      have hdiff : (M1 ^ 2 - MZ * M2) * w ^ k2 = 0 := by linear_combination hpow_eq - hprod_eq
      rcases lt_trichotomy (M1 ^ 2) (MZ * M2) with hlt | heq | hgt
      · have : (M1 ^ 2 - MZ * M2) * w ^ k2 < 0 := mul_neg_of_neg_of_pos (by linarith) hw2p
        linarith
      · exact heq
      · have : 0 < (M1 ^ 2 - MZ * M2) * w ^ k2 := mul_pos (by linarith) hw2p
        linarith
  have hnat : (2 * k1 = k2 ∧ k2 ≤ k1) ↔ (k2 = 0 ∧ k1 = 0) := by omega
  exact ⟨hlt_iff, hle_iff, hgm_iff, hnat⟩

/-- **Theorem 3 (`qou_qk25_f19_gauge_vs_clebsch_dichotomy`):**
Exact refutation of `#18966`'s contradictory `F19` register text:
1. Under gauge `SU(4)_C` (`M_R ≤ M_4C`) with `0 < M_Z < M_R` and `0 < M_4C`, the geometric-mean
   lock `M_4C² = M_Z M_R` is impossible;
2. Under PR `#15476` Option A (`M_4C = M_U > M_R`), gauge `SU(4)_C` holds consistently AND the
   geometric-mean lock fails strictly (`M_4C² ≠ M_Z M_R`), matching ledger row 26 (`y_b = y_τ`
   at `M_U = Λ_EWB`, no separate Pati–Salam stage below `M_R`). -/
theorem qou_qk25_f19_gauge_vs_clebsch_dichotomy
    {MZ MR M4C MU : R} (hMZ : 0 < MZ) (hZR : MZ < MR) :
    (0 < M4C → ¬ (GaugeSU4Reading MR M4C ∧ GeometricMeanLock MZ MR M4C)) ∧
    (OptionAMUReading MR M4C MU →
      GaugeSU4Reading MR M4C ∧ ¬ GeometricMeanLock MZ MR M4C) := by
  refine ⟨?_, ?_⟩
  · rintro hM4C ⟨hG, hGM⟩
    exact (qou_qk25_gauge_patisalam_geometric_mean_contradiction hMZ hZR hM4C hGM).2 hG
  · rintro ⟨hEq, hRU⟩
    have hM4C : 0 < M4C := by
      have hMR : 0 < MR := lt_trans hMZ hZR
      rw [hEq]
      exact lt_trans hMR hRU
    have hG : GaugeSU4Reading MR M4C := by
      unfold GaugeSU4Reading
      rw [hEq]
      exact le_of_lt hRU
    exact ⟨hG, fun hGM =>
      (qou_qk25_gauge_patisalam_geometric_mean_contradiction hMZ hZR hM4C hGM).2 hG⟩

/-- **Theorem 4 (`qou_qk25_optionA_e871_decoupling_bound`):**
Under PR `#15476` Option A (`M_4C = M_U`), whenever `0 < M_7` and `10⁹ M_7 ≤ M_U` (satisfied at
`M_U ≈ 10¹⁶ GeV`, `M_7 ≈ 2.5 × 10⁶ GeV`, ratio `≈ 4 × 10⁹`), the quartic vector-leptoquark
`K_L → μ e` suppression satisfies `10³⁶ M_7⁴ ≤ M_U⁴` — decoupling E871 by `≥ 10³⁶×` and removing
any E871 constraint on `k_R`. -/
theorem qou_qk25_optionA_e871_decoupling_bound
    {M7 MU : R} (hM7 : 0 < M7) (hratio : (10 : R) ^ 9 * M7 ≤ MU) :
    (10 : R) ^ 36 * M7 ^ 4 ≤ MU ^ 4 := by
  have hnonneg : (0 : R) ≤ (10 : R) ^ 9 * M7 := by
    have h10 : (0 : R) ≤ (10 : R) ^ 9 := by norm_num
    exact mul_nonneg h10 (le_of_lt hM7)
  have h4 := pow_le_pow_of_le hnonneg hratio 4
  have hrew : ((10 : R) ^ 9 * M7) ^ 4 = (10 : R) ^ 36 * M7 ^ 4 := by ring
  rw [hrew] at h4
  exact h4

/-- **Theorem 5 (`qou_qk25_n70_ceiling_is_15_and_knife_edge_sign_flip`):**
Exact ring-first proof of `#19238` §2.1:
1. On the proton-pinned bracket `1109978 ≤ 10⁶ q ≤ 1109979`, `0 < bringDenom q qi k ↔ k ≤ 15`
   (so WITHOUT the withdrawn `F19` evenness lock, the maximal pole-safe `N70` rung is **`15`**,
   NOT `14`);
2. **Exact 6th-decimal knife-edge sign flip:** at `10⁶ q = 1109979` (`D₁₅ > 0`), shifting `q` up
   by just `10⁻⁶` (`+0.90 ppm`, `+1.42 ppm` above `q₀`) to `10⁶ q = 1109980` flips the sign to
   `D₁₅ < 0` strictly!
3. By contrast, `D₁₄ > 0` across the wide bracket `1106 ≤ 1000 q ≤ 1114` (`±4000 ppm`) and
   `D₁₆ < 0` for every `1106 ≤ 1000 q`. -/
theorem qou_qk25_n70_ceiling_is_15_and_knife_edge_sign_flip :
    (∀ q qi : R, q * qi = 1 → (1109978 : R) ≤ 10 ^ 6 * q → 10 ^ 6 * q ≤ 1109979 →
      (∀ k : ℕ, 0 < bringDenom q qi k ↔ k ≤ 15)) ∧
    (∀ q qi : R, q * qi = 1 → (10 : R) ^ 6 * q = 1109979 → 0 < bringDenom q qi 15) ∧
    (∀ q qi : R, q * qi = 1 → (10 : R) ^ 6 * q = 1109980 → bringDenom q qi 15 < 0) ∧
    (∀ q qi : R, q * qi = 1 → (1106 : R) ≤ 1000 * q → 1000 * q ≤ 1114 →
      0 < bringDenom q qi 14 ∧ bringDenom q qi 16 < 0) := by
  have hD15_pos_of_le : ∀ q qi : R, q * qi = 1 → (1 : R) < q → 10 ^ 6 * q ≤ 1109979 →
      0 < bringDenom q qi 15 := by
    intro q qi hinv hq1 hqhi
    have hq0 : 0 < q := lt_trans zero_lt_one hq1
    have hpow17 : (10 ^ 6 * q) ^ 17 ≤ (1109979 : R) ^ 17 :=
      pow_le_pow_of_le (by linarith) hqhi 17
    have hpow15 : (10 ^ 6 : R) ^ 15 ≤ (10 ^ 6 * q) ^ 15 :=
      pow_le_pow_of_le (by norm_num) (by linarith) 15
    -- Clear by (10^6)^17 * q * D_15(q) = (10^6)^16*(10^6 q) + (10^6)^2*(10^6 q)^15 - (10^6 q)^17
    -- Since q > 1, we need tighter lower bound on q^15; pass q >= 1109978/10^6 below.
    -- Actually even easier: for q <= 1109979/10^6, D_15(q) >= D_15(1109979/10^6) by monotonicity!
    -- Wait: check monotonicity of D_15(q) = 1 - (q - qi) q^15 = 1 - q^16 + q^14!
    -- Wait: q^16 - q^14 = q^14 (q^2 - 1) is strictly INCREASING in q for q > 1!
    -- So q <= u => q^14 (q^2 - 1) <= u^14 (u^2 - 1)!
    have hu14 : (10 ^ 6 * q) ^ 14 ≤ (1109979 : R) ^ 14 :=
      pow_le_pow_of_le (by linarith) hqhi 14
    have hu2 : (10 ^ 6 * q) ^ 2 - (10 ^ 6 : R) ^ 2 ≤ (1109979 : R) ^ 2 - (10 ^ 6 : R) ^ 2 := by
      have hsq : (10 ^ 6 * q) ^ 2 ≤ (1109979 : R) ^ 2 :=
        pow_le_pow_of_le (by linarith) hqhi 2
      linarith
    have hq2pos : (0 : R) ≤ (10 ^ 6 * q) ^ 2 - (10 ^ 6 : R) ^ 2 := by
      have hsq1 : (10 ^ 6 : R) ^ 2 ≤ (10 ^ 6 * q) ^ 2 :=
        pow_le_pow_of_le (by norm_num) (by linarith) 2
      linarith
    have hq14pos : (0 : R) ≤ (10 ^ 6 * q) ^ 14 := le_of_lt (pow_pos_of_pos (by linarith) 14)
    have hprod : (10 ^ 6 * q) ^ 14 * ((10 ^ 6 * q) ^ 2 - (10 ^ 6 : R) ^ 2) ≤
        (1109979 : R) ^ 14 * ((1109979 : R) ^ 2 - (10 ^ 6 : R) ^ 2) := by
      exact le_trans (mul_le_mul_of_nonneg_right hu14 hq2pos)
        (mul_le_mul_of_nonneg_left hu2 (by norm_num))
    have hnum : (1109979 : R) ^ 14 * ((1109979 : R) ^ 2 - (10 ^ 6 : R) ^ 2) <
        ((10 : R) ^ 6) ^ 16 := by norm_num
    have hcleard : ((10 : R) ^ 6) ^ 16 * bringDenom q qi 15 =
        ((10 : R) ^ 6) ^ 16 - (10 ^ 6 * q) ^ 14 * ((10 ^ 6 * q) ^ 2 - (10 ^ 6 : R) ^ 2) := by
      unfold bringDenom
      have hqinv14 : (q - qi) * q ^ 15 = q ^ 14 * (q ^ 2 - 1) := by
        linear_combination -(q ^ 14 * hinv)
      rw [hqinv14]
      ring
    have hpos_scaled : 0 < ((10 : R) ^ 6) ^ 16 * bringDenom q qi 15 := by
      rw [hcleard]; linarith
    have hscale : (0 : R) < ((10 : R) ^ 6) ^ 16 := by norm_num
    rcases le_or_gt (bringDenom q qi 15) 0 with hle | hpos
    · have := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hscale) hle; linarith
    · exact hpos
  have hD15_neg_at_80 : ∀ q qi : R, q * qi = 1 → (10 : R) ^ 6 * q = 1109980 →
      bringDenom q qi 15 < 0 := by
    intro q qi hinv hqeq
    have hcleard : ((10 : R) ^ 6) ^ 16 * bringDenom q qi 15 =
        ((10 : R) ^ 6) ^ 16 - (10 ^ 6 * q) ^ 14 * ((10 ^ 6 * q) ^ 2 - (10 ^ 6 : R) ^ 2) := by
      unfold bringDenom
      have hqinv14 : (q - qi) * q ^ 15 = q ^ 14 * (q ^ 2 - 1) := by
        linear_combination -(q ^ 14 * hinv)
      rw [hqinv14]
      ring
    rw [hqeq] at hcleard
    have hneg_scaled : ((10 : R) ^ 6) ^ 16 * bringDenom q qi 15 < 0 := by
      rw [hcleard]; norm_num
    have hscale : (0 : R) < ((10 : R) ^ 6) ^ 16 := by norm_num
    rcases lt_or_ge (bringDenom q qi 15) 0 with hlt | hge
    · exact hlt
    · have := mul_nonneg (le_of_lt hscale) hge; linarith
  have hD16_neg_of_ge : ∀ q qi : R, q * qi = 1 → (1106 : R) ≤ 1000 * q →
      bringDenom q qi 16 < 0 := by
    intro q qi hinv hqlo
    have hq15 : (1106 : R) ^ 15 ≤ (1000 * q) ^ 15 :=
      pow_le_pow_of_le (by norm_num) hqlo 15
    have hq2 : (1106 : R) ^ 2 - (1000 : R) ^ 2 ≤ (1000 * q) ^ 2 - (1000 : R) ^ 2 := by
      have hsq : (1106 : R) ^ 2 ≤ (1000 * q) ^ 2 :=
        pow_le_pow_of_le (by norm_num) hqlo 2
      linarith
    have hprod : (1106 : R) ^ 15 * ((1106 : R) ^ 2 - (1000 : R) ^ 2) ≤
        (1000 * q) ^ 15 * ((1000 * q) ^ 2 - (1000 : R) ^ 2) := by
      exact le_trans (mul_le_mul_of_nonneg_right hq15 (by norm_num))
        (mul_le_mul_of_nonneg_left hq2 (le_of_lt (pow_pos_of_pos (by linarith) 15)))
    have hnum : ((1000 : R)) ^ 17 < (1106 : R) ^ 15 * ((1106 : R) ^ 2 - (1000 : R) ^ 2) := by
      norm_num
    have hcleard : (1000 : R) ^ 17 * bringDenom q qi 16 =
        (1000 : R) ^ 17 - (1000 * q) ^ 15 * ((1000 * q) ^ 2 - (1000 : R) ^ 2) := by
      unfold bringDenom
      have hqinv15 : (q - qi) * q ^ 16 = q ^ 15 * (q ^ 2 - 1) := by
        linear_combination -(q ^ 15 * hinv)
      rw [hqinv15]
      ring
    have hneg_scaled : (1000 : R) ^ 17 * bringDenom q qi 16 < 0 := by
      rw [hcleard]; linarith
    have hscale : (0 : R) < (1000 : R) ^ 17 := by norm_num
    rcases lt_or_ge (bringDenom q qi 16) 0 with hlt | hge
    · exact hlt
    · have := mul_nonneg (le_of_lt hscale) hge; linarith
  have hD14_pos_of_le : ∀ q qi : R, q * qi = 1 → (1 : R) < q → 1000 * q ≤ 1114 →
      0 < bringDenom q qi 14 := by
    intro q qi hinv hq1 hqhi
    have hq13 : (1000 * q) ^ 13 ≤ (1114 : R) ^ 13 :=
      pow_le_pow_of_le (by linarith) hqhi 13
    have hq2 : (1000 * q) ^ 2 - (1000 : R) ^ 2 ≤ (1114 : R) ^ 2 - (1000 : R) ^ 2 := by
      have hsq : (1000 * q) ^ 2 ≤ (1114 : R) ^ 2 :=
        pow_le_pow_of_le (by linarith) hqhi 2
      linarith
    have hq2pos : (0 : R) ≤ (1000 * q) ^ 2 - (1000 : R) ^ 2 := by
      have hsq1 : (1000 : R) ^ 2 ≤ (1000 * q) ^ 2 :=
        pow_le_pow_of_le (by norm_num) (by linarith) 2
      linarith
    have hprod : (1000 * q) ^ 13 * ((1000 * q) ^ 2 - (1000 : R) ^ 2) ≤
        (1114 : R) ^ 13 * ((1114 : R) ^ 2 - (1000 : R) ^ 2) := by
      exact le_trans (mul_le_mul_of_nonneg_right hq13 hq2pos)
        (mul_le_mul_of_nonneg_left hq2 (by norm_num))
    have hnum : (1114 : R) ^ 13 * ((1114 : R) ^ 2 - (1000 : R) ^ 2) < (1000 : R) ^ 15 := by
      norm_num
    have hcleard : (1000 : R) ^ 15 * bringDenom q qi 14 =
        (1000 : R) ^ 15 - (1000 * q) ^ 13 * ((1000 * q) ^ 2 - (1000 : R) ^ 2) := by
      unfold bringDenom
      have hqinv13 : (q - qi) * q ^ 14 = q ^ 13 * (q ^ 2 - 1) := by
        linear_combination -(q ^ 13 * hinv)
      rw [hqinv13]
      ring
    have hpos_scaled : 0 < (1000 : R) ^ 15 * bringDenom q qi 14 := by
      rw [hcleard]; linarith
    have hscale : (0 : R) < (1000 : R) ^ 15 := by norm_num
    rcases le_or_gt (bringDenom q qi 14) 0 with hle | hpos
    · have := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hscale) hle; linarith
    · exact hpos
  refine ⟨?_, ?_, hD15_neg_at_80, ?_⟩
  · intro q qi hinv hqlo hqhi k
    have hq1 : (1 : R) < q := by linarith
    have h15 : 0 < bringDenom q qi 15 := hD15_pos_of_le q qi hinv hq1 hqhi
    have h16 : bringDenom q qi 16 < 0 := hD16_neg_of_ge q qi hinv (by linarith)
    constructor
    · intro hpos
      rcases le_or_gt k 15 with hle | hgt
      · exact hle
      · have hle16 : 16 ≤ k := hgt
        rcases lt_or_eq_of_le hle16 with hlt16 | rfl
        · have := bringDenom_strict_anti hinv hq1 hlt16; linarith
        · linarith
    · intro hle
      rcases lt_or_eq_of_le hle with hlt15 | rfl
      · exact lt_trans h15 (bringDenom_strict_anti hinv hq1 hlt15)
      · exact h15
  · intro q qi hinv hqeq
    exact hD15_pos_of_le q qi hinv (by linarith) (le_of_eq hqeq)
  · intro q qi hinv hqlo hqhi
    exact ⟨hD14_pos_of_le q qi hinv (by linarith) hqhi, hD16_neg_of_ge q qi hinv hqlo⟩

/-- **Theorem 7 (`qou_qk25_preserved_pure_ring_facts`):**
Explicitly isolates the pure-ring theorems that DO stand unconditionally after conceding
`qou-qk25` (`#19238`):
1. Imported `F2F6BringCeilingAndDoubletSeesaw.f2_n70_even_rung_ceiling_k4c_le_7` (`0 < D_{2k} ↔ k ≤ 7`
   as a pure theorem about `bringDenom`, without asserting `k_R = 14` is derived from structure alone);
2. `#19222` Part B negative result (zero empirical inputs): on `23249 ≤ 100000 dL ≤ 23250` and
   `40437 ≤ 10000 tF ≤ 40438`, NO integer UV Sweedler rung `kU : ℕ` satisfies
   `(65 * 14 + 44 * kU) * dL = 109 * tF` (`1878 dL < 109 tF < 1922 dL`). -/
theorem qou_qk25_preserved_pure_ring_facts
    {q qi dL tF : R} (hinv : q * qi = 1)
    (hqlo : (1106 : R) ≤ 1000 * q) (hqhi : 100 * q ≤ (111 : R))
    (hdL_lo : 23249 ≤ 100000 * dL) (hdL_hi : 100000 * dL ≤ 23250)
    (htF_lo : 40437 ≤ 10000 * tF) (htF_hi : 10000 * tF ≤ 40438) :
    (∀ k : ℕ, 0 < bringDenom q qi (2 * k) ↔ k ≤ 7) ∧
    (1878 * dL < 109 * tF ∧ 109 * tF < 1922 * dL) ∧
    (∀ kU : ℕ, (65 * (14 : R) + 44 * (kU : R)) * dL ≠ 109 * tF) := by
  have hf2 := f2_n70_even_rung_ceiling_k4c_le_7 q qi hinv hqlo hqhi
  have hlo : 1878 * dL < 109 * tF := by linarith
  have hhi : 109 * tF < 1922 * dL := by linarith
  have hdL_pos : 0 < dL := by linarith
  have hno_kU : ∀ kU : ℕ, (65 * (14 : R) + 44 * (kU : R)) * dL ≠ 109 * tF := by
    intro kU heq
    rcases le_or_gt kU 22 with hle | hgt
    · have hkR : (kU : R) ≤ 22 := by exact_mod_cast hle
      have hcoeff : 65 * (14 : R) + 44 * (kU : R) ≤ 1878 := by linarith
      have hmul : (65 * (14 : R) + 44 * (kU : R)) * dL ≤ 1878 * dL :=
        mul_le_mul_of_nonneg_right hcoeff (le_of_lt hdL_pos)
      linarith
    · have hge23 : 23 ≤ kU := hgt
      have hkR : (23 : R) ≤ (kU : R) := by exact_mod_cast hge23
      have hcoeff : (1922 : R) ≤ 65 * (14 : R) + 44 * (kU : R) := by linarith
      have hmul : 1922 * dL ≤ (65 * (14 : R) + 44 * (kU : R)) * dL :=
        mul_le_mul_of_nonneg_right hcoeff (le_of_lt hdL_pos)
      linarith
  exact ⟨hf2.2.2.1, ⟨hlo, hhi⟩, hno_kU⟩

end OrderedReconciliation

/-! ## §2. Honest `§3b-cond` Reconciliation Premise (`selected = "none"`, Zero Global Instances) -/

section ReconciliationCapstone

/-- **`§3b-cond` Open Derivation Targets (`QouQk25OpenDerivationTargets`, zero global instances):**
Records the EXACT three missing structural links identified in `docs/audits/2026-12-25-kr14-and-f19-fit-audit.md`
§4.7 (`qou-qk25`, `fake_retirements = 0`, `fitted_parameters = 0`, `selected = "none"`):
1. `operator_bar_even`: a derived/declared bar-character for the `M_R` threshold operator forcing
   `kR` even (distinct from the withdrawn gauge-excluded `F19` geometric mean `M_4C² = M_Z M_R`);
2. `n70_index_map_pole_safe`: a proved structural map identifying the Sweedler exponent `kR` with
   the `N70` Bring resolvent index `n` (`0 < bringDenom q qi kR`);
3. `maximal_termination`: a non-empirical termination principle selecting the maximal pole-safe
   admissible rung (without appealing to E871, Planck/DESI, Davidson–Ibarra, Super-K, or PDG `α_s`).
None of these three premises is currently proved from first principles on `main`; therefore `F2`
stays honestly **Fit** until all three are derived. -/
structure QouQk25OpenDerivationTargets
    (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi : R) (kR : ℕ) : Prop where
  hinv : q * qi = 1
  hqlo : (1109978 : R) ≤ 10 ^ 6 * q
  hqhi : 10 ^ 6 * q ≤ 1109979
  operator_bar_even : ∃ m : ℕ, kR = 2 * m
  n70_index_map_pole_safe : 0 < bringDenom q qi kR
  maximal_even_termination : ∀ j : ℕ, 0 < bringDenom q qi (2 * j) → 2 * j ≤ kR

/-- **Theorem 8 (`qou_qk25_reconciliation_capstone`):**
Complete, brutally honest reconciliation certificate for bean `qou-qk25`:
1. `(a)` Dropping `operator_bar_even`, maximal pole-safe termination on `N70` selects **`15`**
   (NOT `14`), sitting within `1.42 ppm` of the `D₁₅(1109980/10⁶) < 0` knife edge;
2. `(b)` Adding ALL THREE currently unproved targets of `QouQk25OpenDerivationTargets` yields
   `kR = 14` — proving explicitly where the conditional boundary sits (`selected = "none"` in
   unconditional QOU);
3. `(c)` Under PR `#15476` Option A (`M_4C = M_U > M_R`), gauge `SU(4)_C` holds consistently,
   the `F19` geometric mean is strictly refuted, and E871 decouples by `≥ 10³⁶×`. -/
theorem qou_qk25_reconciliation_capstone
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi MZ MR M4C MU M7 : R} {kR : ℕ}
    (hMZ : 0 < MZ) (hZR : MZ < MR) (hM7 : 0 < M7)
    (hOptA : OptionAMUReading MR M4C MU) (hE871 : (10 : R) ^ 9 * M7 ≤ MU)
    (hinv : q * qi = 1) (hqlo : (1109978 : R) ≤ 10 ^ 6 * q) (hqhi : 10 ^ 6 * q ≤ 1109979) :
    -- (1) Without parity, maximal pole-safe N70 rung is uniquely 15 (not 14)
    ((∀ k : ℕ, (0 < bringDenom q qi k ∧ ∀ j : ℕ, 0 < bringDenom q qi j → j ≤ k) ↔ k = 15)) ∧
    -- (2) Under all 3 conditional targets, kR = 14 (proving exact conditional dependence)
    (QouQk25OpenDerivationTargets R q qi kR → kR = 14) ∧
    -- (3) Option A cleanly resolves the gauge SU(4)_C vs F19 contradiction and decouples E871
    (GaugeSU4Reading MR M4C ∧ ¬ GeometricMeanLock MZ MR M4C ∧ (10 : R) ^ 36 * M7 ^ 4 ≤ MU ^ 4) := by
  have h15_iff := (qou_qk25_n70_ceiling_is_15_and_knife_edge_sign_flip (R := R)).1
    q qi hinv hqlo hqhi
  have huniq15 : ∀ k : ℕ, (0 < bringDenom q qi k ∧ ∀ j : ℕ, 0 < bringDenom q qi j → j ≤ k) ↔ k = 15 := by
    intro k
    constructor
    · rintro ⟨hk, hmax⟩
      have hle : k ≤ 15 := (h15_iff k).mp hk
      have hge : 15 ≤ k := hmax 15 ((h15_iff 15).mpr (le_refl 15))
      omega
    · rintro rfl
      refine ⟨(h15_iff 15).mpr (le_refl 15), fun j hj => (h15_iff j).mp hj⟩
  have hcond14 : QouQk25OpenDerivationTargets R q qi kR → kR = 14 := by
    intro P
    rcases P.operator_bar_even with ⟨m, hm⟩
    have hle15 : kR ≤ 15 := (h15_iff kR).mp P.n70_index_map_pole_safe
    have h14pos : 0 < bringDenom q qi (2 * 7) := (h15_iff 14).mpr (by norm_num)
    have hge14 : 2 * 7 ≤ kR := P.maximal_even_termination 7 h14pos
    omega
  have hdich := (qou_qk25_f19_gauge_vs_clebsch_dichotomy hMZ hZR).2 hOptA
  have hdec := qou_qk25_optionA_e871_decoupling_bound hM7 hE871
  exact ⟨huniq15, hcond14, ⟨hdich.1, hdich.2, hdec⟩⟩

end ReconciliationCapstone

end QOU.StandardModel.QouQk25KR14F19ReconciliationBridge
