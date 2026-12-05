import QOU.Core.CutAtlas
import QOU.Core.ExpStep
import Mathlib.Tactic.LinearCombination

/-!
# QOU.Core.QExpAtlas — the q-exponential `e_q` on cuts, with its q-functional equation

Owner, 2026-12-04 (Carl, thread "Build transcendental naming bridges", 21:00Z:
"can we go ahead and do q-analogues?"; 21:04Z: distinguish q-holo/meromorphic in
the divided-power regime). The q-analogue of `QOU.Core.ExpAtlas`.

`e_q(x) = Σ xᵏ/(q;q)_k` for rational `0 < q < 1`. Its coefficients are the
q-divided powers `1/(q;q)_k`; they do not decay like `1/k!`
(`(q;q)_k ≥ (q;q)_∞ > 0`), so `e_q` has radius `1` and is q-meromorphic (poles on
the q-spiral `q^{−j}`, accumulating only at `∞`).

* **A patch from a ratio test.** On `|x| < 1 − q` the terms `aₖ = |x|ᵏ/(q;q)_k`
  satisfy `aₖ₊₁ ≤ ρ aₖ` with `ρ = |x|/(1 − q) < 1`, so the tail from `n` is at most
  `aₙ/(1 − ρ)` (`sum_Ico_le_of_ratio`, any ordered field-free ratio bound over ℚ).
  `qExpStep q x` is the resulting adelic step: the `X`-adic tower
  `Σ_{k<n} Xᵏ/(q;q)_k` evaluated at `x`.
* **The q-functional equation at the finite places** (`stage_fe`): the exact
  stage identity `Eₙ₊₁(x) − Eₙ₊₁(qx) = x·Eₙ(x)`, from `(q;q)ₖ₊₁ = (q;q)ₖ(1 − q^{k+1})`.
  No limit is used.
* **On cuts** (`qexp_fe_agree`): `(1 − x)·e_q(x) = e_q(qx)`, as `Agree` of the
  realised stages. This is the equation that continues `e_q` from the patch
  outward (`e_q(x) = e_q(qx)/(1 − x)`), with the poles `x = q^{−j}` as the excluded
  points; that continuation is the next step of the atlas.

Human statement: *for rational `0 < q < 1` and `|x| < 1 − q`, the partial sums of
`Σ xᵏ/(q;q)_k` form a located cut, and `(1 − x)` times it equals the cut at `qx`.*

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.QExpAtlas

open QOU.Core.LawvereCut QOU.Core.ArchimedeanStep QOU.Core.Atlas QOU.Core.ExpStep
open Polynomial Finset

/-! ## Ratio-test tails over `ℚ` -/

/-- If `aₖ₊₁ ≤ ρ aₖ` from `n` on, with `0 ≤ ρ < 1`, then
`Σ_{n≤k<m} aₖ + aₘ/(1−ρ) ≤ aₙ/(1−ρ)`. -/
theorem sum_Ico_add_le_of_ratio {a : ℕ → ℚ} {ρ : ℚ} (hρ : ρ < 1) {n : ℕ}
    (h : ∀ k, n ≤ k → a (k + 1) ≤ ρ * a k) :
    ∀ m, n ≤ m → (∑ k ∈ Ico n m, a k) + a m / (1 - ρ) ≤ a n / (1 - ρ) := by
  have hd : 0 < 1 - ρ := by linarith
  intro m hm
  induction m, hm using Nat.le_induction with
  | base => simp
  | succ m hnm ih =>
    rw [Finset.sum_Ico_succ_top hnm]
    have h1 := h m hnm
    have h2 : a m + a (m + 1) / (1 - ρ) ≤ a m / (1 - ρ) := by
      have ht : a m = a m / (1 - ρ) * (1 - ρ) := (div_mul_cancel₀ _ hd.ne').symm
      have hb : a (m + 1) / (1 - ρ) ≤ ρ * (a m / (1 - ρ)) := by
        rw [← mul_div_assoc]; exact div_le_div_of_nonneg_right h1 hd.le
      nlinarith
    linarith

theorem sum_Ico_le_of_ratio {a : ℕ → ℚ} {ρ : ℚ} (hρ : ρ < 1) (ha : ∀ k, 0 ≤ a k) {n : ℕ}
    (h : ∀ k, n ≤ k → a (k + 1) ≤ ρ * a k) {m : ℕ} (hm : n ≤ m) :
    ∑ k ∈ Ico n m, a k ≤ a n / (1 - ρ) := by
  have := sum_Ico_add_le_of_ratio hρ h m hm
  have : 0 ≤ a m / (1 - ρ) := div_nonneg (ha m) (by linarith)
  linarith

/-! ## The q-exponential tower -/

variable (q : ℚ)

/-- The coefficients `1/(q;q)_k`. -/
def qCoeff (k : ℕ) : ℚ := 1 / qPoch q k

theorem qPoch_pos {q : ℚ} (h0 : 0 < q) (h1 : q < 1) (k : ℕ) : 0 < qPoch q k := by
  unfold qPoch
  refine Finset.prod_pos fun j _ => ?_
  have : q ^ (j + 1) < 1 := pow_lt_one₀ h0.le h1 (Nat.succ_ne_zero j)
  linarith

theorem qPoch_succ (k : ℕ) : qPoch q (k + 1) = qPoch q k * (1 - q ^ (k + 1)) := by
  unfold qPoch; rw [Finset.prod_range_succ]

/-- **The q-divided-power recursion** `(1 − q^{k+1})·c_{k+1} = c_k`. -/
theorem qCoeff_succ {q : ℚ} (h0 : 0 < q) (h1 : q < 1) (k : ℕ) :
    (1 - q ^ (k + 1)) * qCoeff q (k + 1) = qCoeff q k := by
  have hp := qPoch_pos h0 h1 k
  have hf : 0 < 1 - q ^ (k + 1) := by
    have : q ^ (k + 1) < 1 := pow_lt_one₀ h0.le h1 (Nat.succ_ne_zero k)
    linarith
  unfold qCoeff
  rw [qPoch_succ, mul_one_div, mul_comm (qPoch q k), ← div_div, div_self hf.ne']

/-- Stage `n`: `Σ_{k<n} Xᵏ/(q;q)_k`. -/
noncomputable def qExpPoly (n : ℕ) : ℚ[X] := ∑ k ∈ range n, C (qCoeff q k) * X ^ k

/-- **Finite places.** The q-exponential stages agree modulo `(Xⁿ)`. -/
noncomputable def qExpTower : AdicCut ℚ[X] where
  ideal := xIdeal
  ideal_anti := xIdeal_anti
  stage := qExpPoly q
  compat n := by
    rw [qExpPoly, qExpPoly, Finset.sum_range_succ, add_sub_cancel_left]
    exact Ideal.mul_mem_left _ _ (Ideal.subset_span rfl)

/-- The realised stages `Eₙ(x) = Σ_{k<n} xᵏ/(q;q)_k`. -/
noncomputable def qE (x : ℚ) (n : ℕ) : ℚ := ∑ k ∈ range n, qCoeff q k * x ^ k

theorem eval_qExpPoly (x : ℚ) (n : ℕ) : (qExpPoly q n).eval x = qE q x n := by
  rw [qExpPoly, eval_finset_sum, qE]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [eval_mul, eval_C, eval_pow, eval_X]

/-- **q-functional equation at the finite places**: `Eₙ₊₁(x) − Eₙ₊₁(qx) = x·Eₙ(x)`. -/
theorem stage_fe {q : ℚ} (h0 : 0 < q) (h1 : q < 1) (x : ℚ) :
    ∀ n, qE q x (n + 1) - qE q (q * x) (n + 1) = x * qE q x n := by
  intro n
  induction n with
  | zero => simp [qE]
  | succ n ih =>
    have e1 : qE q x (n + 1 + 1) = qE q x (n + 1) + qCoeff q (n + 1) * x ^ (n + 1) := by
      rw [qE, qE, Finset.sum_range_succ]
    have e2 : qE q (q * x) (n + 1 + 1) =
        qE q (q * x) (n + 1) + qCoeff q (n + 1) * (q * x) ^ (n + 1) := by
      rw [qE, qE, Finset.sum_range_succ]
    have e3 : qE q x (n + 1) = qE q x n + qCoeff q n * x ^ n := by
      rw [qE, qE, Finset.sum_range_succ]
    have hc := qCoeff_succ h0 h1 n
    rw [e1, e2, e3, mul_pow]
    rw [e3] at ih
    linear_combination ih + x ^ (n + 1) * hc

/-! ## The patch `|x| < 1 − q` -/

/-- The absolute terms `|x|ᵏ/(q;q)_k`. -/
def qAbs (x : ℚ) (k : ℕ) : ℚ := qCoeff q k * |x| ^ k

variable {q}

theorem qCoeff_pos (h0 : 0 < q) (h1 : q < 1) (k : ℕ) : 0 < qCoeff q k :=
  one_div_pos.mpr (qPoch_pos h0 h1 k)

theorem qAbs_nonneg (h0 : 0 < q) (h1 : q < 1) (x : ℚ) (k : ℕ) : 0 ≤ qAbs q x k :=
  mul_nonneg (qCoeff_pos h0 h1 k).le (pow_nonneg (abs_nonneg x) k)

/-- The ratio `ρ = |x|/(1 − q)`. -/
def qRatio (q x : ℚ) : ℚ := |x| / (1 - q)

/-- On the patch, `aₖ₊₁ ≤ ρ aₖ`. -/
theorem qAbs_ratio (h0 : 0 < q) (h1 : q < 1) (x : ℚ) (k : ℕ) :
    qAbs q x (k + 1) ≤ qRatio q x * qAbs q x k := by
  have hd : 0 < 1 - q := by linarith
  have hf : 1 - q ≤ 1 - q ^ (k + 1) := by
    have : q ^ (k + 1) ≤ q := pow_le_of_le_one h0.le h1.le (Nat.succ_ne_zero k)
    linarith
  have hc := qCoeff_succ h0 h1 k
  have hcp := qCoeff_pos h0 h1 (k + 1)
  have hxk := pow_nonneg (abs_nonneg x) k
  unfold qAbs qRatio
  rw [pow_succ, div_mul_eq_mul_div, le_div_iff₀ hd]
  rw [← hc]
  have hx0 := abs_nonneg x
  nlinarith [mul_le_mul_of_nonneg_left hf (mul_nonneg (mul_nonneg hcp.le hxk) hx0)]

/-- The patch rate `aₙ/(1 − ρ)`. -/
def qRate (q x : ℚ) (n : ℕ) : ℚ := qAbs q x n / (1 - qRatio q x)

theorem qRatio_lt_one (h1 : q < 1) {x : ℚ} (hx : |x| < 1 - q) : qRatio q x < 1 := by
  unfold qRatio; rw [div_lt_one (by linarith)]; exact hx

theorem qRatio_nonneg (h1 : q < 1) (x : ℚ) : 0 ≤ qRatio q x :=
  div_nonneg (abs_nonneg x) (by linarith)

theorem qAbs_le_pow (h0 : 0 < q) (h1 : q < 1) (x : ℚ) :
    ∀ n, qAbs q x n ≤ qAbs q x 0 * qRatio q x ^ n := by
  intro n
  induction n with
  | zero => simp
  | succ n ih =>
    have := qAbs_ratio h0 h1 x n
    have hρ := qRatio_nonneg h1 x
    calc qAbs q x (n + 1) ≤ qRatio q x * qAbs q x n := this
      _ ≤ qRatio q x * (qAbs q x 0 * qRatio q x ^ n) := mul_le_mul_of_nonneg_left ih hρ
      _ = qAbs q x 0 * qRatio q x ^ (n + 1) := by ring

/-- The rate is below `ε` from some index on. -/
theorem qRate_eventually_small (h0 : 0 < q) (h1 : q < 1) {x : ℚ} (hx : |x| < 1 - q)
    (ε : ℚ) (hε : 0 < ε) : ∃ N, ∀ n, N ≤ n → qRate q x n < ε := by
  have hρ1 := qRatio_lt_one h1 hx
  have hρ0 := qRatio_nonneg h1 x
  have hd : 0 < 1 - qRatio q x := by linarith
  set K := qAbs q x 0 / (1 - qRatio q x) + 1
  have hK : 0 < K := by have := qAbs_nonneg h0 h1 x 0; positivity
  obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one (div_pos hε hK) hρ1
  refine ⟨N, fun n hn => ?_⟩
  have hpow : qRatio q x ^ n ≤ qRatio q x ^ N := pow_le_pow_of_le_one hρ0 hρ1.le hn
  have hb := qAbs_le_pow h0 h1 x n
  have hq0 := qAbs_nonneg h0 h1 x 0
  unfold qRate
  rw [div_lt_iff₀ hd]
  rw [lt_div_iff₀ hK] at hN
  have : qAbs q x 0 * qRatio q x ^ N ≤ K * (1 - qRatio q x) * qRatio q x ^ N := by
    apply mul_le_mul_of_nonneg_right _ (pow_nonneg hρ0 N)
    have : K * (1 - qRatio q x) = qAbs q x 0 + (1 - qRatio q x) := by
      simp only [K]; rw [add_mul, div_mul_cancel₀ _ hd.ne', one_mul]
    rw [this]; linarith
  nlinarith [mul_le_mul_of_nonneg_left hpow hq0, pow_nonneg hρ0 N]

theorem abs_sum_Ico_le (h0 : 0 < q) (h1 : q < 1) {x : ℚ} (hx : |x| < 1 - q) {n m : ℕ}
    (hnm : n ≤ m) : |∑ k ∈ Ico n m, qCoeff q k * x ^ k| ≤ qRate q x n := by
  calc |∑ k ∈ Ico n m, qCoeff q k * x ^ k| ≤ ∑ k ∈ Ico n m, |qCoeff q k * x ^ k| :=
        Finset.abs_sum_le_sum_abs _ _
    _ = ∑ k ∈ Ico n m, qAbs q x k := by
        refine Finset.sum_congr rfl fun k _ => ?_
        rw [abs_mul, abs_of_pos (qCoeff_pos h0 h1 k), abs_pow]; rfl
    _ ≤ qRate q x n := sum_Ico_le_of_ratio (qRatio_lt_one h1 hx) (qAbs_nonneg h0 h1 x)
          (fun k _ => qAbs_ratio h0 h1 x k) hnm

/-- **`e_q(x)` on the patch `|x| < 1 − q`, in adelic form.** -/
noncomputable def qExpStep (h0 : 0 < q) (h1 : q < 1) (x : ℚ) (hx : |x| < 1 - q) :
    AdelicStep ℚ[X] ℚ where
  tower := qExpTower q
  real := evalRingHom x
  rate := qRate q x
  tail n m hnm := by
    show |(qExpPoly q m).eval x - (qExpPoly q n).eval x| ≤ qRate q x n
    rw [eval_qExpPoly, eval_qExpPoly, qE, qE, ← Finset.sum_range_add_sum_Ico _ hnm,
      add_sub_cancel_left]
    exact abs_sum_Ico_le h0 h1 hx hnm
  rate_small ε hε := by
    obtain ⟨N, hN⟩ := qRate_eventually_small h0 h1 hx ε hε
    exact ⟨N, hN N le_rfl⟩

theorem qExpStep_realStage (h0 : 0 < q) (h1 : q < 1) (x : ℚ) (hx : |x| < 1 - q) (n : ℕ) :
    (qExpStep h0 h1 x hx).realStage n = qE q x n :=
  eval_qExpPoly q x n

/-- **The q-functional equation on cuts**: `(1 − x)·e_q(x) = e_q(qx)` on the patch. -/
theorem qexp_fe_agree (h0 : 0 < q) (h1 : q < 1) {x : ℚ} (hx : |x| < 1 - q) :
    Agree (fun n => (1 - x) * qE q x n) (qE q (q * x)) := by
  intro ε hε
  obtain ⟨N, hN⟩ := qRate_eventually_small h0 h1 hx ε hε
  refine ⟨N + 1, fun n hn => ?_⟩
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  have hfe := stage_fe h0 h1 x m
  have e3 : qE q x (m + 1) = qE q x m + qCoeff q m * x ^ m := by
    rw [qE, qE, Finset.sum_range_succ]
  have hdiff : (1 - x) * qE q x (m + 1) - qE q (q * x) (m + 1) = -(x * (qCoeff q m * x ^ m)) := by
    rw [e3] at hfe ⊢; linear_combination hfe
  rw [hdiff, abs_neg, abs_mul]
  have hxle : |x| ≤ 1 := by linarith
  have hterm : |qCoeff q m * x ^ m| ≤ qRate q x m := by
    have := abs_sum_Ico_le h0 h1 hx (Nat.le_succ m)
    simpa using this
  have hsmall := hN m (by omega)
  calc |x| * |qCoeff q m * x ^ m| ≤ 1 * |qCoeff q m * x ^ m| :=
        mul_le_mul_of_nonneg_right hxle (abs_nonneg _)
    _ ≤ qRate q x m := by rw [one_mul]; exact hterm
    _ ≤ ε := hsmall.le

end QOU.Core.QExpAtlas
