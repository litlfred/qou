import QOU.Core.ExpCutAdd
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Algebra.Polynomial.Div
import Mathlib.Tactic.LinearCombination

/-!
# QOU.Core.ExpLogCut — `exp (log a) = a` at finite stage, over `ℚ`

Strangler shard S2 (2026-12-05), step 2 towards `log (ab) = log a + log b` on cuts (research
card "Over ℚ, starting from exp"). `log a` is the odd tower `Sₙ(y) = Σ_{k<n} 2y^{2k+1}/(2k+1)`
at `y = (a−1)/(a+1)` (`QOU.Core.OddModulus.logCut`), and `exp` is the divided-power tower
`E_M(x) = Σ_{k<M} γₖ(x)` (`QOU.Core.ExpStep`). The composite stage is the polynomial
`P_{M,n} = Σ_{k<M} γₖ(1) Sₙ(X)ᵏ ∈ ℚ[X]`.

* **The identity, to order `min M (2n)`** (`coeff_Pn_eq`): the coefficients of `P_{M+1,n}`
  are `1, 2, 2, 2, …`, those of `(1+X)/(1−X)`, up to degree `min M (2n)`. Proof: the two
  exact polynomial identities `(1 − X²) Sₙ' = 2(1 − X^{2n})` (a geometric sum) and
  `E_{M+1}' = E_M` (`(k+1)γ_{k+1}(1) = γₖ(1)`) give `(1 − X²) P' − 2P ≡ 0` below that degree,
  and the resulting coefficient recursion `(j+1)p_{j+1} = 2pⱼ + (j−1)p_{j−1}` has the unique
  solution `1, 2, 2, …`. No power-series composition and no analysis.
* **Domination** (`coeff_Pn_le`): every coefficient of every stage lies in `[0, 2]`
  (`[0, 1]` at degree 0), since all coefficients are non-negative and the stages increase
  coefficientwise to a stage where the identity applies.
* **The evaluation estimate** (`abs_expLog_stage_sub_le`): for `a > 0`, with `y = (a−1)/(a+1)`,
  `|E_{m+1}(S_m(y)) − a| ≤ 4|y|^{m+1}/(1 − |y|)`.

Over `ℚ`; no limit, no `ℝ`, no axiom.

No `sorry`, no axiom, no empirical input.
-/

open Polynomial Finset QOU.Core.ExpStep QOU.Core.OddPowerStep

namespace QOU.Core.ExpLogCut

noncomputable def sPoly (n : ℕ) : ℚ[X] := ∑ k ∈ range n, C (artanhCoeff k) * X ^ (2 * k + 1)

noncomputable def Pn (M n : ℕ) : ℚ[X] := ∑ k ∈ range M, C (γ.dpow k 1) * sPoly n ^ k

theorem derivative_sPoly (n : ℕ) :
    derivative (sPoly n) = C 2 * ∑ k ∈ range n, (X ^ 2) ^ k := by
  rw [sPoly, derivative_sum, mul_sum]
  refine sum_congr rfl fun k _ => ?_
  rw [derivative_C_mul_X_pow, ← pow_mul, show 2 * k + 1 - 1 = 2 * k by omega]
  congr 2
  rw [artanhCoeff]
  push_cast
  exact div_mul_cancel₀ _ (by positivity)

theorem one_sub_sq_mul_derivative_sPoly (n : ℕ) :
    (1 - X ^ 2) * derivative (sPoly n) = C 2 * (1 - X ^ (2 * n)) := by
  rw [derivative_sPoly, mul_left_comm, mul_comm (1 - X ^ 2), geom_sum_mul_neg, pow_mul]

theorem derivative_Pn (M n : ℕ) :
    derivative (Pn (M + 1) n) = derivative (sPoly n) * Pn M n := by
  rw [Pn, Pn, sum_range_succ', derivative_add, derivative_sum, mul_sum]
  simp only [pow_zero, mul_one, derivative_C, add_zero]
  refine sum_congr rfl fun k _ => ?_
  rw [derivative_C_mul, derivative_pow]
  have h := succ_mul_γ k 1
  rw [one_mul] at h
  simp only [Nat.add_sub_cancel]
  rw [show (C (γ.dpow k 1) : ℚ[X]) = C ((k + 1 : ℚ) * γ.dpow (k + 1) 1) by rw [h]]
  push_cast
  rw [C_mul, C_add, C_1]
  ring

theorem Pn_succ (M n : ℕ) : Pn (M + 1) n = Pn M n + C (γ.dpow M 1) * sPoly n ^ M := by
  rw [Pn, Pn, sum_range_succ]

theorem X_dvd_sPoly (n : ℕ) : X ∣ sPoly n := by
  rw [sPoly]
  refine dvd_sum fun k _ => dvd_mul_of_dvd_right ?_ _
  exact dvd_pow_self X (by omega)

/-- The ODE defect: `(1 − X²) Q' − 2Q = −2X^{2n} Pₘ − 2γ_M(1) s^M`. -/
theorem ode_defect (M n : ℕ) :
    (1 - X ^ 2) * derivative (Pn (M + 1) n) - C 2 * Pn (M + 1) n
      = -(C 2 * (X ^ (2 * n) * Pn M n + C (γ.dpow M 1) * sPoly n ^ M)) := by
  rw [derivative_Pn, ← mul_assoc, one_sub_sq_mul_derivative_sPoly, Pn_succ]
  ring

theorem coeff_defect_zero (M n : ℕ) {j : ℕ} (hj : j < min M (2 * n)) :
    ((1 - X ^ 2) * derivative (Pn (M + 1) n) - C 2 * Pn (M + 1) n).coeff j = 0 := by
  rw [ode_defect, coeff_neg, coeff_C_mul, coeff_add, coeff_X_pow_mul', if_neg (by omega),
    coeff_C_mul]
  have h : X ^ M ∣ sPoly n ^ M := pow_dvd_pow_of_dvd (X_dvd_sPoly n) M
  rw [X_pow_dvd_iff.mp h j (by omega)]
  simp

/-- The coefficient recursion. -/
theorem coeff_recursion (M n : ℕ) {j : ℕ} (hj : j < min M (2 * n)) :
    (Pn (M + 1) n).coeff (j + 1) * (j + 1)
      - (if 2 ≤ j then (Pn (M + 1) n).coeff (j - 1) * (j - 1 : ℕ) else 0)
      - 2 * (Pn (M + 1) n).coeff j = 0 := by
  have h := coeff_defect_zero M n hj
  rw [coeff_sub, sub_mul, one_mul, coeff_sub, coeff_X_pow_mul', coeff_derivative,
    coeff_C_mul] at h
  split_ifs at h ⊢ with h2
  · rw [coeff_derivative, show j - 2 + 1 = j - 1 by omega] at h
    have : ((j - 2 : ℕ) : ℚ) + 1 = ((j - 1 : ℕ) : ℚ) := by
      rw [show j - 1 = (j - 2) + 1 by omega]; push_cast; ring
    rw [this] at h
    linarith
  · linarith

theorem coeff_zero_Pn (M n : ℕ) : (Pn (M + 1) n).coeff 0 = 1 := by
  rw [Pn, sum_range_succ', coeff_add, finset_sum_coeff]
  simp only [pow_zero, mul_one, coeff_C_zero]
  have h0 : ∀ k ∈ range M, (C (γ.dpow (k + 1) 1) * sPoly n ^ (k + 1)).coeff 0 = 0 := by
    intro k _
    have h : X ^ (k + 1) ∣ sPoly n ^ (k + 1) := pow_dvd_pow_of_dvd (X_dvd_sPoly n) _
    rw [coeff_C_mul, X_pow_dvd_iff.mp h 0 (by omega), mul_zero]
  rw [sum_eq_zero h0, zero_add]
  exact γ.dpow_zero Submodule.mem_top

/-- The target coefficients `1, 2, 2, 2, …` of `(1 + X)/(1 − X)`. -/
def f (j : ℕ) : ℚ := if j = 0 then 1 else 2

/-- **`exp ∘ 2artanh = (1+X)/(1−X)` to order `min M (2n)`.** -/
theorem coeff_Pn_eq (M n : ℕ) : ∀ j, j ≤ min M (2 * n) → (Pn (M + 1) n).coeff j = f j := by
  intro j
  induction j using Nat.strong_induction_on with
  | _ j ih =>
    intro hj
    rcases j with _ | j
    · rw [coeff_zero_Pn]; rfl
    · have hr := coeff_recursion M n (j := j) (by omega)
      have hj0 := ih j (by omega) (by omega)
      simp only [f] at hj0 ⊢
      simp only [Nat.succ_ne_zero, if_false]
      rcases j with _ | j
      · simp at hj0 hr; linarith
      · rw [hj0, if_neg (Nat.succ_ne_zero j)] at hr
        split_ifs at hr with h2
        · have hj1 := ih j (by omega) (by omega)
          simp only [f] at hj1
          rw [show j + 1 - 1 = j by omega] at hr
          rw [hj1] at hr
          rcases j with _ | j
          · omega
          · simp only [Nat.succ_ne_zero, if_false] at hr
            push_cast at hr
            have : (Pn (M + 1) n).coeff (j + 1 + 1 + 1) * ((j : ℚ) + 3) = 2 * ((j : ℚ) + 3) := by
              linarith
            exact mul_right_cancel₀ (by positivity) this
        · have : j = 0 := by omega
          subst this
          push_cast at hr
          linarith

/-! ## Coefficientwise order -/

/-- Non-negative coefficients. -/
def NN (p : ℚ[X]) : Prop := ∀ j, 0 ≤ p.coeff j

/-- Coefficientwise `≤`. -/
def CLe (p q : ℚ[X]) : Prop := ∀ j, p.coeff j ≤ q.coeff j

theorem NN.add {p q : ℚ[X]} (hp : NN p) (hq : NN q) : NN (p + q) := fun j => by
  rw [coeff_add]; exact add_nonneg (hp j) (hq j)

theorem NN.mul {p q : ℚ[X]} (hp : NN p) (hq : NN q) : NN (p * q) := fun j => by
  rw [coeff_mul]; exact sum_nonneg fun x _ => mul_nonneg (hp _) (hq _)

theorem NN.pow {p : ℚ[X]} (hp : NN p) (k : ℕ) : NN (p ^ k) := by
  induction k with
  | zero => intro j; rw [pow_zero, coeff_one]; split_ifs <;> norm_num
  | succ k ih => rw [pow_succ]; exact ih.mul hp

theorem NN.C_mul_X_pow {c : ℚ} (hc : 0 ≤ c) (m : ℕ) : NN (C c * X ^ m) := fun j => by
  rw [coeff_C_mul_X_pow]; split_ifs <;> simp [hc]

theorem NN.sum {ι : Type*} (s : Finset ι) {f : ι → ℚ[X]} (h : ∀ i ∈ s, NN (f i)) :
    NN (∑ i ∈ s, f i) := fun j => by
  rw [finset_sum_coeff]; exact sum_nonneg fun i hi => h i hi j

theorem CLe.mul {p q p' q' : ℚ[X]} (hp : NN p) (hq : NN q) (h1 : CLe p p') (h2 : CLe q q') :
    CLe (p * q) (p' * q') := fun j => by
  rw [coeff_mul, coeff_mul]
  exact sum_le_sum fun x _ => mul_le_mul (h1 _) (h2 _) (hq _) ((hp _).trans (h1 _))

theorem CLe.pow {p q : ℚ[X]} (hp : NN p) (h : CLe p q) (k : ℕ) : CLe (p ^ k) (q ^ k) := by
  induction k with
  | zero => intro j; exact le_rfl
  | succ k ih => rw [pow_succ, pow_succ]; exact ih.mul (hp.pow k) hp h

theorem CLe.C_mul {p q : ℚ[X]} {c : ℚ} (hc : 0 ≤ c) (h : CLe p q) : CLe (C c * p) (C c * q) :=
  fun j => by rw [coeff_C_mul, coeff_C_mul]; exact mul_le_mul_of_nonneg_left (h j) hc

theorem sPoly_NN (n : ℕ) : NN (sPoly n) :=
  NN.sum _ fun k _ => NN.C_mul_X_pow (by rw [artanhCoeff]; positivity) _

theorem sPoly_mono {n n' : ℕ} (h : n ≤ n') : CLe (sPoly n) (sPoly n') := fun j => by
  rw [sPoly, sPoly, ← sum_range_add_sum_Ico _ h, coeff_add]
  have := NN.sum (Ico n n') (f := fun k => C (artanhCoeff k) * X ^ (2 * k + 1))
    (fun k _ => NN.C_mul_X_pow (by rw [artanhCoeff]; positivity) _) j
  linarith

theorem γ_one_nonneg (k : ℕ) : 0 ≤ γ.dpow k 1 := γ_nonneg k zero_le_one

theorem Pn_NN (M n : ℕ) : NN (Pn M n) :=
  NN.sum _ fun k _ => fun j => by
    rw [coeff_C_mul]; exact mul_nonneg (γ_one_nonneg k) ((sPoly_NN n).pow k j)

theorem Pn_mono {M M' n n' : ℕ} (hM : M ≤ M') (hn : n ≤ n') : CLe (Pn M n) (Pn M' n') :=
  fun j => by
    have h1 : (Pn M n).coeff j ≤ (Pn M n').coeff j := by
      rw [Pn, Pn, finset_sum_coeff, finset_sum_coeff]
      exact sum_le_sum fun k _ => (CLe.C_mul (γ_one_nonneg k)
        ((sPoly_mono hn).pow (sPoly_NN n) k)) j
    have h2 : (Pn M n').coeff j ≤ (Pn M' n').coeff j := by
      rw [Pn, Pn, ← sum_range_add_sum_Ico _ hM, coeff_add]
      have := NN.sum (Ico M M') (f := fun k => C (γ.dpow k 1) * sPoly n' ^ k)
        (fun k _ => fun i => by
          rw [coeff_C_mul]; exact mul_nonneg (γ_one_nonneg k) ((sPoly_NN n').pow k i)) j
      linarith
    exact h1.trans h2

/-- **Domination.** Every coefficient of every stage is at most the target coefficient. -/
theorem coeff_Pn_le (M n j : ℕ) : (Pn M n).coeff j ≤ f j := by
  have h := Pn_mono (M := M) (M' := max M j + 1) (n := n) (n' := max n j)
    (by omega) (le_max_left _ _) j
  rw [coeff_Pn_eq (max M j) (max n j) j (by omega)] at h
  exact h

/-! ## Evaluation -/

theorem head_mul (y : ℚ) (K : ℕ) :
    (∑ i ∈ range (K + 1), f i * y ^ i) * (1 - y) = 1 + y - 2 * y ^ (K + 1) := by
  induction K with
  | zero => simp [f]; ring
  | succ K ih =>
    rw [sum_range_succ, add_mul, ih]
    simp only [f, Nat.succ_ne_zero, if_false]
    ring

theorem geom_Ico_le' {r : ℚ} (h0 : 0 ≤ r) (a b : ℕ) :
    (∑ i ∈ Ico a b, r ^ i) * (1 - r) ≤ r ^ a := by
  rcases le_total a b with hab | hab
  · have e : ∑ i ∈ Ico a b, r ^ i = r ^ a * ∑ i ∈ range (b - a), r ^ i := by
      rw [sum_Ico_eq_sum_range, mul_sum]
      exact sum_congr rfl fun i _ => by rw [pow_add]
    rw [e, mul_assoc, geom_sum_mul_neg]
    have : 0 ≤ r ^ (b - a) := pow_nonneg h0 _
    have : 0 ≤ r ^ a := pow_nonneg h0 _
    nlinarith
  · rw [Ico_eq_empty_of_le hab, sum_empty, zero_mul]; exact pow_nonneg h0 _

/-- **The evaluation estimate.** For `|y| < 1` the stage `E_{M+1}(Sₙ(y))` is within
`4|y|^{K+1}/(1 − |y|)` of `(1+y)/(1−y)`, `K = min M (2n)`. -/
theorem abs_eval_Pn_sub_le {y : ℚ} (hy : |y| < 1) (M n : ℕ) :
    |(Pn (M + 1) n).eval y - (1 + y) / (1 - y)| ≤
      4 * |y| ^ (min M (2 * n) + 1) / (1 - |y|) := by
  set K := min M (2 * n)
  set p := Pn (M + 1) n
  set N := max (p.natDegree + 1) (K + 1)
  have hr0 : 0 ≤ |y| := abs_nonneg y
  have hd : 0 < 1 - |y| := by linarith
  have hy1 : 0 < 1 - y := by linarith [le_abs_self y]
  have hev : p.eval y = ∑ i ∈ range N, p.coeff i * y ^ i := eval_eq_sum_range' (by omega) y
  rw [hev, ← sum_range_add_sum_Ico _ (show K + 1 ≤ N by omega)]
  have hhead : ∑ i ∈ range (K + 1), p.coeff i * y ^ i = ∑ i ∈ range (K + 1), f i * y ^ i :=
    sum_congr rfl fun i hi => by rw [coeff_Pn_eq M n i (by simp at hi; omega)]
  rw [hhead]
  have hA : ∑ i ∈ range (K + 1), f i * y ^ i = (1 + y) / (1 - y) - 2 * y ^ (K + 1) / (1 - y) := by
    have h := head_mul y K
    rw [eq_sub_iff_add_eq, eq_div_iff hy1.ne', add_mul, h, div_mul_cancel₀ _ hy1.ne']
    ring
  rw [hA]
  have htail : |∑ i ∈ Ico (K + 1) N, p.coeff i * y ^ i| ≤ 2 * |y| ^ (K + 1) / (1 - |y|) := by
    rw [le_div_iff₀ hd]
    calc |∑ i ∈ Ico (K + 1) N, p.coeff i * y ^ i| * (1 - |y|)
        ≤ (∑ i ∈ Ico (K + 1) N, 2 * |y| ^ i) * (1 - |y|) := by
          refine mul_le_mul_of_nonneg_right ((abs_sum_le_sum_abs _ _).trans
            (sum_le_sum fun i _ => ?_)) hd.le
          rw [abs_mul, abs_pow, abs_of_nonneg (Pn_NN _ _ i)]
          exact mul_le_mul_of_nonneg_right ((coeff_Pn_le _ _ i).trans
            (by unfold f; split_ifs <;> norm_num)) (pow_nonneg hr0 _)
      _ = 2 * ((∑ i ∈ Ico (K + 1) N, |y| ^ i) * (1 - |y|)) := by rw [← mul_sum]; ring
      _ ≤ 2 * |y| ^ (K + 1) := by
          have := geom_Ico_le' hr0 (K + 1) N; linarith
  have hlast : |2 * y ^ (K + 1) / (1 - y)| ≤ 2 * |y| ^ (K + 1) / (1 - |y|) := by
    rw [abs_div, abs_mul, abs_pow, abs_of_pos hy1, abs_two]
    exact div_le_div_of_nonneg_left (by positivity) hd (by linarith [le_abs_self y])
  have e4 : 4 * |y| ^ (K + 1) / (1 - |y|) =
      2 * |y| ^ (K + 1) / (1 - |y|) + 2 * |y| ^ (K + 1) / (1 - |y|) := by ring
  rw [e4]
  calc |(1 + y) / (1 - y) - 2 * y ^ (K + 1) / (1 - y) + ∑ i ∈ Ico (K + 1) N, p.coeff i * y ^ i
        - (1 + y) / (1 - y)|
      = |∑ i ∈ Ico (K + 1) N, p.coeff i * y ^ i - 2 * y ^ (K + 1) / (1 - y)| := by ring_nf
    _ ≤ |∑ i ∈ Ico (K + 1) N, p.coeff i * y ^ i| + |2 * y ^ (K + 1) / (1 - y)| := abs_sub _ _
    _ ≤ _ := add_le_add htail hlast

/-! ## The real-place reading at `y = (a−1)/(a+1)` -/

theorem eval_sPoly (n : ℕ) (y : ℚ) :
    (sPoly n).eval y = QOU.Core.OddModulus.S artanhCoeff n y := by
  rw [sPoly, eval_finset_sum, QOU.Core.OddModulus.S]
  exact sum_congr rfl fun k _ => by rw [eval_mul, eval_C, eval_pow, eval_X]

theorem eval_Pn (M n : ℕ) (y : ℚ) :
    (Pn M n).eval y = QOU.Core.ExpCutAdd.E M (QOU.Core.OddModulus.S artanhCoeff n y) := by
  rw [Pn, eval_finset_sum, QOU.Core.ExpCutAdd.E]
  refine sum_congr rfl fun k _ => ?_
  rw [eval_mul, eval_C, eval_pow, eval_sPoly, γ_one_mul_pow]

theorem logPoint_ratio {a : ℚ} (ha : 0 < a) :
    (1 + logPoint a) / (1 - logPoint a) = a := by
  have h1 : a + 1 ≠ 0 := by linarith
  have hi : (a + 1) * (a + 1)⁻¹ = 1 := mul_inv_cancel₀ h1
  have hne : 1 - logPoint a ≠ 0 := by
    rw [logPoint, div_eq_mul_inv]
    intro h
    have : (2 : ℚ) * (a + 1)⁻¹ = 0 := by linear_combination hi + h
    rcases mul_eq_zero.mp this with h' | h'
    · norm_num at h'
    · exact inv_ne_zero h1 h'
  rw [div_eq_iff hne, logPoint, div_eq_mul_inv]
  linear_combination (a - 1) * hi

/-- **`exp (log a) = a` at finite stage.** -/
theorem abs_expLog_stage_sub_le {a : ℚ} (ha : 0 < a) (m : ℕ) :
    |QOU.Core.ExpCutAdd.E (m + 1) (QOU.Core.OddModulus.S artanhCoeff m (logPoint a)) - a| ≤
      4 * |logPoint a| ^ (m + 1) / (1 - |logPoint a|) := by
  have hy : |logPoint a| < 1 := by
    have h := logPoint_sq_lt_one ha
    rw [← sq_abs] at h
    nlinarith [abs_nonneg (logPoint a)]
  have h := abs_eval_Pn_sub_le hy m m
  rw [eval_Pn, logPoint_ratio ha, show min m (2 * m) = m by omega] at h
  exact h

end QOU.Core.ExpLogCut
