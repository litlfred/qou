import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# How much a product weight sees two coordinates at once

A weight is a product of factors `f (hol p U)`, where `f` varies by at most a factor `r`. `N k p`
counts how often `p` uses the coordinate `k`; if it is `0`, then `hol p` ignores `k`
(`Uses`). Change `U` to `U'` at `k` only, then multiply coordinate `l` by `g`. The factors that
ignore `l` give a ratio `κ` that does not depend on `g`. The others give a factor between
`r ^ n` and `r ^ (-n)`, with `n = ∑ p, N k p * N l p` (`weight_ratio`).

If every `p` uses `s` coordinates and every coordinate is used `m` times, the matrix
`c (n - m 1)` has nonnegative entries and row sums `c m (s - 1)`
(`inf_nonneg`, `inf_row`).
-/

namespace LocalWeightRatio

open Finset

variable {E P G : Type*} [Fintype P] [Fintype E] [DecidableEq E] [Group G]

/-- Multiply one coordinate. -/
def upd (l : E) (g : G) (U : E → G) : E → G := fun j => (if j = l then g else 1) * U j

omit [Fintype E] in
theorem upd_ne {l j : E} (h : j ≠ l) (g : G) (U : E → G) : upd l g U j = U j := by simp [upd, h]

/-- If `N k p = 0`, the holonomy at `p` ignores the coordinate `k`. -/
def Uses (N : E → P → ℕ) (hol : P → (E → G) → G) : Prop :=
  ∀ k p, N k p = 0 → ∀ U U' : E → G, (∀ j, j ≠ k → U j = U' j) → hol p U = hol p U'

/-- The number of common uses. -/
def common (N : E → P → ℕ) (k l : E) : ℕ := ∑ p, N k p * N l p

variable {N : E → P → ℕ} {hol : P → (E → G) → G} (hN : Uses N hol) {f : G → ℝ} {r : ℝ}
  (hf : ∀ a, 0 < f a) (hr0 : 0 < r) (hr1 : r ≤ 1) (hr : ∀ a b, r * f a ≤ f b)

omit [Fintype E] in
include hN hf hr0 hr1 hr in
theorem weight_ratio {k l : E} {U U' : E → G} (h : ∀ j, j ≠ k → U j = U' j) :
    ∃ κ : ℝ, 0 < κ ∧ ∀ g,
      r ^ common N k l * (κ * ∏ p, f (hol p (upd l g U))) ≤ ∏ p, f (hol p (upd l g U')) ∧
      r ^ common N k l * ∏ p, f (hol p (upd l g U')) ≤ κ * ∏ p, f (hol p (upd l g U)) := by
  let κ : P → ℝ := fun p => if N l p = 0 then f (hol p U') / f (hol p U) else 1
  have hκ : ∀ p, 0 < κ p := fun p => by
    change 0 < ite _ _ _
    split_ifs
    · exact div_pos (hf _) (hf _)
    · exact zero_lt_one
  refine ⟨∏ p, κ p, prod_pos fun p _ => hκ p, fun g => ?_⟩
  have hl : ∀ V : E → G, ∀ j, j ≠ l → upd l g V j = V j := fun V j hj => upd_ne hj g V
  have hk : ∀ j, j ≠ k → upd l g U j = upd l g U' j := fun j hj => by rw [upd, upd, h j hj]
  have key : ∀ p, r ^ (N k p * N l p) * (κ p * f (hol p (upd l g U))) ≤ f (hol p (upd l g U')) ∧
      r ^ (N k p * N l p) * f (hol p (upd l g U')) ≤ κ p * f (hol p (upd l g U)) := by
    intro p
    by_cases hlp : N l p = 0
    · have e : κ p * f (hol p (upd l g U)) = f (hol p (upd l g U')) := by
        change ite _ _ _ * _ = _
        rw [if_pos hlp, hN l p hlp _ U (hl U), hN l p hlp _ U' (hl U'), div_mul_cancel₀ _ (hf _).ne']
      rw [e, hlp, mul_zero, pow_zero, one_mul]
      exact ⟨le_rfl, le_rfl⟩
    · have e : κ p = 1 := if_neg hlp
      rw [e, one_mul]
      by_cases hkp : N k p = 0
      · rw [hkp, zero_mul, pow_zero, one_mul, one_mul, hN k p hkp _ _ hk]
        exact ⟨le_rfl, le_rfl⟩
      · have h1 : r ^ (N k p * N l p) ≤ r :=
          (pow_le_pow_of_le_one hr0.le hr1 (Nat.one_le_iff_ne_zero.2 (mul_ne_zero hkp hlp))).trans
            (pow_one r).le
        exact ⟨(mul_le_mul_of_nonneg_right h1 (hf _).le).trans (hr _ _),
          (mul_le_mul_of_nonneg_right h1 (hf _).le).trans (hr _ _)⟩
  have hpow : r ^ common N k l = ∏ p, r ^ (N k p * N l p) := (prod_pow_eq_pow_sum _ _ _).symm
  rw [hpow, ← prod_mul_distrib, ← prod_mul_distrib, ← prod_mul_distrib]
  exact ⟨prod_le_prod₀ (fun p _ => by have := hκ p; have := hf (hol p (upd l g U)); positivity)
      fun p _ => (key p).1,
    prod_le_prod₀ (fun p _ => by have := hf (hol p (upd l g U')); positivity) fun p _ => (key p).2⟩

/-- The matrix of influences. -/
def inf (N : E → P → ℕ) (m : ℕ) (c : ℝ) (k l : E) : ℝ :=
  c * ((common N k l : ℝ) - if k = l then (m : ℝ) else 0)

theorem inf_symm (m : ℕ) (c : ℝ) (k l : E) : inf N m c k l = inf N m c l k := by
  have : common N k l = common N l k := sum_congr rfl fun p _ => mul_comm _ _
  rw [inf, inf, this]; simp only [eq_comm]

variable {m s : ℕ} {c : ℝ} (hc : 0 ≤ c) (hm : ∀ k, ∑ p, N k p = m) (hs : ∀ p, ∑ k, N k p = s)

include hc hm in
theorem inf_nonneg (k l : E) : 0 ≤ inf N m c k l := by
  refine mul_nonneg hc ?_
  split_ifs with h
  · subst h
    rw [sub_nonneg, Nat.cast_le, ← hm k]
    exact sum_le_sum fun p _ => Nat.le_mul_self _
  · rw [sub_zero]; exact Nat.cast_nonneg _

include hm hs in
theorem inf_row (k : E) : ∑ l, inf N m c k l = c * (m * (s - 1)) := by
  have h : ∑ l, common N k l = m * s := by
    simp only [common]
    rw [sum_comm, ← hm k, sum_mul]
    exact sum_congr rfl fun p _ => by rw [← mul_sum, hs]
  simp only [inf]
  rw [← mul_sum, sum_sub_distrib, ← Nat.cast_sum, h, sum_ite_eq univ k, if_pos (mem_univ k)]
  push_cast; ring

end LocalWeightRatio
