import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

/-!
# FSC Phase 6D: Exact `SU_q(2)` Clebsch–Gordan Identity and Nine-Step Obstruction

Pure `[CommRing R]` Stage-`T2` formalization (zero `Field`, zero `Matrix`, zero `LinearMap`,
zero `classical`, zero `half-power`) of Test 6D from
`docs/audits/2027-01-02-fsc-phase6-synthesis.md` (`#23050`, `qou-vwl3`):

1. **Exact `SU_q(2)` Clebsch–Gordan character sum (all `N : ℕ`):**
   $$\sum_{k=1}^{N} [2k]_q \;=\; [N]_q [N+1]_q,$$
   categorically corresponding to
   $(\mathrm{Sym}^{N-1} V)^* \otimes \mathrm{Sym}^N V \cong \bigoplus_{k=1}^{N} \mathrm{Sym}^{2k-1} V$,
   and specializing at $N = 9$ to $\sum_{k=1}^{9} [2k]_q = [9]_q [10]_q$.
2. **General `SU_q(2)` Clebsch–Gordan product (`m ≤ n`):**
   $$[m+1]_q [n+1]_q \;=\; \sum_{k=0}^{m} [m + n + 1 - 2k]_q.$$
3. **Cleared degenerate `6j`-orthogonality dual:**
   for any `w : R` with `w * ([N]_q * [N+1]_q) = 1`, $\sum_{k=1}^{N} [2k]_q \cdot w = 1$.
4. **Nine-step factor-of-two obstruction:**
   - Exact $u \mapsto u^2$ descent identity over `[CommRing R]` (`u * ui = 1`):
     $$\sum_{k=0}^{8} u^{8 - 2k} \;=\; [9]_u \;=\; [5]_{u^2} + [4]_{u^2}.$$
   - Explicit cleared polynomial factorization of the obstruction $[9]_q - ([5]_q + [4]_q)$:
     $$q^8 \bigl([9]_q - ([5]_q + [4]_q)\bigr) \;=\;
       (q - 1)^2 (q^2 + 1)(q^2 + q + 1)(q^4 + q^3 + q^2 + q + 1)(q^6 + q^3 + 1),$$
     and its $u \mapsto u^2$ form for $[9]_{u^2} - ([5]_{u^2} + [4]_{u^2})$.
-/

namespace QOU.StandardModel.FscClebschGordanNineStepObstruction

variable {R : Type*} [CommRing R]

/-! ### Balanced Quantum Integers `[n]_q` over `[CommRing R]` -/

/-- Balanced quantum integer `[n]_q = ∑_{k=0}^{n-1} q^{n-1-k} · qi^k` over `[CommRing R]`.
When `q * qi = 1`, `[n]_q = q^{n-1} + q^{n-3} + ⋯ + qi^{n-1}` is the `SU_q(2)` character
of the `n`-dimensional irrep `Sym^{n-1} V`. -/
def qIntBal (q qi : R) (n : ℕ) : R :=
  ∑ k ∈ Finset.range n, q ^ (n - 1 - k) * qi ^ k

@[simp] theorem qIntBal_zero (q qi : R) : qIntBal q qi 0 = 0 := by
  simp [qIntBal]

@[simp] theorem qIntBal_one (q qi : R) : qIntBal q qi 1 = 1 := by
  simp [qIntBal]

theorem qIntBal_two (q qi : R) : qIntBal q qi 2 = q + qi := by
  simp [qIntBal, Finset.sum_range_succ]

theorem qIntBal_three (q qi : R) (hqi : q * qi = 1) :
    qIntBal q qi 3 = q ^ 2 + 1 + qi ^ 2 := by
  simp only [qIntBal, Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty]
  linear_combination hqi

theorem qIntBal_four (q qi : R) (hqi : q * qi = 1) :
    qIntBal q qi 4 = q ^ 3 + q + qi + qi ^ 3 := by
  simp only [qIntBal, Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty]
  linear_combination (q + qi) * hqi

theorem qIntBal_five (q qi : R) (hqi : q * qi = 1) :
    qIntBal q qi 5 = q ^ 4 + q ^ 2 + 1 + qi ^ 2 + qi ^ 4 := by
  simp only [qIntBal, Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty]
  linear_combination (q ^ 2 + qi ^ 2 + q * qi + 1) * hqi

theorem qIntBal_nine (q qi : R) (hqi : q * qi = 1) :
    qIntBal q qi 9 =
      q ^ 8 + q ^ 6 + q ^ 4 + q ^ 2 + 1 + qi ^ 2 + qi ^ 4 + qi ^ 6 + qi ^ 8 := by
  simp only [qIntBal, Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty]
  linear_combination
    (q ^ 6 + q ^ 4 * (q * qi + 1) + q ^ 2 * (q ^ 2 * qi ^ 2 + q * qi + 1)
      + (q ^ 3 * qi ^ 3 + q ^ 2 * qi ^ 2 + q * qi + 1)
      + qi ^ 2 * (q ^ 2 * qi ^ 2 + q * qi + 1)
      + qi ^ 4 * (q * qi + 1) + qi ^ 6) * hqi

/-- Specialization at `q = qi = 1`: `[n]_1 = n`. -/
theorem qIntBal_at_one (n : ℕ) : qIntBal (1 : R) 1 n = (n : R) := by
  simp [qIntBal]

/-- Recurrence `[n + 1]_q = q * [n]_q + qi^n`. -/
theorem qIntBal_succ_right (q qi : R) (n : ℕ) :
    qIntBal q qi (n + 1) = q * qIntBal q qi n + qi ^ n := by
  unfold qIntBal
  rw [Finset.sum_range_succ, Finset.mul_sum]
  simp only [Nat.add_sub_cancel, Nat.sub_self, pow_zero, one_mul]
  congr 1
  refine Finset.sum_congr rfl fun k hk => ?_
  have hlt : k < n := Finset.mem_range.mp hk
  have hexp : n - k = (n - 1 - k) + 1 := by omega
  rw [hexp, pow_succ]
  ring

/-- Recurrence `[n + 1]_q = q^n + qi * [n]_q`. -/
theorem qIntBal_succ_left (q qi : R) (n : ℕ) :
    qIntBal q qi (n + 1) = q ^ n + qi * qIntBal q qi n := by
  unfold qIntBal
  rw [Finset.sum_range_succ', Finset.mul_sum]
  simp only [Nat.add_sub_cancel, Nat.sub_zero, pow_zero, mul_one]
  rw [add_comm]
  congr 1
  refine Finset.sum_congr rfl fun k _ => ?_
  have hexp : n - (k + 1) = n - 1 - k := by omega
  rw [hexp, pow_succ]
  ring

/-- Two-step Chebyshev recurrence: `[n + 2]_q = q^{n + 1} + [n]_q + qi^{n + 1}` when `q * qi = 1`. -/
theorem qIntBal_add_two (q qi : R) (hqi : q * qi = 1) (n : ℕ) :
    qIntBal q qi (n + 2) = q ^ (n + 1) + qIntBal q qi n + qi ^ (n + 1) := by
  rw [qIntBal_succ_left q qi (n + 1), qIntBal_succ_right q qi n]
  linear_combination qIntBal q qi n * hqi

/-- Shift-addition identity: `(q^{m} + qi^{m}) * [m]_q = [2 * m]_q` when `q * qi = 1`. -/
theorem qIntBal_two_mul (q qi : R) (hqi : q * qi = 1) (m : ℕ) :
    qIntBal q qi (2 * m) = qIntBal q qi m * (q ^ m + qi ^ m) := by
  induction m with
  | zero => simp
  | succ m ih =>
    have h2 : 2 * (m + 1) = 2 * m + 2 := by omega
    rw [h2, qIntBal_add_two q qi hqi (2 * m), ih]
    have hstep1 : q ^ (2 * m + 1) = q ^ (m + 1) * q ^ m := by
      rw [← pow_add]; congr 1; omega
    have hstep2 : qi ^ (2 * m + 1) = qi ^ (m + 1) * qi ^ m := by
      rw [← pow_add]; congr 1; omega
    have h1 := qIntBal_succ_right q qi m
    have h2' := qIntBal_succ_left q qi m
    calc q ^ (2 * m + 1) + qIntBal q qi m * (q ^ m + qi ^ m) + qi ^ (2 * m + 1)
        = (q ^ m + qi * qIntBal q qi m) * q ^ (m + 1)
            + (q * qIntBal q qi m + qi ^ m) * qi ^ (m + 1) := by
          rw [hstep1, hstep2, pow_succ, pow_succ]
          linear_combination -q ^ m * qIntBal q qi m * hqi - qi ^ m * qIntBal q qi m * hqi
      _ = qIntBal q qi (m + 1) * (q ^ (m + 1) + qi ^ (m + 1)) := by
          rw [← h1, ← h2']
          ring

/-! ### Exact `SU_q(2)` Clebsch–Gordan Identity `∑_{k=1}^N [2k]_q = [N]_q [N+1]_q` -/

/-- **Exact `SU_q(2)` Clebsch–Gordan Sum (all `N : ℕ`, EVERY `[CommRing R]` with `q * qi = 1`):**
$$\sum_{k=0}^{N-1} [2(k+1)]_q \;=\; [N]_q [N+1]_q.$$
Categorically: $\dim_q(\mathrm{Hom}(\mathrm{Sym}^{N-1} V, \mathrm{Sym}^N V))
= \dim_q\!\bigl(\bigoplus_{k=1}^{N} \mathrm{Sym}^{2k-1} V\bigr)$. -/
theorem sum_even_qIntBal (q qi : R) (hqi : q * qi = 1) (N : ℕ) :
    (∑ k ∈ Finset.range N, qIntBal q qi (2 * (k + 1))) =
      qIntBal q qi N * qIntBal q qi (N + 1) := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [Finset.sum_range_succ, ih, qIntBal_two_mul q qi hqi (N + 1),
      qIntBal_add_two q qi hqi N]
    ring

/-- **Bring / Phase-6D Specialization (`N = 9`):**
$$\sum_{k=1}^{9} [2k]_q \;=\; [9]_q [10]_q.$$ -/
theorem sum_even_qIntBal_nine (q qi : R) (hqi : q * qi = 1) :
    (∑ k ∈ Finset.range 9, qIntBal q qi (2 * (k + 1))) =
      qIntBal q qi 9 * qIntBal q qi 10 :=
  sum_even_qIntBal q qi hqi 9

/-- Explicit expanded 9-term sum:
`[2]_q + [4]_q + [6]_q + [8]_q + [10]_q + [12]_q + [14]_q + [16]_q + [18]_q = [9]_q [10]_q`. -/
theorem sum_even_qIntBal_nine_expanded (q qi : R) (hqi : q * qi = 1) :
    qIntBal q qi 2 + qIntBal q qi 4 + qIntBal q qi 6 + qIntBal q qi 8 +
      qIntBal q qi 10 + qIntBal q qi 12 + qIntBal q qi 14 + qIntBal q qi 16 +
      qIntBal q qi 18 =
      qIntBal q qi 9 * qIntBal q qi 10 := by
  have h := sum_even_qIntBal_nine q qi hqi
  simp only [Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty, zero_add] at h
  exact h

/-- Chebyshev two-term identity: `[2]_q * [r + 1]_q = [r + 2]_q + [r]_q` when `q * qi = 1`. -/
theorem qIntBal_two_mul_succ (q qi : R) (hqi : q * qi = 1) (r : ℕ) :
    qIntBal q qi 2 * qIntBal q qi (r + 1) = qIntBal q qi (r + 2) + qIntBal q qi r := by
  rw [qIntBal_two]
  have h1 := qIntBal_succ_right q qi (r + 1)
  have h2 := qIntBal_succ_right q qi r
  linear_combination -h1 + qi * h2 + qIntBal q qi r * hqi

/-- **General `SU_q(2)` Clebsch–Gordan Character Product (`m ≤ n`):**
$$[m+1]_q [n+1]_q \;=\; \sum_{k=0}^{m} [m + n + 1 - 2k]_q.$$ -/
theorem qIntBal_mul_clebsch_gordan (q qi : R) (hqi : q * qi = 1) :
    ∀ (m n : ℕ), m ≤ n →
      qIntBal q qi (m + 1) * qIntBal q qi (n + 1) =
        ∑ k ∈ Finset.range (m + 1), qIntBal q qi (m + n + 1 - 2 * k) := by
  intro m
  induction m using Nat.strong_induction_on with
  | h m ih =>
    intro n hmn
    match m with
    | 0 => simp
    | 1 =>
      simp only [Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty, zero_add]
      have h0 : 1 + n + 1 - 2 * 0 = n + 2 := by omega
      have h1 : 1 + n + 1 - 2 * 1 = n := by omega
      rw [h0, h1]
      exact qIntBal_two_mul_succ q qi hqi n
    | m + 2 =>
      have hcheb := qIntBal_two_mul_succ q qi hqi (m + 1)
      have hm3 : qIntBal q qi (m + 3) =
          qIntBal q qi 2 * qIntBal q qi (m + 2) - qIntBal q qi (m + 1) := by
        linear_combination -hcheb
      have hih1 := ih (m + 1) (by omega) n (by omega)
      have hih0 := ih m (by omega) n (by omega)
      rw [show m + 2 + 1 = m + 3 by omega, hm3, sub_mul, mul_assoc, hih1, hih0, Finset.mul_sum]
      have hterm :
          (∑ k ∈ Finset.range (m + 2),
            qIntBal q qi 2 * qIntBal q qi (m + 1 + n + 1 - 2 * k)) =
          (∑ k ∈ Finset.range (m + 2), qIntBal q qi (m + 2 + n + 1 - 2 * k)) +
          (∑ k ∈ Finset.range (m + 2), qIntBal q qi (m + n + 1 - 2 * k)) := by
        rw [← Finset.sum_add_distrib]
        refine Finset.sum_congr rfl fun k hk => ?_
        have hlt : k ≤ m + 1 := Nat.lt_succ_iff.mp (Finset.mem_range.mp hk)
        have hr : m + 1 + n + 1 - 2 * k = (m + n + 1 - 2 * k) + 1 := by omega
        have hr2 : m + 2 + n + 1 - 2 * k = (m + n + 1 - 2 * k) + 2 := by omega
        rw [hr, hr2]
        exact qIntBal_two_mul_succ q qi hqi (m + n + 1 - 2 * k)
      rw [hterm, Finset.sum_range_succ (fun k => qIntBal q qi (m + n + 1 - 2 * k)) (m + 1),
        Finset.sum_range_succ (fun k => qIntBal q qi (m + 2 + n + 1 - 2 * k)) (m + 2)]
      have hlast : m + n + 1 - 2 * (m + 1) = m + 2 + n + 1 - 2 * (m + 2) := by omega
      rw [hlast]
      ring

/-! ### Cleared Degenerate `6j`-Orthogonality Dual -/

/-- **Degenerate `6j`-orthogonality dual (cleared over `[CommRing R]`):**
For any `w : R` realizing the inverse quantum dimension `w * ([N]_q * [N+1]_q) = 1`
(the squared degenerate `6j`-symbol `{j₁ j₂ j₃; j₂ j₁ 0}_q²`),
$$\sum_{k=1}^{N} [2k]_q \cdot w \;=\; 1.$$ -/
theorem degenerate_sixj_orthogonality_sum (q qi w : R) (hqi : q * qi = 1) (N : ℕ)
    (hw : w * (qIntBal q qi N * qIntBal q qi (N + 1)) = 1) :
    (∑ k ∈ Finset.range N, qIntBal q qi (2 * (k + 1)) * w) = 1 := by
  rw [← Finset.sum_mul, sum_even_qIntBal q qi hqi N, mul_comm, hw]

/-! ### Nine-Step Factor-of-Two Obstruction (`[5]_q + [4]_q` vs `[9]_q`) -/

/-- Exact 9-step Laurent character `∑_{k=-4}^{4} q^k = q⁴ + q³ + q² + q + 1 + qi + qi² + qi³ + qi⁴`
of the 9 pairwise weight differences `d ∈ {-4, -3, -2, -1, 0, 1, 2, 3, 4}`. -/
def nineStepChar (q qi : R) : R :=
  q ^ 4 + q ^ 3 + q ^ 2 + q + 1 + qi + qi ^ 2 + qi ^ 3 + qi ^ 4

/-- `nineStepChar q qi = [5]_q + [4]_q` identically over `[CommRing R]` with `q * qi = 1`. -/
theorem nineStepChar_eq_qIntBal5_add_qIntBal4 (q qi : R) (hqi : q * qi = 1) :
    nineStepChar q qi = qIntBal q qi 5 + qIntBal q qi 4 := by
  rw [qIntBal_five q qi hqi, qIntBal_four q qi hqi, nineStepChar]
  ring

/-- **Exact `u ↦ u²` descent identity (zero half-power markers):**
Evaluating the 9-step character at `(u², ui²)` (`u * ui = 1`) recovers `[9]_u` identically:
$$[5]_{u^2} + [4]_{u^2} \;=\; [9]_u.$$ -/
theorem nineStepChar_sq_eq_qIntBal9 (u ui : R) (hui : u * ui = 1) :
    nineStepChar (u ^ 2) (ui ^ 2) = qIntBal u ui 9 := by
  rw [nineStepChar, qIntBal_nine u ui hui]
  ring

/-- Equivalent `[5]_{u²} + [4]_{u²} = [9]_u` form over `[CommRing R]` (`u * ui = 1`). -/
theorem qIntBal5_add_qIntBal4_sq_eq_qIntBal9 (u ui : R) (hui : u * ui = 1) :
    qIntBal (u ^ 2) (ui ^ 2) 5 + qIntBal (u ^ 2) (ui ^ 2) 4 = qIntBal u ui 9 := by
  have hsq : u ^ 2 * ui ^ 2 = 1 := by rw [← mul_pow, hui, one_pow]
  rw [← nineStepChar_eq_qIntBal5_add_qIntBal4 (u ^ 2) (ui ^ 2) hsq,
    nineStepChar_sq_eq_qIntBal9 u ui hui]

/-- **Cleared Nine-Step Factor-of-Two Obstruction Polynomial (over EVERY `[CommRing R]`):**
$$q^8 \bigl([9]_q - ([5]_q + [4]_q)\bigr) \;=\;
  (q - 1)^2 (q^2 + 1) (q^2 + q + 1) (q^4 + q^3 + q^2 + q + 1) (q^6 + q^3 + 1).$$ -/
theorem nine_step_obstruction_cleared_factorization (q qi : R) (hqi : q * qi = 1) :
    q ^ 8 * (qIntBal q qi 9 - (qIntBal q qi 5 + qIntBal q qi 4)) =
      (q - 1) ^ 2 * (q ^ 2 + 1) * (q ^ 2 + q + 1) *
        (q ^ 4 + q ^ 3 + q ^ 2 + q + 1) * (q ^ 6 + q ^ 3 + 1) := by
  rw [qIntBal_nine q qi hqi, qIntBal_five q qi hqi, qIntBal_four q qi hqi]
  have h2 : q ^ 2 * qi ^ 2 = 1 := by rw [← mul_pow, hqi, one_pow]
  have h3 : q ^ 3 * qi ^ 3 = 1 := by rw [← mul_pow, hqi, one_pow]
  have h4 : q ^ 4 * qi ^ 4 = 1 := by rw [← mul_pow, hqi, one_pow]
  have h6 : q ^ 6 * qi ^ 6 = 1 := by rw [← mul_pow, hqi, one_pow]
  have h8 : q ^ 8 * qi ^ 8 = 1 := by rw [← mul_pow, hqi, one_pow]
  linear_combination
    -q ^ 7 * hqi - q ^ 5 * h3 + q ^ 2 * h6 + h8

/-- Equivalent `u ↦ u²` obstruction: `[9]_{u²} - ([5]_{u²} + [4]_{u²}) = [9]_{u²} - [9]_u`
has cleared monic degree-32 factorization in `u`. -/
theorem nine_step_obstruction_sq_cleared (u ui : R) (hui : u * ui = 1) :
    u ^ 16 * (qIntBal (u ^ 2) (ui ^ 2) 9 - (qIntBal (u ^ 2) (ui ^ 2) 5 + qIntBal (u ^ 2) (ui ^ 2) 4)) =
      (u ^ 2 - 1) ^ 2 * (u ^ 4 + 1) * (u ^ 4 + u ^ 2 + 1) *
        (u ^ 8 + u ^ 6 + u ^ 4 + u ^ 2 + 1) * (u ^ 12 + u ^ 6 + 1) := by
  have hsq : u ^ 2 * ui ^ 2 = 1 := by rw [← mul_pow, hui, one_pow]
  have h := nine_step_obstruction_cleared_factorization (u ^ 2) (ui ^ 2) hsq
  have h16 : (u ^ 2) ^ 8 = u ^ 16 := by ring
  rw [h16] at h
  calc u ^ 16 * (qIntBal (u ^ 2) (ui ^ 2) 9 -
          (qIntBal (u ^ 2) (ui ^ 2) 5 + qIntBal (u ^ 2) (ui ^ 2) 4))
      = (u ^ 2 - 1) ^ 2 * ((u ^ 2) ^ 2 + 1) * ((u ^ 2) ^ 2 + u ^ 2 + 1) *
          ((u ^ 2) ^ 4 + (u ^ 2) ^ 3 + (u ^ 2) ^ 2 + u ^ 2 + 1) *
          ((u ^ 2) ^ 6 + (u ^ 2) ^ 3 + 1) := h
    _ = (u ^ 2 - 1) ^ 2 * (u ^ 4 + 1) * (u ^ 4 + u ^ 2 + 1) *
          (u ^ 8 + u ^ 6 + u ^ 4 + u ^ 2 + 1) * (u ^ 12 + u ^ 6 + 1) := by ring

/-- Nonvanishing of the cleared obstruction over any integral domain whenever `q` is neither
`1` nor a root of `Φ₄ Φ₃ Φ₅ Φ₉` (in particular, over `ℤ` for every `q ≥ 2`). -/
theorem nine_step_obstruction_ne_zero [IsDomain R] (q qi : R) (hqi : q * qi = 1)
    (hq1 : q ≠ 1) (hp4 : q ^ 2 + 1 ≠ 0) (hp3 : q ^ 2 + q + 1 ≠ 0)
    (hp5 : q ^ 4 + q ^ 3 + q ^ 2 + q + 1 ≠ 0) (hp9 : q ^ 6 + q ^ 3 + 1 ≠ 0) :
    qIntBal q qi 9 ≠ qIntBal q qi 5 + qIntBal q qi 4 := by
  intro heq
  have h0 : q ^ 8 * (qIntBal q qi 9 - (qIntBal q qi 5 + qIntBal q qi 4)) = 0 := by
    rw [heq, sub_self, mul_zero]
  rw [nine_step_obstruction_cleared_factorization q qi hqi] at h0
  have hq1' : q - 1 ≠ 0 := sub_ne_zero.mpr hq1
  have hne : (q - 1) ^ 2 * (q ^ 2 + 1) * (q ^ 2 + q + 1) *
      (q ^ 4 + q ^ 3 + q ^ 2 + q + 1) * (q ^ 6 + q ^ 3 + 1) ≠ 0 :=
    mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero (pow_ne_zero 2 hq1') hp4) hp3) hp5) hp9
  exact hne h0

/-- At `q = qi = 1`, `[9]_1 = 9 = 5 + 4 = [5]_1 + [4]_1` (the obstruction vanishes classically
and opens only at `q ≠ 1`). -/
theorem nine_step_obstruction_at_one :
    qIntBal (1 : R) 1 9 = qIntBal (1 : R) 1 5 + qIntBal (1 : R) 1 4 := by
  simp only [qIntBal_at_one]
  norm_num

end QOU.StandardModel.FscClebschGordanNineStepObstruction
