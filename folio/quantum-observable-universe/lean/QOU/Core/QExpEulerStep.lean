import QOU.Core.QExpAtlas

/-!
# QOU.Core.QExpEulerStep — Euler's q-exponential `E_q(w) = (w; q)_∞` on cuts

The cut restatement of the Euler `q`-exponential of
`QOU.Transcendental.Nuclear.QHankelReal.qExpEuler` (milestone `qou-tnz0`, per-theorem
strangler `skills/local/qou-lean-rules.md` §7e: state on cuts first). Nothing here mentions `ℝ`.

`E_q(w) = Σ_k (−1)ᵏ q^{k(k−1)/2} wᵏ/(q;q)_k` for rational `0 < q < 1`. This is Euler's
expansion of `(w; q)_∞` [gasper-rahman-2004: Gasper–Rahman, *Basic Hypergeometric
Series*, 2nd ed., (1.3.16) and (II.2)]. The Gaussian factor `q^{k(k−1)/2}` makes it entire. The patch used here
is the q-exponential patch `|w| < 1 − q` of `QOU.Core.QExpAtlas`, where the absolute terms are
dominated by those of `e_q`.

* **Finite places.** The stages `Σ_{k<n} c_k Xᵏ`, `c_k = (−1)ᵏ q^{k(k−1)/2}/(q;q)_k`, agree
  modulo `(Xⁿ)` (`eulerTower`).
* **The q-difference equation at the finite places** (`euler_stage_fe`): the exact stage
  identity `Eₙ₊₁(w) − Eₙ₊₁(qw) = −w·Eₙ(qw)`, from `(1 − q^{k+1}) c_{k+1} = −qᵏ c_k`.
  No limit is used.
* **The real place** (`eulerStep`): on `|w| < 1 − q`, `|c_k wᵏ| ≤ |w|ᵏ/(q;q)_k`, so the
  q-exponential rate `qRate q w` bounds the tail.
* **On cuts** (`euler_fe_agree`): `E_q(w) = (1 − w)·E_q(qw)`, as `Agree` of the realised
  stages. This is the cut form of `QHankelReal.qExpEuler_qdiff`.

Human statement: *for rational `0 < q < 1` and `|w| < 1 − q`, the partial sums of Euler's
series form a located cut, and it equals `(1 − w)` times the cut at `qw`.*

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.QExpEulerStep

open QOU.Core.LawvereCut QOU.Core.ArchimedeanStep QOU.Core.Atlas QOU.Core.ExpStep
open QOU.Core.QExpAtlas
open Polynomial Finset

variable (q : ℚ)

/-- The Euler coefficients `c_k = (−1)ᵏ q^{k(k−1)/2}/(q;q)_k`. -/
def eulerCoeff (k : ℕ) : ℚ := (-1) ^ k * q ^ (k * (k - 1) / 2) * qCoeff q k

theorem tri_succ (k : ℕ) : (k + 1) * k / 2 = k * (k - 1) / 2 + k := by
  rcases k with _ | m
  · simp
  · simp only [Nat.add_sub_cancel]
    rw [show (m + 1 + 1) * (m + 1) = (m + 1) * m + (m + 1) * 2 by ring,
      Nat.add_mul_div_right _ _ (by norm_num : 0 < 2)]

/-- **The Euler recursion** `(1 − q^{k+1})·c_{k+1} = −qᵏ c_k`. -/
theorem eulerCoeff_succ {q : ℚ} (h0 : 0 < q) (h1 : q < 1) (k : ℕ) :
    (1 - q ^ (k + 1)) * eulerCoeff q (k + 1) = -(q ^ k * eulerCoeff q k) := by
  have hc := qCoeff_succ h0 h1 k
  unfold eulerCoeff
  rw [Nat.add_sub_cancel, tri_succ, pow_add q, pow_succ (-1 : ℚ)]
  linear_combination (-1 : ℚ) ^ k * q ^ (k * (k - 1) / 2) * q ^ k * (-1) * hc

/-- Stage `n`: `Σ_{k<n} c_k Xᵏ`. -/
noncomputable def eulerPoly (n : ℕ) : ℚ[X] := ∑ k ∈ range n, C (eulerCoeff q k) * X ^ k

/-- **Finite places.** The Euler stages agree modulo `(Xⁿ)`. -/
noncomputable def eulerTower : AdicCut ℚ[X] where
  ideal := xIdeal
  ideal_anti := xIdeal_anti
  stage := eulerPoly q
  compat n := by
    rw [eulerPoly, eulerPoly, Finset.sum_range_succ, add_sub_cancel_left]
    exact Ideal.mul_mem_left _ _ (Ideal.subset_span rfl)

/-- The realised stages `Eₙ(w) = Σ_{k<n} c_k wᵏ`. -/
noncomputable def eulerE (w : ℚ) (n : ℕ) : ℚ := ∑ k ∈ range n, eulerCoeff q k * w ^ k

theorem eval_eulerPoly (w : ℚ) (n : ℕ) : (eulerPoly q n).eval w = eulerE q w n := by
  rw [eulerPoly, eval_finset_sum, eulerE]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [eval_mul, eval_C, eval_pow, eval_X]

theorem eulerE_succ (w : ℚ) (n : ℕ) :
    eulerE q w (n + 1) = eulerE q w n + eulerCoeff q n * w ^ n := by
  rw [eulerE, eulerE, Finset.sum_range_succ]

/-- **The q-difference equation at the finite places**: `Eₙ₊₁(w) − Eₙ₊₁(qw) = −w·Eₙ(qw)`. -/
theorem euler_stage_fe {q : ℚ} (h0 : 0 < q) (h1 : q < 1) (w : ℚ) :
    ∀ n, eulerE q w (n + 1) - eulerE q (q * w) (n + 1) = -(w * eulerE q (q * w) n) := by
  intro n
  induction n with
  | zero => simp [eulerE]
  | succ n ih =>
    have e := eulerE_succ q (q * w) n
    rw [eulerE_succ q w (n + 1), eulerE_succ q (q * w) (n + 1), eulerE_succ q (q * w) n]
    have hc := eulerCoeff_succ h0 h1 n
    rw [mul_pow] at e ⊢
    linear_combination ih + w ^ (n + 1) * hc + e

/-! ## The patch `|w| < 1 − q` -/

variable {q}

/-- Each Euler term is dominated by the matching `e_q` term. -/
theorem abs_eulerTerm_le (h0 : 0 < q) (h1 : q < 1) (w : ℚ) (k : ℕ) :
    |eulerCoeff q k * w ^ k| ≤ qAbs q w k := by
  have hc := qCoeff_pos h0 h1 k
  have hT : q ^ (k * (k - 1) / 2) ≤ 1 := pow_le_one₀ h0.le h1.le
  have hT0 : 0 ≤ q ^ (k * (k - 1) / 2) := pow_nonneg h0.le _
  unfold eulerCoeff qAbs
  rw [abs_mul, abs_mul, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul,
    abs_of_nonneg hT0, abs_of_pos hc, abs_pow]
  have hw := pow_nonneg (abs_nonneg w) k
  nlinarith [mul_nonneg hc.le hw]

theorem abs_euler_sum_Ico_le (h0 : 0 < q) (h1 : q < 1) {w : ℚ} (hw : |w| < 1 - q) {n m : ℕ}
    (hnm : n ≤ m) : |∑ k ∈ Ico n m, eulerCoeff q k * w ^ k| ≤ qRate q w n :=
  calc |∑ k ∈ Ico n m, eulerCoeff q k * w ^ k|
      ≤ ∑ k ∈ Ico n m, |eulerCoeff q k * w ^ k| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ k ∈ Ico n m, qAbs q w k :=
        Finset.sum_le_sum fun k _ => abs_eulerTerm_le h0 h1 w k
    _ ≤ qRate q w n := sum_Ico_le_of_ratio (qRatio_lt_one h1 hw) (qAbs_nonneg h0 h1 w)
          (fun k _ => qAbs_ratio h0 h1 w k) hnm

/-- **`E_q(w)` on the patch `|w| < 1 − q`, in adelic form.** -/
noncomputable def eulerStep (h0 : 0 < q) (h1 : q < 1) (w : ℚ) (hw : |w| < 1 - q) :
    AdelicStep ℚ[X] ℚ where
  tower := eulerTower q
  real := evalRingHom w
  rate := qRate q w
  tail n m hnm := by
    show |(eulerPoly q m).eval w - (eulerPoly q n).eval w| ≤ qRate q w n
    rw [eval_eulerPoly, eval_eulerPoly, eulerE, eulerE, ← Finset.sum_range_add_sum_Ico _ hnm,
      add_sub_cancel_left]
    exact abs_euler_sum_Ico_le h0 h1 hw hnm
  rate_small ε hε := by
    obtain ⟨N, hN⟩ := qRate_eventually_small h0 h1 hw ε hε
    exact ⟨N, hN N le_rfl⟩

theorem eulerStep_realStage (h0 : 0 < q) (h1 : q < 1) (w : ℚ) (hw : |w| < 1 - q) (n : ℕ) :
    (eulerStep h0 h1 w hw).realStage n = eulerE q w n :=
  eval_eulerPoly q w n

/-- **Euler's q-difference equation on cuts**: `E_q(w) = (1 − w)·E_q(qw)` on the patch. -/
theorem euler_fe_agree (h0 : 0 < q) (h1 : q < 1) {w : ℚ} (hw : |w| < 1 - q) :
    Agree (eulerE q w) (fun n => (1 - w) * eulerE q (q * w) n) := by
  have hqw : |q * w| < 1 - q := by
    rw [abs_mul, abs_of_pos h0]
    have : q * |w| ≤ |w| := by nlinarith [abs_nonneg w]
    linarith
  intro ε hε
  obtain ⟨N, hN⟩ := qRate_eventually_small h0 h1 hqw ε hε
  refine ⟨N + 1, fun n hn => ?_⟩
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  have hfe := euler_stage_fe h0 h1 w m
  have e1 := eulerE_succ q (q * w) m
  have hdiff : eulerE q w (m + 1) - (1 - w) * eulerE q (q * w) (m + 1) =
      w * (eulerCoeff q m * (q * w) ^ m) := by
    linear_combination hfe + w * e1
  rw [hdiff, abs_mul]
  have hwle : |w| ≤ 1 := by linarith
  have hterm : |eulerCoeff q m * (q * w) ^ m| ≤ qRate q (q * w) m := by
    have := abs_euler_sum_Ico_le h0 h1 hqw (Nat.le_succ m)
    simpa using this
  have hsmall := hN m (by omega)
  calc |w| * |eulerCoeff q m * (q * w) ^ m| ≤ 1 * |eulerCoeff q m * (q * w) ^ m| :=
        mul_le_mul_of_nonneg_right hwle (abs_nonneg _)
    _ ≤ qRate q (q * w) m := by rw [one_mul]; exact hterm
    _ ≤ ε := hsmall.le

end QOU.Core.QExpEulerStep
