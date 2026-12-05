import QOU.Core.LawvereCut
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.RingTheory.DividedPowers.RatAlgebra
import Mathlib.Algebra.Algebra.Rat
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.GCongr

/-!
# QOU.Core.BracketCut — cuts from explicit brackets, and the divided-power tail bracket

The archimedean half of the adelic split of `ζ` (speculations remark `rem:rh-adelic-split`) asks
for real numbers given as **located cuts with an explicit modulus**, never as limits. This file
holds the algebra of that, over any ordered field `K`.

* `bracketCut lo hi h`: lower probes are those below some `lo n`, upper probes those above some
  `hi n`; Lawvere `ev` is the hypothesis `lo n ≤ hi m`. `contains_bracketCut_iff`: a point lies
  in the cut iff it lies in every bracket. `located_bracketCut`: an explicit modulus for the gap
  `hi n − lo n` makes the cut located.
* `seriesCut S T`: if the steps of `S` are dominated by the decrease of a nonnegative majorant
  `T` (`|S (n+1) − S n| ≤ T n − T (n+1)`), the brackets `[S n − T n, S n + T n]` are nested,
  so `ev` holds with no limit (`seriesBracket_le`, `abs_sub_le_of_step`).
* **The divided-power tail bracket** (`dpPartial`, `dpTail`, `dpTail_step`,
  `located_dpCut`): for `Σ c_j x^{[j]}` (divided powers `dpK`, Mathlib `RatAlgebra.dividedPowers`,
  `j! · x^{[j]} = x^j`) with `|c_j| ≤ C` and `2|x| ≤ n₀ + 2`, the partial sums from index `n₀` on
  and the tail majorant `2C |x|^{[N+1]}` satisfy the step condition, and
  the majorant halves at each step. Over an archimedean `K` the cut is located with modulus
  `n` such that `(1/2)^n (2 T₀ + 1) < ε`.

This is the algebraic side of the archimedean primitive **T2** (evaluation of an integer-index
divided-power series at a point): partial sums and tail arithmetic over `K`. Which number the
cut pins down is a separate, archimedean statement, made in
`QOU.Transcendental.Zeta.ArchimedeanExpCut`.

Sorry-free, axiom-free, no analysis, no empirical value.
-/

namespace QOU.Core.BracketCut

open QOU.Core.LawvereCut
open scoped BigOperators

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The cut of a family of brackets `[lo n, hi n]` with `lo n ≤ hi m` for all `n, m`. -/
def bracketCut (lo hi : ℕ → K) (h : ∀ n m, lo n ≤ hi m) : Cut K where
  lower a := ∃ n, a ≤ lo n
  upper b := ∃ n, hi n ≤ b
  lower_down _ _ hle := fun ⟨n, hn⟩ => ⟨n, le_trans hle hn⟩
  upper_up _ _ hle := fun ⟨n, hn⟩ => ⟨n, le_trans hn hle⟩
  ev _ _ := fun ⟨n, hn⟩ ⟨m, hm⟩ => le_trans hn (le_trans (h n m) hm)

/-- A point lies in a bracket cut iff it lies in every bracket. -/
theorem contains_bracketCut_iff (lo hi : ℕ → K) (h : ∀ n m, lo n ≤ hi m) (x : K) :
    (bracketCut lo hi h).Contains x ↔ ∀ n, lo n ≤ x ∧ x ≤ hi n := by
  constructor
  · rintro ⟨hl, hu⟩ n
    exact ⟨hl (lo n) ⟨n, le_rfl⟩, hu (hi n) ⟨n, le_rfl⟩⟩
  · intro hx
    exact ⟨fun a ⟨n, hn⟩ => le_trans hn (hx n).1, fun b ⟨n, hn⟩ => le_trans (hx n).2 hn⟩

/-- Brackets around a common point satisfy `ev`. -/
theorem bracket_ev_of_mem {lo hi : ℕ → K} {v : K} (hv : ∀ n, lo n ≤ v ∧ v ≤ hi n) :
    ∀ n m, lo n ≤ hi m :=
  fun n m => le_trans (hv n).1 (hv m).2

/-- **Located with an explicit modulus.** If for every `ε > 0` some bracket has width `≤ ε`, the
cut is located. -/
theorem located_bracketCut (lo hi : ℕ → K) (h : ∀ n m, lo n ≤ hi m)
    (hgap : ∀ ε : K, 0 < ε → ∃ n, hi n - lo n ≤ ε) : (bracketCut lo hi h).Located := by
  intro ε hε
  obtain ⟨n, hn⟩ := hgap ε hε
  exact ⟨lo n, hi n, ⟨n, le_rfl⟩, ⟨n, le_rfl⟩, hn⟩

/-! ## Nested brackets from a step-dominating majorant -/

/-- Telescoping: the step condition bounds every later difference. -/
theorem abs_sub_le_of_step {S T : ℕ → K} (hstep : ∀ n, |S (n + 1) - S n| ≤ T n - T (n + 1))
    {m k : ℕ} (hmk : m ≤ k) : |S k - S m| ≤ T m - T k := by
  induction k, hmk using Nat.le_induction with
  | base => simp
  | succ k hmk ih =>
    calc |S (k + 1) - S m| = |(S (k + 1) - S k) + (S k - S m)| := by ring_nf
      _ ≤ |S (k + 1) - S k| + |S k - S m| := abs_add_le _ _
      _ ≤ (T k - T (k + 1)) + (T m - T k) := add_le_add (hstep k) ih
      _ = T m - T (k + 1) := by ring

/-- The nested brackets `[S n − T n, S n + T n]` satisfy `ev`. -/
theorem seriesBracket_le {S T : ℕ → K} (hT : ∀ n, 0 ≤ T n)
    (hstep : ∀ n, |S (n + 1) - S n| ≤ T n - T (n + 1)) (n m : ℕ) :
    S n - T n ≤ S m + T m := by
  rcases le_total n m with h | h
  · have := abs_sub_le_of_step hstep h
    have := (abs_le.mp this).1
    linarith [hT m]
  · have := abs_sub_le_of_step hstep h
    have := (abs_le.mp this).2
    linarith [hT n]

/-- The cut of a series with a step-dominating majorant. -/
def seriesCut (S T : ℕ → K) (hT : ∀ n, 0 ≤ T n)
    (hstep : ∀ n, |S (n + 1) - S n| ≤ T n - T (n + 1)) : Cut K :=
  bracketCut (fun n => S n - T n) (fun n => S n + T n) (seriesBracket_le hT hstep)

/-! ## The divided-power tail bracket -/

variable (K) in
open Classical in
/-- The divided-power structure on the ordered field `K` (a `ℚ`-algebra): Mathlib's
`RatAlgebra.dividedPowers` on the unit ideal, `x^{[n]}` with `n! · x^{[n]} = xⁿ`. -/
noncomputable def dpK : DividedPowers (⊤ : Ideal K) := DividedPowers.RatAlgebra.dividedPowers ⊤

lemma mem_top_K (a : K) : a ∈ (⊤ : Ideal K) := Submodule.mem_top

lemma dpK_fact (n : ℕ) (a : K) : (n.factorial : K) * (dpK K).dpow n a = a ^ n :=
  (dpK K).factorial_mul_dpow_eq_pow (mem_top_K a)

/-- Over an ordered field the divided power is `x^j / j!`. -/
lemma dpK_eq_div (j : ℕ) (x : K) : (dpK K).dpow j x = x ^ j / (j.factorial : K) := by
  have hf : (j.factorial : K) ≠ 0 := by exact_mod_cast j.factorial_ne_zero
  rw [eq_div_iff hf, mul_comm]
  exact dpK_fact j x

/-- `(N + 1) · a^{[N+1]} = a · a^{[N]}` (the axiom `mul_dpow` with `dpow_one`). -/
lemma dpK_succ (N : ℕ) (a : K) :
    ((N + 1 : ℕ) : K) * (dpK K).dpow (N + 1) a = a * (dpK K).dpow N a := by
  have h := (dpK K).mul_dpow (m := 1) (n := N) (mem_top_K a)
  rw [(dpK K).dpow_one (mem_top_K a), Nat.choose_one_right, add_comm 1 N] at h
  exact h.symm

lemma dpK_nonneg (n : ℕ) {a : K} (ha : 0 ≤ a) : 0 ≤ (dpK K).dpow n a := by
  have hf : (0 : K) < n.factorial := by exact_mod_cast n.factorial_pos
  refine le_of_mul_le_mul_left ?_ hf
  rw [mul_zero, dpK_fact]
  positivity

lemma dpK_abs (n : ℕ) (a : K) : |(dpK K).dpow n a| = (dpK K).dpow n |a| := by
  have hf : (0 : K) < n.factorial := by exact_mod_cast n.factorial_pos
  refine mul_left_cancel₀ hf.ne' ?_
  rw [dpK_fact, ← abs_pow, ← dpK_fact n a, abs_mul, abs_of_pos hf]

/-- Partial sum `Σ_{j ≤ n + n₀} c_j x^{[j]}`. -/
noncomputable def dpPartial (c : ℕ → K) (x : K) (n₀ n : ℕ) : K :=
  ∑ j ∈ Finset.range (n + n₀ + 1), c j * (dpK K).dpow j x

/-- Tail majorant `2 C |x|^{[N+1]}` at `N = n + n₀`. -/
noncomputable def dpTail (C x : K) (n₀ n : ℕ) : K :=
  2 * C * (dpK K).dpow (n + n₀ + 1) |x|

theorem dpTail_nonneg {C : K} (hC : 0 ≤ C) (x : K) (n₀ n : ℕ) : 0 ≤ dpTail C x n₀ n := by
  unfold dpTail
  exact mul_nonneg (by positivity) (dpK_nonneg _ (abs_nonneg x))

/-- The majorant halves at each step once `2|x| ≤ n₀ + 2`. -/
theorem dpTail_succ_le {C x : K} (hC : 0 ≤ C) {n₀ : ℕ} (hx : 2 * |x| ≤ n₀ + 2) (n : ℕ) :
    dpTail C x n₀ (n + 1) ≤ dpTail C x n₀ n / 2 := by
  unfold dpTail
  set N := n + n₀ + 1
  rw [show n + 1 + n₀ + 1 = N + 1 by omega]
  have hd := dpK_nonneg N (abs_nonneg x)
  have hN1 : (0 : K) < ((N + 1 : ℕ) : K) := by positivity
  have hxN : |x| ≤ ((N + 1 : ℕ) : K) / 2 := by
    have : ((N + 1 : ℕ) : K) = (n : K) + n₀ + 2 := by push_cast [N]; ring
    rw [this]
    have : (0 : K) ≤ n := Nat.cast_nonneg n
    linarith
  have key : (dpK K).dpow (N + 1) |x| ≤ (dpK K).dpow N |x| / 2 := by
    refine le_of_mul_le_mul_left ?_ hN1
    rw [dpK_succ]
    calc |x| * (dpK K).dpow N |x| ≤ ((N + 1 : ℕ) : K) / 2 * (dpK K).dpow N |x| :=
          mul_le_mul_of_nonneg_right hxN hd
      _ = ((N + 1 : ℕ) : K) * ((dpK K).dpow N |x| / 2) := by ring
  calc 2 * C * (dpK K).dpow (N + 1) |x| ≤ 2 * C * ((dpK K).dpow N |x| / 2) :=
        mul_le_mul_of_nonneg_left key (by positivity)
    _ = 2 * C * (dpK K).dpow N |x| / 2 := by ring

/-- **The step condition for a divided-power series.** -/
theorem dp_step {c : ℕ → K} {C x : K} (hc : ∀ j, |c j| ≤ C) {n₀ : ℕ} (hx : 2 * |x| ≤ n₀ + 2)
    (n : ℕ) :
    |dpPartial c x n₀ (n + 1) - dpPartial c x n₀ n| ≤ dpTail C x n₀ n - dpTail C x n₀ (n + 1) := by
  have hC : 0 ≤ C := le_trans (abs_nonneg _) (hc 0)
  have hhalf := dpTail_succ_le hC hx n
  unfold dpPartial
  have hidx : n + 1 + n₀ + 1 = (n + n₀ + 1) + 1 := by omega
  rw [hidx, Finset.sum_range_succ, add_sub_cancel_left]
  set N := n + n₀ + 1
  have hterm : |c N * (dpK K).dpow N x| ≤ C * (dpK K).dpow N |x| := by
    rw [abs_mul, dpK_abs]
    exact mul_le_mul_of_nonneg_right (hc N) (dpK_nonneg N (abs_nonneg x))
  have hT : dpTail C x n₀ n = 2 * (C * (dpK K).dpow N |x|) := by
    unfold dpTail; ring
  calc |c N * (dpK K).dpow N x| ≤ C * (dpK K).dpow N |x| := hterm
    _ = dpTail C x n₀ n - dpTail C x n₀ n / 2 := by rw [hT]; ring
    _ ≤ dpTail C x n₀ n - dpTail C x n₀ (n + 1) := by linarith

/-- The divided-power cut of `Σ c_j x^{[j]}`. -/
noncomputable def dpCut (c : ℕ → K) (C x : K) (hc : ∀ j, |c j| ≤ C) (n₀ : ℕ) (hx : 2 * |x| ≤ n₀ + 2) : Cut K :=
  seriesCut (dpPartial c x n₀) (dpTail C x n₀)
    (dpTail_nonneg (le_trans (abs_nonneg _) (hc 0)) x n₀) (dp_step hc hx)

theorem dpTail_le_pow {C x : K} (hC : 0 ≤ C) {n₀ : ℕ} (hx : 2 * |x| ≤ n₀ + 2) (n : ℕ) :
    dpTail C x n₀ n ≤ (1 / 2 : K) ^ n * dpTail C x n₀ 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    calc dpTail C x n₀ (n + 1) ≤ dpTail C x n₀ n / 2 := dpTail_succ_le hC hx n
      _ ≤ (1 / 2 : K) ^ n * dpTail C x n₀ 0 / 2 := by linarith
      _ = (1 / 2 : K) ^ (n + 1) * dpTail C x n₀ 0 := by ring

/-- **The divided-power cut is located**, over an archimedean field, with the explicit modulus
`(1/2)^n (2 T₀ + 1) < ε`. -/
theorem located_dpCut [Archimedean K] (c : ℕ → K) (C x : K) (hc : ∀ j, |c j| ≤ C) (n₀ : ℕ)
    (hx : 2 * |x| ≤ n₀ + 2) : (dpCut c C x hc n₀ hx).Located := by
  have hC : 0 ≤ C := le_trans (abs_nonneg _) (hc 0)
  refine located_bracketCut _ _ (seriesBracket_le (dpTail_nonneg hC x n₀) (dp_step hc hx)) ?_
  intro ε hε
  set T₀ := dpTail C x n₀ 0
  have hT₀ : 0 ≤ T₀ := dpTail_nonneg hC x n₀ 0
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (div_pos hε (by linarith : (0 : K) < 2 * T₀ + 1))
    (by norm_num : (1 / 2 : K) < 1)
  refine ⟨n, ?_⟩
  have hpow : 0 ≤ (1 / 2 : K) ^ n := by positivity
  have h1 := dpTail_le_pow hC hx n
  have h2 : (1 / 2 : K) ^ n * (2 * T₀ + 1) < ε := by
    rwa [lt_div_iff₀ (by linarith)] at hn
  have h3 : 2 * ((1 / 2 : K) ^ n * T₀) ≤ (1 / 2 : K) ^ n * (2 * T₀ + 1) := by nlinarith
  show dpPartial c x n₀ n + dpTail C x n₀ n - (dpPartial c x n₀ n - dpTail C x n₀ n) ≤ ε
  linarith

end QOU.Core.BracketCut
