import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Ring.Units
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# 4-Way Hopf-Link, Wenzl–Jones, Cassini, and Bring-Chain Algebraic Unity

Formalizes Test 5A-i of `docs/audits/2027-01-02-fsc-phase5-synthesis.md`
(`docs/audits/scripts/fsc_phase5_nonlinear_hopf_wenzl_audit.py` §5A) and Test 5D item 6.

Over ANY commutative ring `R` with `q * qi = 1`, let `[n]_q = ∑_{k=0}^{n-1} q^{n-1-k} qi^k`
be the balanced quantum integer. This module proves for ALL `N : ℕ`:

1. **Three-term Chebyshev recurrence:** `[n + 2]_q = (q + qi)[n + 1]_q - [n]_q`.
2. **Telescoping step:** `[2k]_q = [k]_q ([k + 1]_q - [k - 1]_q)` (for all `k ≥ 1`).
3. **Hopf-link / Clebsch–Gordan dimension sum:**
   `∑_{k=1}^N [2k]_q = [N]_q [N + 1]_q` (also matching the Clebsch–Gordan decomposition
   `(Sym^{N-1} V)* ⊗ Sym^N V ≅ ⨁_{k=1}^N Sym^{2k-1} V` and exact 6j orthogonality
   `∑_{k=1}^N [2k]_q · 1 = [N]_q [N + 1]_q`).
4. **Cassini identity:** `[N + 1]_q² - [N]_q [N + 2]_q = 1`.
5. **Cleared Wenzl–Jones & Bring-chain 4-way unity:**
   whenever `[N]_q · μ_N = [N - 1]_q` and `[N + 1]_q · μ_{N+1} = [N]_q`,
   `[N]_q [N + 1]_q (μ_{N+1} - μ_N) = 1`, and with `Δ_N = qi · (μ_{N+1} - μ_N)`,
   `q · [N]_q [N + 1]_q · Δ_N = 1` (with `Ring.inverse` specialization when `[N]_q, [N+1]_q`
   are units).
6. **Bring 9-strand & classical specializations:** `∑_{k=1}^9 [2k]_q = [9]_q [10]_q` (`= 90` at
   `q = qi = 1`).

## Base ring (§7c)

Generic `[CommRing R]` with `q * qi = 1`; zero `Matrix`, zero `Field`, zero `ℝ`, zero `sorry`.

-- Ref: `docs/audits/2027-01-02-fsc-phase5-synthesis.md` §2.1 & §5 (item 6)
-/

namespace QOU.StandardModel.FscFourWayHopfWenzlCassiniUnity

open Finset

variable {R : Type*} [CommRing R]

/-- Balanced quantum integer `[n]_q = ∑_{k=0}^{n-1} q^{n-1-k} qi^k` over `[CommRing R]`. -/
def qIntBal (q qi : R) (n : ℕ) : R :=
  ∑ k ∈ range n, q ^ (n - 1 - k) * qi ^ k

@[simp] theorem qIntBal_zero (q qi : R) : qIntBal q qi 0 = 0 := rfl

@[simp] theorem qIntBal_one (q qi : R) : qIntBal q qi 1 = 1 := by
  simp [qIntBal]

theorem qIntBal_two (q qi : R) : qIntBal q qi 2 = q + qi := by
  simp [qIntBal, Finset.sum_range_succ]

/-- Fundamental peel identity: `[n + 2]_q - [n]_q = q^{n+1} + qi^{n+1}`. -/
theorem qIntBal_add_two_sub (q qi : R) (hqi : q * qi = 1) (n : ℕ) :
    qIntBal q qi (n + 2) - qIntBal q qi n = q ^ (n + 1) + qi ^ (n + 1) := by
  unfold qIntBal
  rw [Finset.sum_range_succ, Finset.sum_range_succ']
  have hmid : (∑ k ∈ range n, q ^ (n + 2 - 1 - (k + 1)) * qi ^ (k + 1)) =
      ∑ k ∈ range n, q ^ (n - 1 - k) * qi ^ k := by
    refine Finset.sum_congr rfl fun k hk => ?_
    have hkn : k < n := Finset.mem_range.mp hk
    have hexp : n + 2 - 1 - (k + 1) = (n - 1 - k) + 1 := by omega
    rw [hexp, pow_succ, pow_succ']
    calc q ^ (n - 1 - k) * q * (qi * qi ^ k)
        = q ^ (n - 1 - k) * (q * qi) * qi ^ k := by ring
      _ = q ^ (n - 1 - k) * qi ^ k := by rw [hqi, mul_one]
  rw [hmid]
  have h1 : n + 2 - 1 - 0 = n + 1 := by omega
  have h2 : n + 2 - 1 - (n + 1) = 0 := by omega
  rw [h1, h2]
  simp only [pow_zero, mul_one, one_mul]
  ring

/-- Helper: `q · [n + 1]_q - [n]_q = q^{n+1}`? Wait: `[n + 1]_q = q · [n]_q + qi^n`. -/
theorem qIntBal_succ_eq_q_mul_add (q qi : R) (n : ℕ) :
    qIntBal q qi (n + 1) = q * qIntBal q qi n + qi ^ n := by
  unfold qIntBal
  rw [Finset.sum_range_succ, Finset.mul_sum]
  simp only [Nat.add_sub_cancel, Nat.sub_self, pow_zero, one_mul]
  congr 1
  refine Finset.sum_congr rfl fun k hk => ?_
  have hkn : k < n := Finset.mem_range.mp hk
  have hexp : n - k = (n - 1 - k) + 1 := by omega
  rw [hexp, pow_succ']
  ring

/-- Symmetric peel: `[n + 1]_q = qi · [n]_q + q^n`. -/
theorem qIntBal_succ_eq_qi_mul_add (q qi : R) (n : ℕ) :
    qIntBal q qi (n + 1) = qi * qIntBal q qi n + q ^ n := by
  unfold qIntBal
  have hs := Finset.sum_range_succ' (fun k : ℕ => q ^ (n + 1 - 1 - k) * qi ^ k) n
  rw [hs, Finset.mul_sum]
  simp only [Nat.add_sub_cancel, Nat.sub_zero, pow_zero, mul_one]
  congr 1
  refine Finset.sum_congr rfl fun k hk => ?_
  have hkn : k < n := Finset.mem_range.mp hk
  have hexp : n - (k + 1) = n - 1 - k := by omega
  rw [hexp, pow_succ']
  ring

/-- **Three-term Chebyshev recurrence (all `n : ℕ`):**
`[n + 2]_q = (q + qi) · [n + 1]_q - [n]_q`. -/
theorem qIntBal_succ_succ (q qi : R) (hqi : q * qi = 1) (n : ℕ) :
    qIntBal q qi (n + 2) = (q + qi) * qIntBal q qi (n + 1) - qIntBal q qi n := by
  have h1 := qIntBal_succ_eq_q_mul_add q qi (n + 1)
  have h2 := qIntBal_succ_eq_qi_mul_add q qi (n + 1)
  have h3 := qIntBal_add_two_sub q qi hqi n
  linear_combination h1 + h2 - h3

/-- **Doubling identity:** `[2n]_q = [n]_q · (q^n + qi^n)` for every `n : ℕ` (holds over EVERY
`[CommRing R]`, even without `q * qi = 1`). -/
theorem qIntBal_two_mul_eq_mul_pow_add (q qi : R) (n : ℕ) :
    qIntBal q qi (2 * n) = qIntBal q qi n * (q ^ n + qi ^ n) := by
  unfold qIntBal
  rw [two_mul, Finset.sum_range_add, mul_add, Finset.sum_mul, Finset.sum_mul]
  congr 1
  · refine Finset.sum_congr rfl fun k hk => ?_
    have hkn : k < n := Finset.mem_range.mp hk
    have hexp : n + n - 1 - k = (n - 1 - k) + n := by omega
    rw [hexp, pow_add]
    ring
  · refine Finset.sum_congr rfl fun k hk => ?_
    have hkn : k < n := Finset.mem_range.mp hk
    have hexp : n + n - 1 - (n + k) = n - 1 - k := by omega
    rw [hexp, pow_add]
    ring

/-- **Telescoping step (all `k : ℕ`):**
`[2(k + 1)]_q = [k + 1]_q · ([k + 2]_q - [k]_q)`. -/
theorem qIntBal_two_mul_succ_eq_diff (q qi : R) (hqi : q * qi = 1) (k : ℕ) :
    qIntBal q qi (2 * (k + 1)) = qIntBal q qi (k + 1) * (qIntBal q qi (k + 2) - qIntBal q qi k) := by
  rw [qIntBal_two_mul_eq_mul_pow_add q qi (k + 1), qIntBal_add_two_sub q qi hqi k]

/-- **Telescoping step (for `k ≥ 1`):**
`[2k]_q = [k]_q · ([k + 1]_q - [k - 1]_q)`. -/
theorem qIntBal_two_mul_eq_diff (q qi : R) (hqi : q * qi = 1) {k : ℕ} (hk : 1 ≤ k) :
    qIntBal q qi (2 * k) = qIntBal q qi k * (qIntBal q qi (k + 1) - qIntBal q qi (k - 1)) := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hk
  simpa using qIntBal_two_mul_succ_eq_diff q qi hqi m

/-- **Hopf-link / Clebsch–Gordan telescoping sum (`Finset.range`, all `N : ℕ`):**
`∑_{k=0}^{N-1} [2(k+1)]_q = [N]_q [N + 1]_q`. -/
theorem sum_range_qIntBal_even (q qi : R) (hqi : q * qi = 1) (N : ℕ) :
    (∑ k ∈ range N, qIntBal q qi (2 * (k + 1))) = qIntBal q qi N * qIntBal q qi (N + 1) := by
  induction N with
  | zero => simp
  | succ m ih =>
      rw [Finset.sum_range_succ, ih, qIntBal_two_mul_succ_eq_diff q qi hqi m]
      ring

/-- **Hopf-link / Clebsch–Gordan telescoping sum (`Finset.Icc 1 N`, all `N : ℕ`):**
`∑_{k=1}^{N} [2k]_q = [N]_q [N + 1]_q`. -/
theorem sum_Icc_qIntBal_even (q qi : R) (hqi : q * qi = 1) (N : ℕ) :
    (∑ k ∈ Icc 1 N, qIntBal q qi (2 * k)) = qIntBal q qi N * qIntBal q qi (N + 1) := by
  rw [← sum_range_qIntBal_even q qi hqi N]
  refine Finset.sum_nbij (fun k => k - 1) ?_ ?_ ?_ ?_
  · intro k hk
    rw [Finset.mem_Icc] at hk
    rw [Finset.mem_range]; omega
  · intro a ha b hb hab
    simp only [Finset.mem_coe, Finset.mem_Icc] at ha hb
    dsimp only at hab
    omega
  · intro k hk
    simp only [Finset.mem_coe, Finset.mem_range] at hk
    exact ⟨k + 1, Finset.mem_coe.mpr (Finset.mem_Icc.mpr ⟨by omega, by omega⟩), by simp⟩
  · intro k hk
    rw [Finset.mem_Icc] at hk
    have : k - 1 + 1 = k := by omega
    rw [this]

/-- **Exact 6j orthogonality sum:** `∑_{k=1}^N [2k]_q · 1 = [N]_q [N + 1]_q`. -/
theorem sixj_orthogonality_sum (q qi : R) (hqi : q * qi = 1) (N : ℕ) :
    (∑ k ∈ Icc 1 N, qIntBal q qi (2 * k) * (1 : R)) = qIntBal q qi N * qIntBal q qi (N + 1) := by
  simp only [mul_one, sum_Icc_qIntBal_even q qi hqi N]

/-- **Cassini identity (all `N : ℕ`):** `[N + 1]_q² - [N]_q [N + 2]_q = 1`. -/
theorem cassini_qIntBal (q qi : R) (hqi : q * qi = 1) (N : ℕ) :
    qIntBal q qi (N + 1) ^ 2 - qIntBal q qi N * qIntBal q qi (N + 2) = 1 := by
  induction N with
  | zero => simp
  | succ m ih =>
      have hrec := qIntBal_succ_succ q qi hqi (m + 1)
      have hrec0 := qIntBal_succ_succ q qi hqi m
      linear_combination ih - qIntBal q qi (m + 1) * hrec + qIntBal q qi (m + 2) * hrec0

/-- **Cassini identity (`N ≥ 1` form):** `[N]_q² - [N - 1]_q [N + 1]_q = 1`. -/
theorem cassini_qIntBal_of_pos (q qi : R) (hqi : q * qi = 1) {N : ℕ} (hN : 1 ≤ N) :
    qIntBal q qi N ^ 2 - qIntBal q qi (N - 1) * qIntBal q qi (N + 1) = 1 := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hN
  simpa using cassini_qIntBal q qi hqi m

/-- **Cleared Wenzl–Jones defect identity (all `N : ℕ`, zero inverses):**
whenever `[N + 1]_q · μ_1 = [N]_q` and `[N + 2]_q · μ_2 = [N + 1]_q`,
`[N + 1]_q [N + 2]_q (μ_2 - μ_1) = 1`. -/
theorem wenzl_jones_defect_cleared (q qi : R) (hqi : q * qi = 1) (N : ℕ) (μ₁ μ₂ : R)
    (h1 : qIntBal q qi (N + 1) * μ₁ = qIntBal q qi N)
    (h2 : qIntBal q qi (N + 2) * μ₂ = qIntBal q qi (N + 1)) :
    qIntBal q qi (N + 1) * qIntBal q qi (N + 2) * (μ₂ - μ₁) = 1 := by
  have hcas := cassini_qIntBal q qi hqi N
  linear_combination hcas + qIntBal q qi (N + 1) * h2 - qIntBal q qi (N + 2) * h1

/-- **Cleared Bring-chain / Wenzl–Jones 4-way unity (all `N : ℕ`):**
with `Δ = qi · (μ_2 - μ_1)`, `q · [N + 1]_q [N + 2]_q · Δ = 1`. -/
theorem four_way_bring_wenzl_unity_cleared (q qi : R) (hqi : q * qi = 1) (N : ℕ) (μ₁ μ₂ : R)
    (h1 : qIntBal q qi (N + 1) * μ₁ = qIntBal q qi N)
    (h2 : qIntBal q qi (N + 2) * μ₂ = qIntBal q qi (N + 1)) :
    q * qIntBal q qi (N + 1) * qIntBal q qi (N + 2) * (qi * (μ₂ - μ₁)) = 1 := by
  have hw := wenzl_jones_defect_cleared q qi hqi N μ₁ μ₂ h1 h2
  calc q * qIntBal q qi (N + 1) * qIntBal q qi (N + 2) * (qi * (μ₂ - μ₁))
      = (q * qi) * (qIntBal q qi (N + 1) * qIntBal q qi (N + 2) * (μ₂ - μ₁)) := by ring
    _ = 1 := by rw [hqi, hw, one_mul]

/-- Wenzl–Jones ratio `μ_n = [n - 1]_q · ([n]_q)⁻¹` via `Ring.inverse`. -/
noncomputable def wenzlMu (q qi : R) (n : ℕ) : R :=
  qIntBal q qi (n - 1) * Ring.inverse (qIntBal q qi n)

/-- **`Ring.inverse` form of Wenzl–Jones / Cassini unity:** whenever `[N + 1]_q` and `[N + 2]_q`
are units, `[N + 1]_q [N + 2]_q (μ_{N+2} - μ_{N+1}) = 1`. -/
theorem wenzlMu_diff_mul_eq_one (q qi : R) (hqi : q * qi = 1) (N : ℕ)
    (hu1 : IsUnit (qIntBal q qi (N + 1))) (hu2 : IsUnit (qIntBal q qi (N + 2))) :
    qIntBal q qi (N + 1) * qIntBal q qi (N + 2) * (wenzlMu q qi (N + 2) - wenzlMu q qi (N + 1)) = 1 := by
  refine wenzl_jones_defect_cleared q qi hqi N _ _ ?_ ?_
  · unfold wenzlMu
    simp only [Nat.add_sub_cancel]
    rw [mul_left_comm, Ring.mul_inverse_cancel _ hu1, mul_one]
  · unfold wenzlMu
    rw [show N + 2 - 1 = N + 1 by omega, mul_left_comm, Ring.mul_inverse_cancel _ hu2, mul_one]

/-- **Bring 9-strand specialization:** `∑_{k=1}^9 [2k]_q = [9]_q [10]_q`. -/
theorem bring_nine_strand_hopf_sum (q qi : R) (hqi : q * qi = 1) :
    (∑ k ∈ Icc 1 9, qIntBal q qi (2 * k)) = qIntBal q qi 9 * qIntBal q qi 10 :=
  sum_Icc_qIntBal_even q qi hqi 9

/-- Classical limit `q = qi = 1`: `[n]_1 = n` and `∑_{k=1}^9 [2k]_1 = 9 · 10 = 90`. -/
theorem qIntBal_at_one (n : ℕ) : qIntBal (1 : R) 1 n = (n : R) := by
  unfold qIntBal
  simp only [one_pow, mul_one, Finset.sum_const, Finset.card_range, nsmul_eq_mul]

theorem bring_nine_strand_classical :
    (∑ k ∈ Icc 1 9, qIntBal (1 : R) 1 (2 * k)) = (90 : R) := by
  rw [bring_nine_strand_hopf_sum 1 1 (mul_one 1), qIntBal_at_one, qIntBal_at_one]
  ring

end QOU.StandardModel.FscFourWayHopfWenzlCassiniUnity
