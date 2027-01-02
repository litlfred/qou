import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Ring.Defs
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.IntervalCases

/-!
# FSC Phase 7A & 7B: `V ⊗ Sym⁸ W` Uniqueness Lock and `A_W^{⊗4}` Handle-Coend No-Go

Pure `[CommRing R]` Stage-`T2` formalization (zero `Field`, zero `Matrix`, zero `LinearMap`,
zero `classical`, zero `half-power`) of Tests 7A and 7B-ii from
`docs/audits/2027-01-02-fsc-phase7-synthesis.md` (`#23054`, `qou-vwl3`):

1. **Exact `(2, 3)` cancellation lock (all `N : ℕ`, EVERY `[CommRing R]` with `q * qi = 1`):**
   Defining $\dim_q(\mathrm{Sym}^N W)$ directly as the polynomial pivotal-weight sum over all
   monomials $x_1^{a_1} x_2^{a_2} x_3^{a_3}$ ($a_1 + a_2 + a_3 = N$, $K_W = \mathrm{diag}(q^2, 1, q^{-2})$),
   $$[2]_q \cdot \dim_q(\mathrm{Sym}^N W) \;=\; [N+1]_q [N+2]_q,$$
   specializing at $N = 8$ to $[2]_q \cdot \dim_q(\mathrm{Sym}^8 W) = [9]_q [10]_q$
   (classical $2 \cdot 45 = 90$).
2. **Classical `(2, 3)` uniqueness theorem:**
   - Across all $2 \le d_V, d_W \le 6$ at $N = 8$:
     $d_V \binom{8 + d_W - 1}{d_W - 1} = 90 \iff (d_V, d_W) = (2, 3)$
     (and even without an upper bound on $d_W$: for all $2 \le d_V \le 6$ and $2 \le d_W$).
   - Across all $N \in \mathbb{N}$ (unbounded $d_V, d_W \ge 2$):
     $(\forall N,\; d_V \binom{N + d_W - 1}{d_W - 1} = (N+1)(N+2)) \iff (d_V, d_W) = (2, 3)$.
3. **`A_W^{⊗4}` handle-coend self-duality mismatch:**
   - Classical: $\dim(\mathrm{Sym}^4 W^* \otimes \mathrm{Sym}^4 W) = 15^2 = 225 \neq 45 = \dim(\mathrm{Sym}^8 W)$,
     and $2 \cdot 225 = 450 \neq 90$.
   - Exact cleared `[CommRing R]` quantum-dimension gap:
     $[2]_q^2 \bigl(\dim_q(\mathrm{Sym}^4 W)^2 - \dim_q(\mathrm{Sym}^8 W)\bigr)
       = ([5]_q [6]_q)^2 - [2]_q [9]_q [10]_q$ (specializing at $q = 1$ to $720 = 4 \cdot 180$).
4. **Triality & 5-fold pivotal-weight-1 degeneracy in `Sym⁸ W`:**
   - $8 \bmod 3 = 2 \neq 0$ (no $SU(3)$ colour singlets in $\mathrm{Sym}^8 W$), whereas
     $(4 - 4) \bmod 3 = 0$ in $\mathrm{Sym}^4 W^* \otimes \mathrm{Sym}^4 W$.
   - Exactly $5$ monomials in $\mathrm{Sym}^8 W$ have pivotal weight $1$ ($a_1 = a_3$,
     $a_1 \in \{0, 1, 2, 3, 4\}$).
-/

namespace QOU.StandardModel.FscSymEightWUniquenessAndCoendNoGo

variable {R : Type*} [CommRing R]

/-! ### Balanced Quantum Integer `[n]_q` and Exact `dim_q(Sym^N W)` Polynomial -/

/-- Balanced quantum integer `[n]_q = ∑_{k=0}^{n-1} q^{n-1-k} · qi^k` over `[CommRing R]`. -/
def qIntBal (q qi : R) (n : ℕ) : R :=
  ∑ k ∈ Finset.range n, q ^ (n - 1 - k) * qi ^ k

@[simp] theorem qIntBal_zero (q qi : R) : qIntBal q qi 0 = 0 := by simp [qIntBal]
@[simp] theorem qIntBal_one (q qi : R) : qIntBal q qi 1 = 1 := by simp [qIntBal]

theorem qIntBal_two (q qi : R) : qIntBal q qi 2 = q + qi := by
  simp [qIntBal, Finset.sum_range_succ]

theorem qIntBal_at_one (n : ℕ) : qIntBal (1 : R) 1 n = (n : R) := by
  simp [qIntBal]

theorem qIntBal_succ_right (q qi : R) (n : ℕ) :
    qIntBal q qi (n + 1) = q * qIntBal q qi n + qi ^ n := by
  unfold qIntBal
  rw [Finset.sum_range_succ, Finset.mul_sum]
  simp only [Nat.add_sub_cancel, Nat.sub_self, pow_zero, one_mul]
  congr 1
  refine Finset.sum_congr rfl fun k hk => ?_
  have hlt : k < n := Finset.mem_range.mp hk
  have hexp : n - k = (n - 1 - k) + 1 := by omega
  rw [hexp, pow_succ]; ring

theorem qIntBal_succ_left (q qi : R) (n : ℕ) :
    qIntBal q qi (n + 1) = q ^ n + qi * qIntBal q qi n := by
  unfold qIntBal
  rw [Finset.sum_range_succ', Finset.mul_sum]
  simp only [Nat.add_sub_cancel, Nat.sub_zero, pow_zero, mul_one]
  rw [add_comm]
  congr 1
  refine Finset.sum_congr rfl fun k _ => ?_
  have hexp : n - (k + 1) = n - 1 - k := by omega
  rw [hexp, pow_succ]; ring

theorem qIntBal_add_two (q qi : R) (hqi : q * qi = 1) (n : ℕ) :
    qIntBal q qi (n + 2) = q ^ (n + 1) + qIntBal q qi n + qi ^ (n + 1) := by
  rw [qIntBal_succ_left q qi (n + 1), qIntBal_succ_right q qi n]
  linear_combination qIntBal q qi n * hqi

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
          rw [← h1, ← h2']; ring

/-- Exact polynomial quantum dimension `dim_q(Sym^N W)` for the fundamental `U_q(sl_3)` strand
`W` (`K_W = diag(q², 1, qi²)`), defined with ZERO division by summing the monomial pivotal weights
`q^{2 a₁} · qi^{2 a₃}` grouped by `m = a₁ + a₃ ∈ {0, ..., N}` (so `a₂ = N - m`, `a₃ = m - a₁`). -/
def dimQSymW (q qi : R) (N : ℕ) : R :=
  ∑ m ∈ Finset.range (N + 1),
    ∑ a₁ ∈ Finset.range (m + 1), q ^ (2 * a₁) * qi ^ (2 * (m - a₁))

/-- Monomial-triple equivalence: `dimQSymW q qi N` equals the sum of `q^{2 a₁} · qi^{2 a₃}`
over all `(a₁, a₂, a₃)` with `a₁ + a₂ + a₃ = N` (indexed by `a₁ ∈ [0, N]` and `a₃ ∈ [0, N - a₁]`). -/
theorem dimQSymW_eq_sum_a1_a3 (q qi : R) (N : ℕ) :
    dimQSymW q qi N =
      ∑ a₁ ∈ Finset.range (N + 1),
        ∑ a₃ ∈ Finset.range (N + 1 - a₁), q ^ (2 * a₁) * qi ^ (2 * a₃) := by
  induction N with
  | zero => simp [dimQSymW]
  | succ N ih =>
    unfold dimQSymW
    rw [Finset.sum_range_succ]
    change dimQSymW q qi N +
        ∑ a₁ ∈ Finset.range (N + 2), q ^ (2 * a₁) * qi ^ (2 * (N + 1 - a₁)) = _
    rw [ih]
    rw [Finset.sum_range_succ (fun a₁ => ∑ a₃ ∈ Finset.range (N + 2 - a₁),
      q ^ (2 * a₁) * qi ^ (2 * a₃)) (N + 1)]
    have hsplit :
        (∑ a₁ ∈ Finset.range (N + 1),
          ∑ a₃ ∈ Finset.range (N + 2 - a₁), q ^ (2 * a₁) * qi ^ (2 * a₃)) =
        (∑ a₁ ∈ Finset.range (N + 1),
          ∑ a₃ ∈ Finset.range (N + 1 - a₁), q ^ (2 * a₁) * qi ^ (2 * a₃)) +
        (∑ a₁ ∈ Finset.range (N + 1), q ^ (2 * a₁) * qi ^ (2 * (N + 1 - a₁))) := by
      rw [← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun a₁ ha₁ => ?_
      have hlt : a₁ ≤ N := Nat.lt_succ_iff.mp (Finset.mem_range.mp ha₁)
      have heq : N + 2 - a₁ = (N + 1 - a₁) + 1 := by omega
      rw [heq, Finset.sum_range_succ]
    rw [hsplit, Finset.sum_range_succ (fun a₁ => q ^ (2 * a₁) * qi ^ (2 * (N + 1 - a₁))) (N + 1)]
    have hlast : N + 2 - (N + 1) = 1 := by omega
    rw [hlast]
    simp only [Finset.sum_range_one, Nat.sub_self, mul_zero, pow_zero, mul_one]
    ring

/-- Each `m`-shell `∑_{a₁=0}^m q^{2 a₁} qi^{2(m - a₁)}` times `[2]_q` equals `[2m + 2]_q`. -/
theorem qIntBal_two_mul_shell (q qi : R) (hqi : q * qi = 1) (m : ℕ) :
    qIntBal q qi 2 * (∑ a₁ ∈ Finset.range (m + 1), q ^ (2 * a₁) * qi ^ (2 * (m - a₁))) =
      qIntBal q qi (2 * (m + 1)) := by
  induction m with
  | zero =>
    simp [qIntBal_two]
  | succ m ih =>
    have hshell :
        (∑ a₁ ∈ Finset.range (m + 2), q ^ (2 * a₁) * qi ^ (2 * (m + 1 - a₁))) =
          q ^ (2 * (m + 1)) +
          qi ^ 2 * (∑ a₁ ∈ Finset.range (m + 1), q ^ (2 * a₁) * qi ^ (2 * (m - a₁))) := by
      rw [Finset.sum_range_succ, Finset.mul_sum]
      simp only [Nat.sub_self, mul_zero, pow_zero, mul_one]
      rw [add_comm]
      congr 1
      refine Finset.sum_congr rfl fun a₁ ha₁ => ?_
      have hle : a₁ ≤ m := Nat.lt_succ_iff.mp (Finset.mem_range.mp ha₁)
      have hexp : 2 * (m + 1 - a₁) = 2 * (m - a₁) + 2 := by omega
      rw [hexp, pow_add]; ring
    rw [hshell, mul_add, mul_left_comm, ih, qIntBal_two]
    have h2m : 2 * (m + 1 + 1) = (2 * m + 2) + 2 := by omega
    rw [h2m, qIntBal_add_two q qi hqi (2 * m + 2)]
    have h2m' : 2 * (m + 1) = 2 * m + 2 := by omega
    rw [h2m']
    -- Need: (q + qi) * q^{2m+2} + qi² * [2m+2]_q = q^{2m+3} + [2m+2]_q + qi^{2m+3}
    -- Wait: qi² * [2m+2]_q = [2m+2]_q - q^{2m+1} - q^{2m-1} + ... No!
    -- Use `qIntBal_succ_left` twice: `[2m+2]_q = q^{2m+1} + qi * [2m+1]_q`
    -- and `[2m+4]_q = q^{2m+3} + qi * [2m+3]_q = q^{2m+3} + qi * q^{2m+2} + qi² * [2m+2]_q`!!
    rw [← qIntBal_add_two q qi hqi (2 * m + 2)]
    rw [qIntBal_succ_left q qi (2 * m + 3), qIntBal_succ_left q qi (2 * m + 2)]
    ring

/-- **Exact `(2, 3)` Cancellation Lock (all `N : ℕ`, EVERY `[CommRing R]` with `q * qi = 1`):**
$$[2]_q \cdot \dim_q(\mathrm{Sym}^N W) \;=\; [N+1]_q [N+2]_q.$$ -/
theorem qIntBal_two_mul_dimQSymW (q qi : R) (hqi : q * qi = 1) (N : ℕ) :
    qIntBal q qi 2 * dimQSymW q qi N = qIntBal q qi (N + 1) * qIntBal q qi (N + 2) := by
  induction N with
  | zero =>
    simp [dimQSymW, qIntBal_two]
  | succ N ih =>
    unfold dimQSymW
    rw [Finset.sum_range_succ, mul_add]
    change qIntBal q qi 2 * dimQSymW q qi N +
        qIntBal q qi 2 * (∑ a₁ ∈ Finset.range (N + 2), q ^ (2 * a₁) * qi ^ (2 * (N + 1 - a₁))) = _
    rw [ih, qIntBal_two_mul_shell q qi hqi (N + 1),
      qIntBal_two_mul q qi hqi (N + 2), qIntBal_add_two q qi hqi (N + 1)]
    ring

/-- **Bring / Phase-7A Specialization (`N = 8`):**
$$[2]_q \cdot \dim_q(\mathrm{Sym}^8 W) \;=\; [9]_q [10]_q.$$ -/
theorem qIntBal_two_mul_dimQSymW_eight (q qi : R) (hqi : q * qi = 1) :
    qIntBal q qi 2 * dimQSymW q qi 8 = qIntBal q qi 9 * qIntBal q qi 10 :=
  qIntBal_two_mul_dimQSymW q qi hqi 8

/-- Classical specialization at `q = qi = 1`: `dimQSymW 1 1 N = Nat.choose (N + 2) 2`. -/
theorem dimQSymW_at_one (N : ℕ) :
    dimQSymW (1 : R) 1 N = (Nat.choose (N + 2) 2 : R) := by
  induction N with
  | zero => simp [dimQSymW]
  | succ N ih =>
    unfold dimQSymW
    rw [Finset.sum_range_succ]
    change dimQSymW (1 : R) 1 N + ∑ _a₁ ∈ Finset.range (N + 2), (1 : R) ^ _ * (1 : R) ^ _ = _
    rw [ih]
    simp only [one_pow, mul_one, Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_one]
    have hch : Nat.choose (N + 3) 2 = Nat.choose (N + 2) 2 + (N + 2) := by
      have h := Nat.choose_succ_succ (N + 2) 1
      rw [Nat.choose_one_right] at h
      change Nat.choose (N + 3) 2 = (N + 2) + Nat.choose (N + 2) 2 at h
      omega
    rw [hch]
    push_cast
    ring

theorem dimQSymW_at_one_eight : dimQSymW (1 : R) 1 8 = 45 := by
  rw [dimQSymW_at_one, show Nat.choose 10 2 = 45 by decide]
  norm_num

theorem dimQSymW_at_one_four : dimQSymW (1 : R) 1 4 = 15 := by
  rw [dimQSymW_at_one, show Nat.choose 6 2 = 15 by decide]
  norm_num

/-! ### Classical Uniqueness of `(d_V, d_W) = (2, 3)` -/

/-- Monotonicity lower bound: for every `d_W ≥ 4`, `Nat.choose (8 + d_W - 1) (d_W - 1) ≥ 165`. -/
theorem choose_eight_ge_165 {d_W : ℕ} (hdW : 4 ≤ d_W) :
    165 ≤ Nat.choose (8 + d_W - 1) (d_W - 1) := by
  have hsub : 8 + d_W - 1 = (d_W - 1) + 8 := by omega
  rw [hsub, Nat.choose_symm_add]
  have hle : 11 ≤ (d_W - 1) + 8 := by omega
  calc 165 = Nat.choose 11 8 := by decide
    _ ≤ Nat.choose ((d_W - 1) + 8) 8 := Nat.choose_le_choose 8 hle

/-- **Classical Uniqueness at `N = 8` (for ALL `2 ≤ d_V ≤ 6` and ALL `d_W ≥ 2`):**
$$d_V \binom{8 + d_W - 1}{d_W - 1} = 90 \;\Longleftrightarrow\; (d_V, d_W) = (2, 3).$$ -/
theorem classical_dim_eight_unique_unbounded_dW (d_V d_W : ℕ)
    (hVlo : 2 ≤ d_V) (hVhi : d_V ≤ 6) (hWlo : 2 ≤ d_W) :
    d_V * Nat.choose (8 + d_W - 1) (d_W - 1) = 90 ↔ d_V = 2 ∧ d_W = 3 := by
  constructor
  · intro h
    by_cases hW4 : 4 ≤ d_W
    · have h165 := choose_eight_ge_165 hW4
      have hge : 330 ≤ d_V * Nat.choose (8 + d_W - 1) (d_W - 1) := by
        calc 330 = 2 * 165 := by norm_num
          _ ≤ d_V * Nat.choose (8 + d_W - 1) (d_W - 1) := Nat.mul_le_mul hVlo h165
      omega
    · interval_cases d_W
      · -- d_W = 2: Nat.choose 9 1 = 9, so d_V * 9 = 90 -> d_V = 10 > 6
        have hc : Nat.choose 9 1 = 9 := by decide
        rw [show 8 + 2 - 1 = 9 by omega, show 2 - 1 = 1 by omega, hc] at h
        omega
      · -- d_W = 3: Nat.choose 10 2 = 45, so d_V * 45 = 90 -> d_V = 2
        have hc : Nat.choose 10 2 = 45 := by decide
        rw [show 8 + 3 - 1 = 10 by omega, show 3 - 1 = 2 by omega, hc] at h
        exact ⟨by omega, rfl⟩
  · rintro ⟨rfl, rfl⟩
    decide

/-- **Classical Uniqueness across `2 ≤ d_V, d_W ≤ 6` at `N = 8` (Test 7A-ii exact grid):**
$$d_V \binom{8 + d_W - 1}{d_W - 1} = 90 \;\Longleftrightarrow\; (d_V, d_W) = (2, 3).$$ -/
theorem classical_dim_eight_unique_grid (d_V d_W : ℕ)
    (hVlo : 2 ≤ d_V) (hVhi : d_V ≤ 6) (hWlo : 2 ≤ d_W) (_hWhi : d_W ≤ 6) :
    d_V * Nat.choose (8 + d_W - 1) (d_W - 1) = 90 ↔ d_V = 2 ∧ d_W = 3 :=
  classical_dim_eight_unique_unbounded_dW d_V d_W hVlo hVhi hWlo

/-- **All-`N` Uniqueness (NO upper bounds on `d_V, d_W`):**
For any `d_V, d_W ≥ 2`, `d_V * Nat.choose (N + d_W - 1) (d_W - 1) = (N + 1) * (N + 2)` for all `N`
if and only if `(d_V, d_W) = (2, 3)`. -/
theorem classical_dim_all_N_unique (d_V d_W : ℕ) (hVlo : 2 ≤ d_V) (hWlo : 2 ≤ d_W) :
    (∀ N : ℕ, d_V * Nat.choose (N + d_W - 1) (d_W - 1) = (N + 1) * (N + 2)) ↔
      d_V = 2 ∧ d_W = 3 := by
  constructor
  · intro hall
    have h0 := hall 0
    simp only [zero_add, Nat.choose_self, mul_one] at h0
    have h1 := hall 1
    have h1sub : 1 + d_W - 1 = d_W := by omega
    rw [h1sub, h0] at h1
    have hc : Nat.choose d_W (d_W - 1) = d_W := by
      have hsym := Nat.choose_symm (by omega : d_W - 1 ≤ d_W)
      rw [show d_W - (d_W - 1) = 1 by omega, Nat.choose_one_right] at hsym
      exact hsym.symm
    rw [hc] at h1
    exact ⟨h0, by omega⟩
  · rintro ⟨rfl, rfl⟩ N
    have hch : 2 * Nat.choose (N + 2) 2 = (N + 1) * (N + 2) := by
      rw [Nat.choose_two_right, show N + 2 - 1 = N + 1 by omega]
      have hdiv : 2 ∣ (N + 2) * (N + 1) := Nat.even_mul_pred_self (N + 2) |>.two_dvd
      rw [Nat.mul_div_cancel' hdiv]
      ring
    simpa [Nat.add_sub_cancel] using hch

/-! ### `A_W^{⊗4}` Handle-Coend Self-Duality No-Go & Triality Obstruction -/

/-- **Classical handle-coend self-duality mismatch (`A_W^{⊗4}`):**
`dim(Sym⁴ W* ⊗ Sym⁴ W) = 15² = 225 ≠ 45 = dim(Sym⁸ W)` and `2 · 225 = 450 ≠ 90`. -/
theorem handle_coend_classical_mismatch :
    Nat.choose (4 + 2) 2 ^ 2 = 225 ∧
    Nat.choose (8 + 2) 2 = 45 ∧
    Nat.choose (4 + 2) 2 ^ 2 ≠ Nat.choose (8 + 2) 2 ∧
    2 * Nat.choose (4 + 2) 2 ^ 2 = 450 ∧
    2 * Nat.choose (8 + 2) 2 = 90 ∧
    2 * Nat.choose (4 + 2) 2 ^ 2 ≠ 2 * Nat.choose (8 + 2) 2 := by
  decide

/-- **Cleared `[CommRing R]` quantum-dimension mismatch between `Sym⁴ W* ⊗ Sym⁴ W` and `Sym⁸ W`:**
$$[2]_q^2 \bigl(\dim_q(\mathrm{Sym}^4 W)^2 - \dim_q(\mathrm{Sym}^8 W)\bigr)
  \;=\; ([5]_q [6]_q)^2 - [2]_q [9]_q [10]_q.$$ -/
theorem handle_coend_qdim_mismatch_cleared (q qi : R) (hqi : q * qi = 1) :
    qIntBal q qi 2 ^ 2 * (dimQSymW q qi 4 ^ 2 - dimQSymW q qi 8) =
      (qIntBal q qi 5 * qIntBal q qi 6) ^ 2 -
        qIntBal q qi 2 * (qIntBal q qi 9 * qIntBal q qi 10) := by
  have h4 := qIntBal_two_mul_dimQSymW q qi hqi 4
  have h8 := qIntBal_two_mul_dimQSymW q qi hqi 8
  linear_combination
    (qIntBal q qi 2 * dimQSymW q qi 4 + qIntBal q qi 5 * qIntBal q qi 6) * h4
    - qIntBal q qi 2 * h8

/-- At `q = qi = 1`, the cleared handle-coend mismatch evaluates to `720` (`= 4 * (225 - 45)`). -/
theorem handle_coend_qdim_mismatch_at_one :
    qIntBal (1 : R) 1 2 ^ 2 * (dimQSymW (1 : R) 1 4 ^ 2 - dimQSymW (1 : R) 1 8) = 720 := by
  rw [handle_coend_qdim_mismatch_cleared 1 1 (mul_one 1)]
  simp only [qIntBal_at_one]
  norm_num

/-- **Triality obstruction (`SU(3)_W`):** `Sym⁸ W` has triality `8 % 3 = 2 ≠ 0` (zero colour
singlets), whereas `Sym⁴ W* ⊗ Sym⁴ W ⊂ A_W^{⊗4}` has net triality `(4 - 4) % 3 = 0`. -/
theorem sym8_triality_obstruction :
    8 % 3 = 2 ∧ 8 % 3 ≠ 0 ∧ (4 - 4) % 3 = 0 := by
  decide

/-- **Exact 5-fold degeneracy of pivotal-weight-1 monomials in `Sym⁸ W`:**
The number of triples `(a₁, a₂, a₃)` with `a₁ + a₂ + a₃ = 8` and `a₁ = a₃`
(i.e. `2 * a₁ ≤ 8`) is exactly `5` (`a₁ ∈ {0, 1, 2, 3, 4}`). -/
theorem sym8_pivotal_weight_one_count :
    ((Finset.range 9).filter (fun a₁ => 2 * a₁ ≤ 8)).card = 5 := by
  decide

end QOU.StandardModel.FscSymEightWUniquenessAndCoendNoGo
