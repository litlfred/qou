import QOU.Core.ExpStep

/-!
# QOU.Core.PolylogStep — `Li_s(x)` and `ζ(s)` as adelic steps over `ℚ`

Owner, 2026-12-04 (Carl, card "Build the tiny-Transcendental layout", swarm
sibling tnz1; family split 20:50Z): the polylogarithm `Li_s(x) = Σ x^{k+1}/(k+1)^s`
is a T2 tower with **harmonic** denominators, so a *period* (`Bridges/Periods/`).
This file is its algebraic side; nothing here mentions `ℝ`.

* **Finite places.** In `ℚ[X]` the stages `Σ_{k<n} X^{k+1}/(k+1)^s` agree modulo
  `(X^{n+1})` (`liTower s`).
* **The real place.** Evaluation at a rational `x` with `|x| ≤ 1` (the cusp
  `x = ±1` included), for `s ≥ 2`. The tail from `n` is at most `2/(n+1)`
  (`liRate`), by the telescoping bound `1/(k+1)² ≤ 2/(k+1) − 2/(k+2)`.

Instances: `liStep s hs x hx`; `liTwoStep x hx` (`s = 2`, the dilogarithm);
`zetaStep s hs = liStep s hs 1 _`, the value `ζ(s) = Li_s(1)` for integer `s ≥ 2`.

The naming bridges (`QOU.QPochhammer.LiTwo x = value (liTwoStep x)` and
`riemannZeta s = value (zetaStep s)`) are in `QOU/Transcendental/Bridges/Periods/`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.PolylogStep

open QOU.Core.LawvereCut QOU.Core.ArchimedeanStep QOU.Core.ExpStep Polynomial Finset

/-- The coefficients `1/(k+1)^s`. -/
def liCoeff (s k : ℕ) : ℚ := 1 / ((k : ℚ) + 1) ^ s

theorem liCoeff_nonneg (s k : ℕ) : 0 ≤ liCoeff s k := by unfold liCoeff; positivity

theorem liCoeff_le (s k : ℕ) (hs : 2 ≤ s) : liCoeff s k ≤ 1 / ((k : ℚ) + 1) ^ 2 := by
  unfold liCoeff
  have h1 : (1 : ℚ) ≤ (k : ℚ) + 1 := by have := (Nat.cast_nonneg k : (0 : ℚ) ≤ k); linarith
  exact one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ h1 hs)

/-- Stage `n`: `Σ_{k<n} X^{k+1}/(k+1)^s`. -/
noncomputable def liPoly (s n : ℕ) : ℚ[X] :=
  ∑ k ∈ range n, C (liCoeff s k) * X ^ (k + 1)

/-- **Finite places.** The polylog stages agree modulo `(X^{n+1})`. -/
noncomputable def liTower (s : ℕ) : AdicCut ℚ[X] where
  ideal n := xIdeal (n + 1)
  ideal_anti := fun _ _ h => xIdeal_anti (by omega)
  stage := liPoly s
  compat n := by
    rw [liPoly, liPoly, Finset.sum_range_succ, add_sub_cancel_left]
    exact Ideal.mul_mem_left _ _ (Ideal.subset_span rfl)

theorem eval_liPoly (s : ℕ) (x : ℚ) (n : ℕ) :
    (liPoly s n).eval x = ∑ k ∈ range n, liCoeff s k * x ^ (k + 1) := by
  rw [liPoly, eval_finset_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [eval_mul, eval_C, eval_pow, eval_X]

/-- One telescoping step: `1/(m+1)² + 2/(m+2) ≤ 2/(m+1)`. -/
theorem basel_step (m : ℕ) :
    1 / ((m : ℚ) + 1) ^ 2 + 2 / ((m + 1 : ℕ) + 1) ≤ 2 / ((m : ℚ) + 1) := by
  have ha : (0 : ℚ) < (m : ℚ) + 1 := by positivity
  push_cast
  rw [div_add_div _ _ (by positivity) (by positivity), div_le_div_iff₀ (by positivity) ha]
  nlinarith

/-- **Basel tail.** `Σ_{n≤k<m} 1/(k+1)² + 2/(m+1) ≤ 2/(n+1)`. -/
theorem basel_tail {n : ℕ} :
    ∀ m, n ≤ m → (∑ k ∈ Ico n m, 1 / ((k : ℚ) + 1) ^ 2) + 2 / ((m : ℚ) + 1) ≤ 2 / ((n : ℚ) + 1) := by
  intro m hm
  induction m, hm using Nat.le_induction with
  | base => simp
  | succ m hnm ih =>
    rw [Finset.sum_Ico_succ_top hnm]
    have := basel_step m
    push_cast at this ⊢
    linarith

/-- The polylog tail rate `2/(n+1)`. -/
def liRate (n : ℕ) : ℚ := 2 / ((n : ℚ) + 1)

/-- **Tail bound** for `s ≥ 2`, `|x| ≤ 1`. -/
theorem abs_sum_Ico_le (s : ℕ) (hs : 2 ≤ s) {x : ℚ} (hx : |x| ≤ 1) {n m : ℕ} (hnm : n ≤ m) :
    |∑ k ∈ Ico n m, liCoeff s k * x ^ (k + 1)| ≤ liRate n := by
  calc |∑ k ∈ Ico n m, liCoeff s k * x ^ (k + 1)|
      ≤ ∑ k ∈ Ico n m, |liCoeff s k * x ^ (k + 1)| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ k ∈ Ico n m, 1 / ((k : ℚ) + 1) ^ 2 := by
        refine Finset.sum_le_sum fun k _ => ?_
        rw [abs_mul, abs_of_nonneg (liCoeff_nonneg s k), abs_pow]
        calc liCoeff s k * |x| ^ (k + 1) ≤ liCoeff s k * 1 :=
              mul_le_mul_of_nonneg_left (pow_le_one₀ (abs_nonneg x) hx) (liCoeff_nonneg s k)
          _ ≤ _ := by rw [mul_one]; exact liCoeff_le s k hs
    _ ≤ liRate n := by
        have := basel_tail m hnm
        have : 0 ≤ 2 / ((m : ℚ) + 1) := by positivity
        unfold liRate; linarith

theorem liRate_small (ε : ℚ) (hε : 0 < ε) : ∃ n, liRate n < ε := by
  obtain ⟨n, hn⟩ := exists_nat_gt (2 / ε)
  refine ⟨n, ?_⟩
  unfold liRate
  rw [div_lt_iff₀ (by positivity)]
  rw [div_lt_iff₀ hε] at hn
  nlinarith

/-- **`Li_s(x)` in adelic form**, `s ≥ 2`, rational `|x| ≤ 1`. -/
noncomputable def liStep (s : ℕ) (hs : 2 ≤ s) (x : ℚ) (hx : |x| ≤ 1) : AdelicStep ℚ[X] ℚ where
  tower := liTower s
  real := evalRingHom x
  rate := liRate
  tail n m hnm := by
    show |(liPoly s m).eval x - (liPoly s n).eval x| ≤ liRate n
    rw [eval_liPoly, eval_liPoly, ← Finset.sum_range_add_sum_Ico _ hnm, add_sub_cancel_left]
    exact abs_sum_Ico_le s hs hx hnm
  rate_small := liRate_small

theorem liStep_realStage (s : ℕ) (hs : 2 ≤ s) (x : ℚ) (hx : |x| ≤ 1) (n : ℕ) :
    (liStep s hs x hx).realStage n = ∑ k ∈ range n, liCoeff s k * x ^ (k + 1) :=
  eval_liPoly s x n

/-- The dilogarithm `Li₂(x)`, rational `|x| ≤ 1`. -/
noncomputable def liTwoStep (x : ℚ) (hx : |x| ≤ 1) : AdelicStep ℚ[X] ℚ := liStep 2 le_rfl x hx

/-- `ζ(s) = Li_s(1)` for integer `s ≥ 2`. -/
noncomputable def zetaStep (s : ℕ) (hs : 2 ≤ s) : AdelicStep ℚ[X] ℚ :=
  liStep s hs 1 (by norm_num)

end QOU.Core.PolylogStep
