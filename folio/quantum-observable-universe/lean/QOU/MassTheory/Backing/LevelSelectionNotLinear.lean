import Mathlib.Analysis.SpecialFunctions.Log.Base
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# Level selection is not linear

Backs `prop:level-selection-not-linear`.  The statement is conditional on the tower bound
of `prop:tower-geometric-lower-bound` (`c·r^k ≤ w(k)` for `k ≥ 3`, `r = √2 > 1`, `c = 1/30 > 0`;
proved for `w_std` as `QOU.Mass.WStd.wStd_geometric_from_three_of_sq_le`).  Here that bound is
an explicit hypothesis on `w : ℕ → ℝ` (no class), for any `r > 1`, `c > 0`.  Proved:

1. extensive binding `w(A) ≤ M·A` for all `A ≥ 1` is contradictory;
2. so is `w(A(A-1)/2) ≤ M·A` for all `A ≥ 3` (bond-count rule), and any rule with
   `A ≤ k(A)` on a tail;
3. for any selected level `k ≥ 3` with `w(k) ≤ M·A`: `k ≤ log_r((M/c)·A)`.

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/level-selection-not-linear.md
-/

namespace QOU.MassTheory.Backing.LevelSelectionNotLinear

/-- Geometric beats linear: for `r > 1`, every slope `K` and threshold `N`, some `A ≥ N`
has `K·A < r^A` (Bernoulli + Archimedes). -/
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

/-- Any rule with `A ≤ k(A)` on a tail `A ≥ A₀` is inconsistent with extensive binding. -/
theorem no_superlinear {w : ℕ → ℝ} {r c : ℝ} (hr : 1 < r) (hc : 0 < c)
    (hw : ∀ k, 3 ≤ k → c * r ^ k ≤ w k) (M : ℝ) (kA : ℕ → ℕ) (A₀ : ℕ)
    (hsuper : ∀ A, A₀ ≤ A → A ≤ kA A) (hext : ∀ A, A₀ ≤ A → w (kA A) ≤ M * (A : ℝ)) :
    False := by
  have hr0 : (0:ℝ) < r := by linarith
  obtain ⟨A, hAN, hlt⟩ := exists_linear_lt_pow hr (2 * (|M| + 1) / c) (max (max A₀ 1) 3)
  have hA0 : A₀ ≤ A := le_trans (le_trans (le_max_left _ _) (le_max_left _ _)) hAN
  have hA1 : 1 ≤ A := le_trans (le_trans (le_max_right _ _) (le_max_left _ _)) hAN
  have hA3 : 3 ≤ A := le_trans (le_max_right _ _) hAN
  have hApos : (0:ℝ) < (A:ℝ) := by exact_mod_cast hA1
  have hrpos : (0:ℝ) < r ^ A := pow_pos hr0 A
  have hmono : c * r ^ A ≤ c * r ^ (kA A) :=
    mul_le_mul_of_nonneg_left (pow_le_pow_right₀ hr.le (hsuper A hA0)) hc.le
  have hcombine : c * r ^ A ≤ M * (A:ℝ) :=
    hmono.trans ((hw (kA A) (hA3.trans (hsuper A hA0))).trans (hext A hA0))
  have hlt' : 2 * (|M| + 1) * (A:ℝ) < c * r ^ A := by
    rw [div_mul_eq_mul_div, div_lt_iff₀ hc] at hlt; linarith
  nlinarith [le_abs_self M, abs_nonneg M, mul_pos hc hrpos]

/-- **Proposition (`prop:level-selection-not-linear`).** -/
theorem level_selection_not_linear {w : ℕ → ℝ} {r c : ℝ} (hr : 1 < r) (hc : 0 < c)
    (hw : ∀ k, 3 ≤ k → c * r ^ k ≤ w k) :
    (∀ M : ℝ, (∀ A : ℕ, 1 ≤ A → w A ≤ M * (A : ℝ)) → False)
    ∧ (∀ M : ℝ, (∀ A : ℕ, 3 ≤ A → w (A * (A - 1) / 2) ≤ M * (A : ℝ)) → False)
    ∧ (∀ (M : ℝ) (A k : ℕ), 3 ≤ k → w k ≤ M * (A : ℝ) →
        (k : ℝ) ≤ Real.logb r ((M / c) * A)) := by
  refine ⟨fun M hext => no_superlinear hr hc hw M id 1 (fun _ _ => le_rfl) hext,
    fun M hext => no_superlinear hr hc hw M (fun A => A * (A - 1) / 2) 3 (fun A hA => ?_) hext,
    fun M A k hk hext => ?_⟩
  · have h2 : 2 ≤ A - 1 := by omega
    have : A * 2 ≤ A * (A - 1) := Nat.mul_le_mul_left A h2
    exact (Nat.le_div_iff_mul_le (by norm_num)).mpr this
  · have hb := (hw k hk).trans hext
    have hpow : 0 < r ^ k := pow_pos (by linarith) k
    have hle : r ^ k ≤ (M / c) * A := by
      rw [div_mul_eq_mul_div, le_div_iff₀ hc]; linarith
    rw [Real.le_logb_iff_rpow_le hr (hpow.trans_le hle), Real.rpow_natCast]
    exact hle

/-- The statement's constants: `r = √2`, `c = 1/30`. -/
theorem level_selection_not_linear_sqrt2 {w : ℕ → ℝ}
    (hw : ∀ k, 3 ≤ k → (1 / 30 : ℝ) * Real.sqrt 2 ^ k ≤ w k) :
    (∀ M : ℝ, (∀ A : ℕ, 1 ≤ A → w A ≤ M * (A : ℝ)) → False)
    ∧ (∀ M : ℝ, (∀ A : ℕ, 3 ≤ A → w (A * (A - 1) / 2) ≤ M * (A : ℝ)) → False)
    ∧ (∀ (M : ℝ) (A k : ℕ), 3 ≤ k → w k ≤ M * (A : ℝ) →
        (k : ℝ) ≤ Real.logb (Real.sqrt 2) ((M / (1 / 30)) * A)) :=
  level_selection_not_linear
    (by rw [show (1 : ℝ) = Real.sqrt 1 by simp]
        exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)) (by norm_num) hw

end QOU.MassTheory.Backing.LevelSelectionNotLinear
