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
  stages. This is the cut form of the real q-difference of `qExpEuler` (stage 1 of the
  QHankel cut chain).
* **The whole line** (`eulerStepAll`, `euler_fe_agree_all`): the Gaussian factor makes the
  terms halve past an index `N` with `q^N |w| ≤ (1 − q)/2`, so every rational `w` gives a
  located cut and the q-difference equation holds there.
* **Iterate and zeros** (`euler_iter_agree`, `euler_zero_agree`): `E_q(w) = (w; q)_r E_q(qʳw)`
  on cuts, hence the stages at `w = q^{−s}` tend to `0`. These are the cut forms of
  `QHankelReal.qExpEuler_iter` and `QHankelReal.qExpEuler_neg_pow_zero`.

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

/-! ## The whole line: Euler's series is entire

The Gaussian factor makes the term ratio `qᵏ|w|/(1 − q^{k+1})` tend to `0`, so for every
rational `w` the terms halve from some index `N` on (any `N` with `q^N |w| ≤ (1 − q)/2`).
This gives a located cut at every `w`, with no patch. -/

/-- The absolute Euler terms `q^{k(k−1)/2}|w|ᵏ/(q;q)_k`. -/
def eAbs (q w : ℚ) (k : ℕ) : ℚ := |eulerCoeff q k * w ^ k|

theorem eAbs_nonneg (w : ℚ) (k : ℕ) : 0 ≤ eAbs q w k := abs_nonneg _

/-- If `qᵏ|w| ≤ ρ(1 − q)` then `a_{k+1} ≤ ρ a_k`. -/
theorem eAbs_ratio (h0 : 0 < q) (h1 : q < 1) (w : ℚ) {ρ : ℚ} (hρ : 0 ≤ ρ) {k : ℕ}
    (hk : q ^ k * |w| ≤ ρ * (1 - q)) : eAbs q w (k + 1) ≤ ρ * eAbs q w k := by
  have hf : 1 - q ≤ 1 - q ^ (k + 1) := by
    have : q ^ (k + 1) ≤ q := pow_le_of_le_one h0.le h1.le (Nat.succ_ne_zero k)
    linarith
  have hfp : 0 < 1 - q ^ (k + 1) := by linarith
  have hc := eulerCoeff_succ h0 h1 k
  have e : (1 - q ^ (k + 1)) * (eulerCoeff q (k + 1) * w ^ (k + 1)) =
      -(q ^ k * w) * (eulerCoeff q k * w ^ k) := by
    rw [pow_succ w]; linear_combination w ^ k * w * hc
  have key : (1 - q ^ (k + 1)) * eAbs q w (k + 1) = q ^ k * |w| * eAbs q w k := by
    unfold eAbs
    calc (1 - q ^ (k + 1)) * |eulerCoeff q (k + 1) * w ^ (k + 1)|
        = |(1 - q ^ (k + 1)) * (eulerCoeff q (k + 1) * w ^ (k + 1))| := by
          rw [abs_mul (1 - q ^ (k + 1)), abs_of_pos hfp]
      _ = |-(q ^ k * w) * (eulerCoeff q k * w ^ k)| := by rw [e]
      _ = q ^ k * |w| * |eulerCoeff q k * w ^ k| := by
          rw [abs_mul, abs_neg, abs_mul, abs_of_pos (pow_pos h0 k)]
  have ha := eAbs_nonneg (q := q) w k
  have ha1 := eAbs_nonneg (q := q) w (k + 1)
  refine le_of_mul_le_mul_left ?_ hfp
  rw [key]
  calc q ^ k * |w| * eAbs q w k ≤ ρ * (1 - q) * eAbs q w k :=
        mul_le_mul_of_nonneg_right hk ha
    _ ≤ ρ * (1 - q ^ (k + 1)) * eAbs q w k := by
        apply mul_le_mul_of_nonneg_right _ ha
        exact mul_le_mul_of_nonneg_left hf hρ
    _ = (1 - q ^ (k + 1)) * (ρ * eAbs q w k) := by ring

/-- A halving index exists for every `w`. -/
theorem exists_halving_index (h0 : 0 < q) (h1 : q < 1) (w : ℚ) :
    ∃ N : ℕ, q ^ N * |w| ≤ (1 - q) / 2 := by
  have hd : 0 < (1 - q) / 2 / (|w| + 1) := by
    have : 0 < 1 - q := by linarith
    positivity
  obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one hd h1
  refine ⟨N, ?_⟩
  have hw := abs_nonneg w
  have hqN := (pow_pos h0 N).le
  rw [lt_div_iff₀ (by positivity)] at hN
  nlinarith

theorem eAbs_halves (h0 : 0 < q) (h1 : q < 1) {w : ℚ} {N : ℕ}
    (hN : q ^ N * |w| ≤ (1 - q) / 2) {k : ℕ} (hk : N ≤ k) :
    eAbs q w (k + 1) ≤ 1 / 2 * eAbs q w k := by
  refine eAbs_ratio h0 h1 w (by norm_num) ?_
  have : q ^ k ≤ q ^ N := pow_le_pow_of_le_one h0.le h1.le hk
  nlinarith [abs_nonneg w]

/-- The entire rate: the terms up to the halving index, then twice the current term. -/
def eRate (q w : ℚ) (N n : ℕ) : ℚ := ∑ k ∈ Ico n N, eAbs q w k + 2 * eAbs q w (max n N)

theorem sum_Ico_eAbs_le (h0 : 0 < q) (h1 : q < 1) {w : ℚ} {N : ℕ}
    (hN : q ^ N * |w| ≤ (1 - q) / 2) {n m : ℕ} (hnm : n ≤ m) :
    ∑ k ∈ Ico n m, eAbs q w k ≤ eRate q w N n := by
  have hrat : ∀ {a : ℕ}, N ≤ a → ∀ {b : ℕ}, a ≤ b →
      ∑ k ∈ Ico a b, eAbs q w k ≤ 2 * eAbs q w a := by
    intro a ha b hab
    have := sum_Ico_le_of_ratio (a := eAbs q w) (ρ := 1 / 2) (by norm_num)
      (eAbs_nonneg w) (n := a) (fun k hk => eAbs_halves h0 h1 hN (ha.trans hk)) hab
    norm_num at this ⊢; linarith
  unfold eRate
  rcases le_total N n with hNn | hnN
  · rw [max_eq_left hNn, Finset.Ico_eq_empty_of_le hNn, Finset.sum_empty, zero_add]
    exact hrat hNn hnm
  · rw [max_eq_right hnN]
    have hsub : ∑ k ∈ Ico n m, eAbs q w k ≤ ∑ k ∈ Ico n (max m N), eAbs q w k :=
      Finset.sum_le_sum_of_subset_of_nonneg (Finset.Ico_subset_Ico le_rfl (le_max_left _ _))
        (fun k _ _ => eAbs_nonneg w k)
    rw [← Finset.sum_Ico_consecutive _ hnN (le_max_right m N)] at hsub
    have := hrat (le_refl N) (le_max_right m N)
    linarith

theorem eAbs_geom (h0 : 0 < q) (h1 : q < 1) {w : ℚ} {N : ℕ}
    (hN : q ^ N * |w| ≤ (1 - q) / 2) (d : ℕ) :
    eAbs q w (N + d) ≤ eAbs q w N * (1 / 2) ^ d := by
  induction d with
  | zero => simp
  | succ d ih =>
    have := eAbs_halves h0 h1 hN (k := N + d) (Nat.le_add_right N d)
    rw [← add_assoc, pow_succ]
    nlinarith [eAbs_nonneg (q := q) w (N + d)]

/-- The terms tend to `0`. -/
theorem eAbs_small (h0 : 0 < q) (h1 : q < 1) {w : ℚ} {N : ℕ}
    (hN : q ^ N * |w| ≤ (1 - q) / 2) (ε : ℚ) (hε : 0 < ε) :
    ∃ M, N ≤ M ∧ ∀ n, M ≤ n → 2 * eAbs q w n < ε := by
  have hA := eAbs_nonneg (q := q) w N
  obtain ⟨d, hd⟩ := exists_pow_lt_of_lt_one (div_pos hε (by positivity : (0 : ℚ) < 2 * eAbs q w N + 1))
    (by norm_num : (1 / 2 : ℚ) < 1)
  refine ⟨N + d, Nat.le_add_right N d, fun n hn => ?_⟩
  obtain ⟨e, rfl⟩ : ∃ e, n = N + (d + e) := ⟨n - N - d, by omega⟩
  have hg := eAbs_geom h0 h1 hN (d + e)
  have hp : (1 / 2 : ℚ) ^ (d + e) ≤ (1 / 2) ^ d :=
    pow_le_pow_of_le_one (by norm_num) (by norm_num) (Nat.le_add_right d e)
  rw [lt_div_iff₀ (by positivity)] at hd
  have hp0 : (0 : ℚ) ≤ (1 / 2) ^ (d + e) := by positivity
  nlinarith [mul_le_mul_of_nonneg_left hp hA]

/-- **`E_q(w)` at every rational `w`, in adelic form** (`N` a halving index). -/
noncomputable def eulerStepAll (h0 : 0 < q) (h1 : q < 1) (w : ℚ) (N : ℕ)
    (hN : q ^ N * |w| ≤ (1 - q) / 2) : AdelicStep ℚ[X] ℚ where
  tower := eulerTower q
  real := evalRingHom w
  rate := eRate q w N
  tail n m hnm := by
    show |(eulerPoly q m).eval w - (eulerPoly q n).eval w| ≤ eRate q w N n
    rw [eval_eulerPoly, eval_eulerPoly, eulerE, eulerE, ← Finset.sum_range_add_sum_Ico _ hnm,
      add_sub_cancel_left]
    exact (Finset.abs_sum_le_sum_abs _ _).trans (sum_Ico_eAbs_le h0 h1 hN hnm)
  rate_small ε hε := by
    obtain ⟨M, hNM, hM⟩ := eAbs_small h0 h1 hN ε hε
    refine ⟨M, ?_⟩
    unfold eRate
    rw [max_eq_left hNM, Finset.Ico_eq_empty_of_le hNM, Finset.sum_empty, zero_add]
    exact hM M le_rfl

theorem eulerStepAll_realStage (h0 : 0 < q) (h1 : q < 1) (w : ℚ) (N : ℕ)
    (hN : q ^ N * |w| ≤ (1 - q) / 2) (n : ℕ) :
    (eulerStepAll h0 h1 w N hN).realStage n = eulerE q w n :=
  eval_eulerPoly q w n

/-- **Euler's q-difference equation on cuts, at every rational `w`.** -/
theorem euler_fe_agree_all (h0 : 0 < q) (h1 : q < 1) (w : ℚ) :
    Agree (eulerE q w) (fun n => (1 - w) * eulerE q (q * w) n) := by
  obtain ⟨N, hN⟩ := exists_halving_index h0 h1 w
  intro ε hε
  obtain ⟨M, -, hM⟩ := eAbs_small h0 h1 hN (ε / (|w| + 1)) (by positivity)
  refine ⟨M + 1, fun n hn => ?_⟩
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  have hfe := euler_stage_fe h0 h1 w m
  have e1 := eulerE_succ q (q * w) m
  have hdiff : eulerE q w (m + 1) - (1 - w) * eulerE q (q * w) (m + 1) =
      w * (eulerCoeff q m * (q * w) ^ m) := by
    linear_combination hfe + w * e1
  rw [hdiff, abs_mul]
  have hterm : |eulerCoeff q m * (q * w) ^ m| ≤ eAbs q w m := by
    unfold eAbs
    rw [mul_pow, abs_mul, abs_mul, abs_mul, abs_of_pos (pow_pos h0 m)]
    have hqm : q ^ m ≤ 1 := pow_le_one₀ h0.le h1.le
    have := mul_nonneg (abs_nonneg (eulerCoeff q m)) (abs_nonneg (w ^ m))
    nlinarith
  have hsmall := hM m (by omega)
  have hw := abs_nonneg w
  have hA := eAbs_nonneg (q := q) w m
  calc |w| * |eulerCoeff q m * (q * w) ^ m| ≤ |w| * eAbs q w m :=
        mul_le_mul_of_nonneg_left hterm hw
    _ ≤ (|w| + 1) * eAbs q w m := by nlinarith
    _ ≤ (|w| + 1) * (ε / (|w| + 1)) := by
        apply mul_le_mul_of_nonneg_left _ (by positivity); linarith
    _ = ε := by rw [mul_comm]; exact div_mul_cancel₀ ε (by positivity)

/-- Scaling both sides of an `Agree` by a constant. -/
theorem agree_const_mul (c : ℚ) {s t : ℕ → ℚ} (h : Agree s t) :
    Agree (fun n => c * s n) (fun n => c * t n) := by
  intro ε hε
  obtain ⟨N, hN⟩ := h (ε / (|c| + 1)) (by positivity)
  refine ⟨N, fun n hn => ?_⟩
  rw [← mul_sub, abs_mul]
  have := hN n hn
  have hc := abs_nonneg c
  calc |c| * |s n - t n| ≤ (|c| + 1) * (ε / (|c| + 1)) := by
        apply mul_le_mul (by linarith) this (abs_nonneg _) (by linarith)
    _ = ε := by rw [mul_comm]; exact div_mul_cancel₀ ε (by positivity)

/-- The finite q-Pochhammer `(w; q)_r = ∏_{j<r} (1 − w qʲ)`. -/
def wPoch (q w : ℚ) (r : ℕ) : ℚ := ∏ j ∈ range r, (1 - w * q ^ j)

/-- **Iterated q-difference equation on cuts**: `E_q(w) = (w; q)_r · E_q(qʳ w)`.
The cut form of `QHankelReal.qExpEuler_iter`. -/
theorem euler_iter_agree (h0 : 0 < q) (h1 : q < 1) (w : ℚ) (r : ℕ) :
    Agree (eulerE q w) (fun n => wPoch q w r * eulerE q (q ^ r * w) n) := by
  induction r with
  | zero => simpa [wPoch] using Agree.refl (eulerE q w)
  | succ r ih =>
    have h2 := agree_const_mul (wPoch q w r) (euler_fe_agree_all h0 h1 (q ^ r * w))
    have h3 : (fun n => wPoch q w r * ((1 - q ^ r * w) * eulerE q (q * (q ^ r * w)) n)) =
        (fun n => wPoch q w (r + 1) * eulerE q (q ^ (r + 1) * w) n) := by
      funext n
      rw [wPoch, wPoch, Finset.prod_range_succ, pow_succ, show q * (q ^ r * w) = q ^ r * q * w
        by ring]
      ring
    rw [h3] at h2
    exact ih.trans h2

/-- **The zeros `E_q(q^{−s}) = 0` on cuts**: the stages at `w = q^{−s}` tend to `0`.
The cut form of `QHankelReal.qExpEuler_neg_pow_zero`. -/
theorem euler_zero_agree (h0 : 0 < q) (h1 : q < 1) (s : ℕ) :
    Agree (eulerE q (q ^ s)⁻¹) (fun _ => 0) := by
  have h := euler_iter_agree h0 h1 (q ^ s)⁻¹ (s + 1)
  have hz : wPoch q (q ^ s)⁻¹ (s + 1) = 0 := by
    rw [wPoch, Finset.prod_range_succ, inv_mul_cancel₀ (pow_pos h0 s).ne', sub_self, mul_zero]
  simpa [hz] using h

end QOU.Core.QExpEulerStep
