/-
F12c (O2): the colour weights τ(P_k) as event probabilities of the Markov-trace path measure.

Setting: the Temperley–Lieb tower with loop value δ = [2] = q + q⁻¹, normalised Markov trace,
Jones–Wenzl projector P_k with τ(P_k) = [k+1]/δ^k. The q-integers are defined by the
three-term recursion [0] = 0, [1] = 1, [n+2] = δ[n+1] − [n] (Chebyshev form), so everything
below holds over any field and for any δ, with only the non-vanishing hypotheses each
statement names.

Proved here (sorry-free):
* `trans_sum`       : [k+2]/(δ[k+1]) + [k]/(δ[k+1]) = 1  — the walk's up/down probabilities.
* `upRun_eq_tauP`   : ∏_{j<k} [j+2]/(δ[j+1]) = [k+1]/δ^k — staying one-row to level k has
                      probability τ(P_k).
* `firstTurn`       : τ(P_m) − τ(P_{m+1}) = [m]/δ^{m+1}   — the first down step after exactly
                      m up steps.
* `T_weight_eq`     : [k+1]/δ^{k+2} = τ(P_k)/δ²          — the normalised colour measure T is
                      the law of that first turn, shifted by one.
* `firstTurn_telescope` : Σ_{m=1}^{M} [m]/δ^{m+1} = 1 − τ(P_{M+1}).
* `level_two_refutes` : at level n = 2 the trace's weight on the colour-0 sector is 1/δ²,
                        not τ(P_0) = 1 (unless δ² = 1).

Not proved here: the M → ∞ limit (τ(P_M) → 0 for q > 1), and the extremality of τ on the
infinite tower (cited: Jones 1983; Wenzl 1988, set-up (i) on p. 356).
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

namespace F12c

open Finset

variable {R : Type*} [Field R]

/-- Chebyshev q-integers: `qi δ n = [n]` with `[n+2] = δ[n+1] − [n]`. -/
def qi (δ : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | n + 2 => δ * qi δ (n + 1) - qi δ n

@[simp] theorem qi_zero (δ : R) : qi δ 0 = 0 := rfl
@[simp] theorem qi_one (δ : R) : qi δ 1 = 1 := rfl
theorem qi_succ_succ (δ : R) (n : ℕ) : qi δ (n + 2) = δ * qi δ (n + 1) - qi δ n := rfl

/-- `τ(P_k) = [k+1]/δ^k`. -/
def tauP (δ : R) (k : ℕ) : R := qi δ (k + 1) / δ ^ k

/-- Up and down transition probabilities from colour `k`. -/
def up (δ : R) (k : ℕ) : R := qi δ (k + 2) / (δ * qi δ (k + 1))
def dn (δ : R) (k : ℕ) : R := qi δ k / (δ * qi δ (k + 1))

theorem trans_sum (δ : R) (k : ℕ) (hδ : δ ≠ 0) (hk : qi δ (k + 1) ≠ 0) :
    up δ k + dn δ k = 1 := by
  unfold up dn
  rw [← add_div, qi_succ_succ, div_eq_one_iff_eq (mul_ne_zero hδ hk)]
  ring

theorem up_zero (δ : R) (hδ : δ ≠ 0) : up δ 0 = 1 := by
  simp [up, qi_succ_succ, hδ]

theorem upRun_eq_tauP (δ : R) (hδ : δ ≠ 0) (hq : ∀ j, qi δ (j + 1) ≠ 0) (k : ℕ) :
    ∏ j ∈ range k, up δ j = tauP δ k := by
  induction k with
  | zero => simp [tauP]
  | succ k ih =>
    rw [prod_range_succ, ih]
    unfold tauP up
    field_simp [hq k, hδ]
    ring

theorem firstTurn (δ : R) (hδ : δ ≠ 0) (m : ℕ) :
    tauP δ m - tauP δ (m + 1) = qi δ m / δ ^ (m + 1) := by
  unfold tauP
  rw [show m + 1 + 1 = m + 2 by rfl, qi_succ_succ]
  field_simp
  ring

theorem T_weight_eq (δ : R) (k : ℕ) :
    qi δ (k + 1) / δ ^ (k + 2) = tauP δ k / δ ^ 2 := by
  unfold tauP
  rw [div_div, ← pow_add]

theorem firstTurn_telescope (δ : R) (hδ : δ ≠ 0) (M : ℕ) :
    ∑ m ∈ range M, qi δ (m + 1) / δ ^ (m + 2) = 1 - tauP δ (M + 1) := by
  induction M with
  | zero => simp [tauP, qi_succ_succ, hδ]
  | succ M ih =>
    rw [sum_range_succ, ih, ← firstTurn δ hδ (M + 1)]
    ring

/-- Level 2: the paths 0 → 0 of length 2 number one, so the trace's weight on the colour-0
sector of TL₂ is `1·[1]/δ²`. It equals `τ(P_0) = 1` only if `δ² = 1`. -/
theorem level_two_refutes (δ : R) (hδ : δ ≠ 0) (h1 : δ ^ 2 ≠ 1) :
    1 * qi δ 1 / δ ^ 2 ≠ tauP δ 0 := by
  simp only [tauP, zero_add, qi_one, pow_zero, div_one, one_mul]
  intro h
  exact h1 (by field_simp at h; exact h.symm)

end F12c
