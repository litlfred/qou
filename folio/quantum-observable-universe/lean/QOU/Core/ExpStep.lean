import QOU.Core.ArchimedeanStep
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.Polynomial.Eval.Coeff
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.RingTheory.DividedPowers.RatAlgebra
import Mathlib.Data.Rat.Floor
import Mathlib.RingTheory.Ideal.Span
import MathlibExt.RangeEqIco

/-!
# QOU.Core.ExpStep — the exponential as one adelic step over `ℚ`

Owner, 2026-12-04 (Carl, card "Build the tiny-Transcendental layout: one ℝ
realisation, named bridges, everything else on cuts", swarm sibling tnz1):
the exponential is a divided-power tower summed at a point (primitive **T2**).
This file is its algebraic side; nothing here mentions `ℝ`.

* **Divided powers, no factorial inverted** (strangler `divided-power`): the
  coefficients are `γₖ(1)` for the divided-power structure `γ` on `ℚ`
  (Mathlib's `DividedPowers`, unique on a `ℚ`-algebra). Only its axioms are used:
  `(k+1)γₖ₊₁(a) = a·γₖ(a)` and `γₖ(ab) = aᵏγₖ(b)`. Classically `γₖ(a) = aᵏ/k!`.
* **Finite places: the `X`-adic tower.** In `ℚ[X]` the stages
  `Eₙ(X) = Σ_{k<n} γₖ(1) Xᵏ` agree modulo `(Xⁿ)`: `Eₙ₊₁ − Eₙ = γₙ(1) Xⁿ`. This is
  the divided-power series of `exp`, as an `AdicCut ℚ[X]` (`expTower`).
* **The real place: evaluation at a rational `x`** (`Polynomial.evalRingHom x`),
  with one explicit tail rate over `ℚ`. With `aₖ = γₖ(|x|)`, once `2|x| ≤ k + 1`
  the terms at least halve (`aₖ₊₁ ≤ aₖ/2`, from the divided-power recursion),
  so the tail from `n` is at most `2γₙ(|x|)` (`abs_partialSum_sub_le`). Before that index the tail is bounded by the
  finite head plus that geometric tail (`expRate`).

Human statement: *for rational `x`, the partial sums of `Σ γₖ(x)` (classically
`Σ xᵏ/k!`) form a Cauchy sequence of rationals with explicit rate `2γₙ(|x|)`
once `n ≥ 2|x|`*.
`expStep x : AdelicStep ℚ[X] ℚ` packages it; `AdelicStep.located` then gives a
located cut with no `[Coev]`. The naming bridge
`Real.exp x = value (expStep x)` lives in
`QOU/Transcendental/Bridges/Exponential/Exp.lean`.

The halving lemma (`sum_Ico_le_two_mul_of_halving`) is stated over any ordered
commutative ring: a sequence that halves from some index on has tail sums at most twice
its first term.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.ExpStep

open QOU.Core.LawvereCut QOU.Core.ArchimedeanStep Polynomial Finset

/-! ## A halving sequence has tails bounded by twice the first term -/

section Halving

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- If `a` halves from index `n` on (`2 aₖ₊₁ ≤ aₖ` for `k ≥ n`), then
`Σ_{n ≤ k < m} aₖ + 2 aₘ ≤ 2 aₙ`. -/
theorem sum_Ico_add_two_mul_le {a : ℕ → K} {n : ℕ}
    (h : ∀ k, n ≤ k → 2 * a (k + 1) ≤ a k) :
    ∀ m, n ≤ m → (∑ k ∈ Ico n m, a k) + 2 * a m ≤ 2 * a n := by
  intro m hm
  induction m, hm using Nat.le_induction with
  | base => simp
  | succ m hnm ih =>
    rw [Finset.sum_Ico_succ_top hnm]
    have := h m hnm
    linarith

/-- **Halving tail bound.** If `a ≥ 0` halves from index `n` on, every tail sum
from `n` is at most `2 aₙ`. -/
theorem sum_Ico_le_two_mul_of_halving {a : ℕ → K} {n : ℕ} (ha : ∀ k, 0 ≤ a k)
    (h : ∀ k, n ≤ k → 2 * a (k + 1) ≤ a k) {m : ℕ} (hm : n ≤ m) :
    ∑ k ∈ Ico n m, a k ≤ 2 * a n := by
  have := sum_Ico_add_two_mul_le h m hm
  have := ha m
  linarith

/-- A halving sequence is at most `a n / 2ʲ` after `j` more steps. -/
theorem le_div_pow_of_halving {a : ℕ → K} {n : ℕ}
    (h : ∀ k, n ≤ k → 2 * a (k + 1) ≤ a k) :
    ∀ j, a (n + j) * 2 ^ j ≤ a n := by
  intro j
  induction j with
  | zero => simp
  | succ j ih =>
    have := h (n + j) (Nat.le_add_right n j)
    rw [← add_assoc, pow_succ]
    nlinarith [pow_pos (two_pos : (0 : K) < 2) j]

end Halving

/-! ## Divided powers on `ℚ` -/

/-- The divided-power structure `γ` on `ℚ` (the unit ideal). By
`RatAlgebra.dividedPowers_unique` it is the only one; this file uses only its
axioms (`γ₁ a = a`, `γₖ a · γ₁ a = (k+1) γₖ₊₁ a`, `γₖ (a b) = aᵏ γₖ b`) and that
`γₖ a ≥ 0` for `a ≥ 0`. -/
noncomputable def γ : DividedPowers (⊤ : Ideal ℚ) := by
  classical exact DividedPowers.RatAlgebra.dividedPowers ⊤

theorem γ_nonneg (k : ℕ) {a : ℚ} (ha : 0 ≤ a) : 0 ≤ γ.dpow k a := by
  rw [DividedPowers.RatAlgebra.dpow_eq_inv_fact_smul _ γ Submodule.mem_top, smul_eq_mul, Ring.inverse_eq_inv']
  exact mul_nonneg (inv_nonneg.mpr (Nat.cast_nonneg _)) (pow_nonneg ha k)

/-- The divided-power recursion `(k+1) γₖ₊₁ a = a γₖ a`. -/
theorem succ_mul_γ (k : ℕ) (a : ℚ) : ((k : ℚ) + 1) * γ.dpow (k + 1) a = a * γ.dpow k a := by
  have h := γ.mul_dpow (m := k) (n := 1) (Submodule.mem_top (x := a))
  rw [γ.dpow_one Submodule.mem_top, Nat.choose_succ_self_right] at h
  rw [mul_comm a, h]
  push_cast
  ring

/-- `γₖ(1) · yᵏ = γₖ(y)`. -/
theorem γ_one_mul_pow (k : ℕ) (y : ℚ) : γ.dpow k 1 * y ^ k = γ.dpow k y := by
  have h := γ.dpow_mul (n := k) (a := y) (x := 1) Submodule.mem_top
  rw [mul_one] at h
  rw [h, mul_comm]

/-! ## The `X`-adic tower of `exp` in `ℚ[X]` -/

/-- The `n`-th stage `Eₙ(X) = Σ_{k<n} γₖ(1) Xᵏ` of the divided-power exponential. -/
noncomputable def expPoly (n : ℕ) : ℚ[X] :=
  ∑ k ∈ range n, C (γ.dpow k 1) * X ^ k

/-- The `X`-adic ideals `(Xⁿ)`. -/
noncomputable def xIdeal (n : ℕ) : Ideal ℚ[X] := Ideal.span {X ^ n}

theorem xIdeal_anti : Antitone xIdeal := by
  intro n m hnm
  exact Ideal.span_singleton_le_span_singleton.mpr (pow_dvd_pow X hnm)

/-- **Finite places.** The divided-power exponential is an `X`-adic cut:
`Eₙ₊₁ − Eₙ = γₙ(1) Xⁿ ∈ (Xⁿ)`. -/
noncomputable def expTower : AdicCut ℚ[X] where
  ideal := xIdeal
  ideal_anti := xIdeal_anti
  stage := expPoly
  compat n := by
    rw [expPoly, expPoly, Finset.sum_range_succ, add_sub_cancel_left]
    exact Ideal.mul_mem_left _ _ (Ideal.subset_span rfl)

/-- Evaluating stage `n` at `x` gives the divided-power partial sum `Σ_{k<n} γₖ(x)`. -/
theorem eval_expPoly (x : ℚ) (n : ℕ) :
    (expPoly n).eval x = ∑ k ∈ range n, γ.dpow k x := by
  rw [expPoly, eval_finset_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [eval_mul, eval_C, eval_pow, eval_X, γ_one_mul_pow]

/-! ## The tail rate at a rational point -/

/-- The absolute terms `aₖ = γₖ(|x|)`. -/
noncomputable def absTerm (x : ℚ) (k : ℕ) : ℚ := γ.dpow k |x|

theorem absTerm_nonneg (x : ℚ) (k : ℕ) : 0 ≤ absTerm x k := γ_nonneg k (abs_nonneg x)

/-- `|γₖ(x)| = γₖ(|x|)`. -/
theorem abs_γ (k : ℕ) (x : ℚ) : |γ.dpow k x| = absTerm x k := by
  rw [absTerm, ← γ_one_mul_pow k x, ← γ_one_mul_pow k |x|, abs_mul, abs_pow,
    abs_of_nonneg (γ_nonneg k zero_le_one)]

/-- The index from which the terms halve: `N = ⌈2|x|⌉`. -/
def expIndex (x : ℚ) : ℕ := ⌈2 * |x|⌉₊

/-- From index `⌈2|x|⌉` on, `2 aₖ₊₁ ≤ aₖ`. -/
theorem absTerm_halving (x : ℚ) :
    ∀ k, expIndex x ≤ k → 2 * absTerm x (k + 1) ≤ absTerm x k := by
  intro k hk
  have hN : 2 * |x| ≤ (k : ℚ) + 1 := by
    have := Nat.le_ceil (2 * |x|)
    have hk' : ((expIndex x : ℕ) : ℚ) ≤ k := by exact_mod_cast hk
    unfold expIndex at hk'
    linarith
  have hrec := succ_mul_γ k |x|
  have h0 := absTerm_nonneg x k
  have hk1 : (0 : ℚ) < (k : ℚ) + 1 := by positivity
  unfold absTerm at h0 ⊢
  have : ((k : ℚ) + 1) * (2 * γ.dpow (k + 1) |x|) ≤ ((k : ℚ) + 1) * γ.dpow k |x| := by
    nlinarith [mul_le_mul_of_nonneg_right hN h0]
  exact le_of_mul_le_mul_left this hk1

/-- **The tail rate.** For `n ≥ ⌈2|x|⌉` it is `2γₙ(|x|)`; below that index it
is the head `Σ_{k<N} γₖ(|x|)` plus `2γ_N(|x|)`. -/
noncomputable def expRate (x : ℚ) (n : ℕ) : ℚ :=
  if expIndex x ≤ n then 2 * absTerm x n
  else (∑ k ∈ range (expIndex x), absTerm x k) + 2 * absTerm x (expIndex x)

/-- From `n ≥ 2|x|` the rate is `2γₙ(|x|)`. -/
theorem expRate_of_le (x : ℚ) {n : ℕ} (hn : 2 * |x| ≤ n) :
    expRate x n = 2 * γ.dpow n |x| := by
  have hN : expIndex x ≤ n := Nat.ceil_le.mpr hn
  rw [expRate, if_pos hN, absTerm]

/-- **Tail bound** `Σ_{n ≤ k < m} γₖ(|x|) ≤ rate n`. -/
theorem sum_Ico_absTerm_le (x : ℚ) {n m : ℕ} (hnm : n ≤ m) :
    ∑ k ∈ Ico n m, absTerm x k ≤ expRate x n := by
  set N := expIndex x
  have hh := absTerm_halving x
  have h0 := absTerm_nonneg x
  unfold expRate
  split_ifs with hn
  · exact sum_Ico_le_two_mul_of_halving h0 (fun k hk => hh k (hn.trans hk)) hnm
  · push_neg at hn
    rcases le_total m N with hmN | hNm
    · calc ∑ k ∈ Ico n m, absTerm x k ≤ ∑ k ∈ range N, absTerm x k := by
            rw [Finset.range_eq_Ico_fun]
            exact Finset.sum_le_sum_of_subset_of_nonneg
              (Finset.Ico_subset_Ico (Nat.zero_le _) hmN) (fun k _ _ => h0 k)
        _ ≤ _ := by linarith [h0 N]
    · rw [← Finset.sum_Ico_consecutive _ hn.le hNm]
      have h1 : ∑ k ∈ Ico n N, absTerm x k ≤ ∑ k ∈ range N, absTerm x k := by
        rw [Finset.range_eq_Ico_fun]
        exact Finset.sum_le_sum_of_subset_of_nonneg
          (Finset.Ico_subset_Ico (Nat.zero_le _) le_rfl) (fun k _ _ => h0 k)
      have h2 := sum_Ico_le_two_mul_of_halving h0 hh hNm
      linarith

theorem abs_sum_Ico_γ_le (x : ℚ) {n m : ℕ} (hnm : n ≤ m) :
    |∑ k ∈ Ico n m, γ.dpow k x| ≤ expRate x n :=
  calc |∑ k ∈ Ico n m, γ.dpow k x|
      ≤ ∑ k ∈ Ico n m, |γ.dpow k x| := Finset.abs_sum_le_sum_abs _ _
    _ = ∑ k ∈ Ico n m, absTerm x k := Finset.sum_congr rfl fun k _ => abs_γ k x
    _ ≤ expRate x n := sum_Ico_absTerm_le x hnm

/-- **The human tail statement.** For `n ≥ 2|x|`, every later divided-power
partial sum `Σ_{k<m} γₖ(x)` stays within `2γₙ(|x|)` of the `n`-th. -/
theorem abs_partialSum_sub_le (x : ℚ) {n m : ℕ} (hn : 2 * |x| ≤ n) (hnm : n ≤ m) :
    |(∑ k ∈ range m, γ.dpow k x) - ∑ k ∈ range n, γ.dpow k x| ≤ 2 * γ.dpow n |x| := by
  rw [← Finset.sum_range_add_sum_Ico _ hnm, add_sub_cancel_left, ← expRate_of_le x hn]
  exact abs_sum_Ico_γ_le x hnm

/-- The rate gets below every positive rational. -/
theorem expRate_small (x : ℚ) (ε : ℚ) (hε : 0 < ε) : ∃ n, expRate x n < ε := by
  set N := expIndex x
  obtain ⟨j, hj⟩ := pow_unbounded_of_one_lt (2 * absTerm x N / ε) (by norm_num : (1 : ℚ) < 2)
  refine ⟨N + j, ?_⟩
  rw [expRate, if_pos (Nat.le_add_right N j)]
  have hd := le_div_pow_of_halving (absTerm_halving x) j
  have hp : (0 : ℚ) < 2 ^ j := pow_pos two_pos j
  rw [div_lt_iff₀ hε] at hj
  nlinarith [absTerm_nonneg x (N + j)]

/-- **The exponential at a rational point, in adelic form.** Finite places:
the `X`-adic divided-power tower. Real place: evaluation at `x`, with tail rate
`expRate x` (`2γₙ(|x|)` from `n ≥ 2|x|`). -/
noncomputable def expStep (x : ℚ) : AdelicStep ℚ[X] ℚ where
  tower := expTower
  real := evalRingHom x
  rate := expRate x
  tail n m hnm := by
    show |(expPoly m).eval x - (expPoly n).eval x| ≤ expRate x n
    rw [eval_expPoly, eval_expPoly, ← Finset.sum_range_add_sum_Ico _ hnm,
      add_sub_cancel_left]
    exact abs_sum_Ico_γ_le x hnm
  rate_small := expRate_small x

/-- The realised stages of `expStep x` are the partial sums `Σ_{k<n} γₖ(x)`. -/
theorem expStep_realStage (x : ℚ) (n : ℕ) :
    (expStep x).realStage n = ∑ k ∈ range n, γ.dpow k x := by
  show (expPoly n).eval x = _
  exact eval_expPoly x n

/-- **Located with no `[Coev]`.** The real-place cut of `exp x` is located. -/
theorem expStep_located (x : ℚ) : (expStep x).realCut.Located :=
  (expStep x).located

end QOU.Core.ExpStep
