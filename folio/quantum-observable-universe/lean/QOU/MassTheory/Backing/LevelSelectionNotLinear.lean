import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Algebra.Order.Ring.Pow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Level selection is not linear: the ordered-ring part

Backs `prop:level-selection-not-linear` (the bundled statement, with `r = √2` and the
logarithm, is `QOU.Transcendental.MassTheory.Backing.LevelSelectionNotLinear`).  The
statement is conditional on the tower bound of `prop:tower-geometric-lower-bound`
(`c·r^k ≤ w(k)` for `k ≥ 3`, `r = √2 > 1`, `c = 1/30 > 0`; proved for `w_std` as
`QOU.Mass.WStd.wStd_geometric_from_three_of_sq_le`).  Here that bound is an explicit
hypothesis on `w : ℕ → R`, for any archimedean ordered commutative ring `R`, any `r > 1`
and any `c > 0`.  Proved:

1. extensive binding `w(A) ≤ M·A` for all `A ≥ 1` is contradictory;
2. so is `w(A(A-1)/2) ≤ M·A` for all `A ≥ 3` (bond-count rule), and any rule with
   `A ≤ k(A)` on a tail;
3. for any selected level `k ≥ 3` with `w(k) ≤ M·A`: `c·r^k ≤ M·A`, i.e. `r^k ≤ (M/c)·A`
   (taking `log_r` of this is the one archimedean step, done over `ℝ`).

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/level-selection-not-linear.md
-/

namespace QOU.MassTheory.Backing.LevelSelectionNotLinear

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] [Archimedean R]

/-- Geometric beats linear: for `r > 1`, `c > 0`, every slope `K` and threshold `N`, some
`A ≥ N` has `K·A < c·r^A` (Bernoulli + Archimedes). -/
theorem exists_linear_lt_mul_pow {r c : R} (hr : 1 < r) (hc : 0 < c) (K : R) (N : ℕ) :
    ∃ A : ℕ, N ≤ A ∧ K * (A : R) < c * r ^ A := by
  have hd : (0 : R) < r - 1 := by linarith
  have hcd : 0 < c * (r - 1) ^ 2 := by positivity
  obtain ⟨m, hm⟩ := Archimedean.arch (2 * K) hcd
  rw [nsmul_eq_mul] at hm
  set n : ℕ := max m N + 1 with hn_def
  have hmn : (m : R) + 1 ≤ n := by
    have : m + 1 ≤ n := by omega
    exact_mod_cast this
  have hNn : N < n := by omega
  refine ⟨2 * n, by omega, ?_⟩
  have hnpos : (0 : R) < n := by
    have : 0 < n := by omega
    exact_mod_cast this
  have hK : 2 * K < n * (c * (r - 1) ^ 2) := by nlinarith
  have hb : 1 + (n : R) * (r - 1) ≤ r ^ n := by
    have := one_add_mul_le_pow (by linarith : (-2 : R) ≤ r - 1) n
    simpa using this
  have h2 : (n : R) * (r - 1) < r ^ n := by linarith
  have hnd : (0 : R) < (n : R) * (r - 1) := mul_pos hnpos hd
  have hsq : ((n : R) * (r - 1)) ^ 2 < (r ^ n) ^ 2 :=
    pow_lt_pow_left₀ h2 hnd.le (by norm_num)
  have hrn : r ^ (2 * n) = (r ^ n) ^ 2 := by rw [pow_mul']
  rw [hrn]; push_cast
  nlinarith [mul_lt_mul_of_pos_left hK hnpos, mul_lt_mul_of_pos_left hsq hc]

/-- Any rule with `A ≤ k(A)` on a tail `A ≥ A₀` is inconsistent with extensive binding. -/
theorem no_superlinear {w : ℕ → R} {r c : R} (hr : 1 < r) (hc : 0 < c)
    (hw : ∀ k, 3 ≤ k → c * r ^ k ≤ w k) (M : R) (kA : ℕ → ℕ) (A₀ : ℕ)
    (hsuper : ∀ A, A₀ ≤ A → A ≤ kA A) (hext : ∀ A, A₀ ≤ A → w (kA A) ≤ M * (A : R)) :
    False := by
  obtain ⟨A, hAN, hlt⟩ := exists_linear_lt_mul_pow hr hc (2 * (|M| + 1)) (max (max A₀ 1) 3)
  have hA0 : A₀ ≤ A := le_trans (le_trans (le_max_left _ _) (le_max_left _ _)) hAN
  have hA1 : 1 ≤ A := le_trans (le_trans (le_max_right _ _) (le_max_left _ _)) hAN
  have hA3 : 3 ≤ A := le_trans (le_max_right _ _) hAN
  have hApos : (0 : R) < (A : R) := by exact_mod_cast hA1
  have hmono : c * r ^ A ≤ c * r ^ (kA A) :=
    mul_le_mul_of_nonneg_left (pow_le_pow_right₀ hr.le (hsuper A hA0)) hc.le
  have hcombine : c * r ^ A ≤ M * (A : R) :=
    hmono.trans ((hw (kA A) (hA3.trans (hsuper A hA0))).trans (hext A hA0))
  nlinarith [le_abs_self M, abs_nonneg M]

/-- **Proposition (`prop:level-selection-not-linear`), ordered-ring form.** Item 3 is the
cleared form `c·r^k ≤ M·A` of `r^k ≤ (M/c)·A`. -/
theorem level_selection_not_linear {w : ℕ → R} {r c : R} (hr : 1 < r) (hc : 0 < c)
    (hw : ∀ k, 3 ≤ k → c * r ^ k ≤ w k) :
    (∀ M : R, (∀ A : ℕ, 1 ≤ A → w A ≤ M * (A : R)) → False)
    ∧ (∀ M : R, (∀ A : ℕ, 3 ≤ A → w (A * (A - 1) / 2) ≤ M * (A : R)) → False)
    ∧ (∀ (M : R) (A k : ℕ), 3 ≤ k → w k ≤ M * (A : R) → c * r ^ k ≤ M * (A : R)) := by
  refine ⟨fun M hext => no_superlinear hr hc hw M id 1 (fun _ _ => le_rfl) hext,
    fun M hext => no_superlinear hr hc hw M (fun A => A * (A - 1) / 2) 3 (fun A hA => ?_) hext,
    fun M A k hk hext => (hw k hk).trans hext⟩
  have h2 : 2 ≤ A - 1 := by omega
  have : A * 2 ≤ A * (A - 1) := Nat.mul_le_mul_left A h2
  exact (Nat.le_div_iff_mul_le (by norm_num)).mpr this

end QOU.MassTheory.Backing.LevelSelectionNotLinear
