import QOU.Core.ExpStep

/-!
# QOU.Core.OddPowerStep — odd harmonic towers over `ℚ`: log, arctan, π

Owner, 2026-12-04 (Carl, card "Build the tiny-Transcendental layout", swarm
sibling tnz1; family split 20:50Z "which are fundamentally different, which are
related"): a T2 tower whose denominators are **harmonic** (`1/(2k+1)`) gives a
*period* (Grothendieck–Kontsevich–Zagier family), in contrast to the factorial
denominators of `exp` (`QOU.Core.ExpStep`, exponential periods). This file is the
algebraic side of three period bridges; nothing here mentions `ℝ`.

* **Finite places.** For rational coefficients `c`, the odd stages
  `Oₙ(X) = Σ_{k<n} c_k X^{2k+1}` form an `X`-adic cut in `ℚ[X]` modulo
  `(X^{2n+1})` (`oddTower`).
* **The real place.** Evaluation at a rational `y` with `y² < 1`. If
  `|c_k| ≤ B` the tail from `n` is at most `B|y|^{2n+1}/(1 − y²)`
  (`oddRate`), by the finite geometric identity
  `Σ_{n≤k<m} rᵏ + rᵐ/(1−r) = rⁿ/(1−r)` (`geom_Ico_add`).

Instances (human statements):
* `artanhStep y`: `c_k = 2/(2k+1)`, the series of `log((1+y)/(1−y))`; so
  `logStep a = artanhStep ((a−1)/(a+1))` names `log a` for rational `a > 0`.
* `arctanStep y`: `c_k = (−1)ᵏ/(2k+1)`, the series of `arctan y`.
* `piStep`: Euler's `π = 4(arctan ½ + arctan ⅓)` as one `X`-adic tower at
  `X = ½`, coefficients `4(−1)ᵏ(1 + (2/3)^{2k+1})/(2k+1)`, rate
  `8·(½)^{2n+1}/(1 − ¼)`.

The naming bridges (`Real.log a = value (logStep a)`, `Real.arctan y = …`,
`Real.pi = value piStep`) live in `QOU/Transcendental/Bridges/Periods/`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.OddPowerStep

open QOU.Core.LawvereCut QOU.Core.ArchimedeanStep QOU.Core.ExpStep Polynomial Finset

/-! ## Finite geometric tails over `ℚ` -/

/-- `Σ_{n≤k<m} rᵏ + rᵐ/(1−r) = rⁿ/(1−r)` for `r ≠ 1`. -/
theorem geom_Ico_add {r : ℚ} (hr : r ≠ 1) {n : ℕ} :
    ∀ m, n ≤ m → (∑ k ∈ Ico n m, r ^ k) + r ^ m / (1 - r) = r ^ n / (1 - r) := by
  have h1 : (1 : ℚ) - r ≠ 0 := sub_ne_zero.mpr (Ne.symm hr)
  intro m hm
  induction m, hm using Nat.le_induction with
  | base => simp
  | succ m hnm ih =>
    rw [Finset.sum_Ico_succ_top hnm, ← ih, add_assoc]
    congr 1
    have : r ^ m = r ^ m * (1 - r) / (1 - r) := by rw [mul_div_assoc, div_self h1, mul_one]
    conv_lhs => rw [this]
    rw [← add_div]
    congr 1
    ring

/-- For `0 ≤ r < 1`, `Σ_{n≤k<m} rᵏ ≤ rⁿ/(1−r)`. -/
theorem geom_Ico_le {r : ℚ} (h0 : 0 ≤ r) (h1 : r < 1) {n m : ℕ} (hm : n ≤ m) :
    ∑ k ∈ Ico n m, r ^ k ≤ r ^ n / (1 - r) := by
  have := geom_Ico_add (ne_of_lt h1) m hm
  have : 0 ≤ r ^ m / (1 - r) := div_nonneg (pow_nonneg h0 m) (by linarith)
  linarith

/-- For `0 ≤ r < 1`, `rⁿ` gets below every positive rational. -/
theorem pow_small {r : ℚ} (h1 : r < 1) (ε : ℚ) (hε : 0 < ε) :
    ∃ n, r ^ n < ε :=
  exists_pow_lt_of_lt_one hε h1

/-! ## The odd `X`-adic tower -/

/-- Stage `n`: `Σ_{k<n} c_k X^{2k+1}`. -/
noncomputable def oddPoly (c : ℕ → ℚ) (n : ℕ) : ℚ[X] :=
  ∑ k ∈ range n, C (c k) * X ^ (2 * k + 1)

/-- **Finite places.** The odd stages agree modulo `(X^{2n+1})`. -/
noncomputable def oddTower (c : ℕ → ℚ) : AdicCut ℚ[X] where
  ideal n := xIdeal (2 * n + 1)
  ideal_anti := fun _ _ h => xIdeal_anti (by omega)
  stage := oddPoly c
  compat n := by
    rw [oddPoly, oddPoly, Finset.sum_range_succ, add_sub_cancel_left]
    exact Ideal.mul_mem_left _ _ (Ideal.subset_span rfl)

theorem eval_oddPoly (c : ℕ → ℚ) (y : ℚ) (n : ℕ) :
    (oddPoly c n).eval y = ∑ k ∈ range n, c k * y ^ (2 * k + 1) := by
  rw [oddPoly, eval_finset_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [eval_mul, eval_C, eval_pow, eval_X]

/-- The odd tail rate `B|y|^{2n+1}/(1 − y²)`. -/
def oddRate (B y : ℚ) (n : ℕ) : ℚ := B * |y| ^ (2 * n + 1) / (1 - y ^ 2)

/-- **Tail bound.** If `|c_k| ≤ B` and `y² < 1`, the tail from `n` is at most
`B|y|^{2n+1}/(1 − y²)`. -/
theorem abs_sum_Ico_le (c : ℕ → ℚ) {B y : ℚ} (hB : ∀ k, |c k| ≤ B) (hy : y ^ 2 < 1)
    {n m : ℕ} (hnm : n ≤ m) :
    |∑ k ∈ Ico n m, c k * y ^ (2 * k + 1)| ≤ oddRate B y n := by
  have hB0 : 0 ≤ B := (abs_nonneg _).trans (hB 0)
  have hr0 : 0 ≤ y ^ 2 := sq_nonneg y
  have hpow : ∀ k, |y| ^ (2 * k + 1) = |y| * (y ^ 2) ^ k := fun k => by
    rw [pow_succ, pow_mul, sq_abs, mul_comm]
  calc |∑ k ∈ Ico n m, c k * y ^ (2 * k + 1)|
      ≤ ∑ k ∈ Ico n m, |c k * y ^ (2 * k + 1)| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ k ∈ Ico n m, B * |y| * (y ^ 2) ^ k := by
        refine Finset.sum_le_sum fun k _ => ?_
        rw [abs_mul, abs_pow, hpow, ← mul_assoc]
        exact mul_le_mul_of_nonneg_right
          (mul_le_mul_of_nonneg_right (hB k) (abs_nonneg y)) (pow_nonneg hr0 k)
    _ = B * |y| * ∑ k ∈ Ico n m, (y ^ 2) ^ k := by rw [Finset.mul_sum]
    _ ≤ B * |y| * ((y ^ 2) ^ n / (1 - y ^ 2)) :=
        mul_le_mul_of_nonneg_left (geom_Ico_le hr0 hy hnm) (mul_nonneg hB0 (abs_nonneg y))
    _ = oddRate B y n := by rw [oddRate, hpow]; ring

theorem oddRate_small {B y : ℚ} (hy : y ^ 2 < 1) (ε : ℚ) (hε : 0 < ε) :
    ∃ n, oddRate B y n < ε := by
  have hd : 0 < 1 - y ^ 2 := by linarith
  set K := (|B| + 1) * (|y| + 1) / (1 - y ^ 2) with hK
  have hK0 : 0 < K := by positivity
  obtain ⟨n, hn⟩ := pow_small hy (ε / K) (div_pos hε hK0)
  refine ⟨n, ?_⟩
  have hpow : |y| ^ (2 * n + 1) = |y| * (y ^ 2) ^ n := by
    rw [pow_succ, pow_mul, sq_abs, mul_comm]
  have hr : 0 ≤ (y ^ 2) ^ n := pow_nonneg (sq_nonneg y) n
  rw [lt_div_iff₀ hK0, hK, mul_div_assoc', div_lt_iff₀ hd] at hn
  rw [oddRate, hpow, div_lt_iff₀ hd]
  have hB : B ≤ |B| + 1 := by linarith [le_abs_self B]
  have hy1 : |y| ≤ |y| + 1 := by linarith
  have : B * (|y| * (y ^ 2) ^ n) ≤ (|B| + 1) * (|y| + 1) * (y ^ 2) ^ n := by
    have h1 : B * (|y| * (y ^ 2) ^ n) ≤ (|B| + 1) * (|y| * (y ^ 2) ^ n) :=
      mul_le_mul_of_nonneg_right hB (mul_nonneg (abs_nonneg y) hr)
    have h2 : (|B| + 1) * (|y| * (y ^ 2) ^ n) ≤ (|B| + 1) * ((|y| + 1) * (y ^ 2) ^ n) :=
      mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right hy1 hr) (by positivity)
    linarith [mul_assoc (|B| + 1) (|y| + 1) ((y ^ 2) ^ n)]
  linarith

/-- **An odd harmonic tower at a rational point, in adelic form.** -/
noncomputable def oddStep (c : ℕ → ℚ) (B y : ℚ) (hB : ∀ k, |c k| ≤ B) (hy : y ^ 2 < 1) :
    AdelicStep ℚ[X] ℚ where
  tower := oddTower c
  real := evalRingHom y
  rate := oddRate B y
  tail n m hnm := by
    show |(oddPoly c m).eval y - (oddPoly c n).eval y| ≤ oddRate B y n
    rw [eval_oddPoly, eval_oddPoly, ← Finset.sum_range_add_sum_Ico _ hnm, add_sub_cancel_left]
    exact abs_sum_Ico_le c hB hy hnm
  rate_small := oddRate_small hy

theorem oddStep_realStage (c : ℕ → ℚ) (B y : ℚ) (hB : ∀ k, |c k| ≤ B) (hy : y ^ 2 < 1)
    (n : ℕ) :
    (oddStep c B y hB hy).realStage n = ∑ k ∈ range n, c k * y ^ (2 * k + 1) :=
  eval_oddPoly c y n

/-! ## Instances: artanh / log, arctan, π -/

/-- `2/(2k+1)`, the coefficients of `log((1+y)/(1−y)) = 2 artanh y`. -/
def artanhCoeff (k : ℕ) : ℚ := 2 / (2 * k + 1)

theorem abs_artanhCoeff_le (k : ℕ) : |artanhCoeff k| ≤ 2 := by
  have h : (1 : ℚ) ≤ 2 * k + 1 := by have := (Nat.cast_nonneg k : (0 : ℚ) ≤ k); linarith
  rw [artanhCoeff, abs_of_nonneg (by positivity), div_le_iff₀ (by linarith)]
  linarith

/-- `(−1)ᵏ/(2k+1)`, the coefficients of `arctan y`. -/
def arctanCoeff (k : ℕ) : ℚ := (-1) ^ k / (2 * k + 1)

theorem abs_arctanCoeff_le (k : ℕ) : |arctanCoeff k| ≤ 1 := by
  have h : (1 : ℚ) ≤ 2 * k + 1 := by have := (Nat.cast_nonneg k : (0 : ℚ) ≤ k); linarith
  rw [arctanCoeff, abs_div, abs_pow, abs_neg, abs_one, one_pow,
    abs_of_pos (by linarith), div_le_iff₀ (by linarith)]
  linarith

/-- `2 artanh y = log((1+y)/(1−y))` at a rational `y`, `y² < 1`. -/
noncomputable def artanhStep (y : ℚ) (hy : y ^ 2 < 1) : AdelicStep ℚ[X] ℚ :=
  oddStep artanhCoeff 2 y abs_artanhCoeff_le hy

/-- `arctan y` at a rational `y`, `y² < 1`. -/
noncomputable def arctanStep (y : ℚ) (hy : y ^ 2 < 1) : AdelicStep ℚ[X] ℚ :=
  oddStep arctanCoeff 1 y abs_arctanCoeff_le hy

/-- The point `y = (a−1)/(a+1)` of a positive rational `a`, with `y² < 1`. -/
def logPoint (a : ℚ) : ℚ := (a - 1) / (a + 1)

theorem logPoint_sq_lt_one {a : ℚ} (ha : 0 < a) : logPoint a ^ 2 < 1 := by
  have h1 : 0 < a + 1 := by linarith
  rw [logPoint, div_pow, div_lt_one (by positivity)]
  nlinarith

/-- **`log a` for rational `a > 0`**, as the artanh tower at `(a−1)/(a+1)`. -/
noncomputable def logStep (a : ℚ) (ha : 0 < a) : AdelicStep ℚ[X] ℚ :=
  artanhStep (logPoint a) (logPoint_sq_lt_one ha)

/-- Euler's coefficients `4(−1)ᵏ(1 + (2/3)^{2k+1})/(2k+1)`: at `X = ½` they sum
`4(arctan ½ + arctan ⅓)`. -/
def piCoeff (k : ℕ) : ℚ := 4 * (arctanCoeff k * (1 + (2 / 3) ^ (2 * k + 1)))

theorem abs_piCoeff_le (k : ℕ) : |piCoeff k| ≤ 8 := by
  have h1 := abs_arctanCoeff_le k
  have h2 : |(1 : ℚ) + (2 / 3) ^ (2 * k + 1)| ≤ 2 := by
    have h3 : (2 / 3 : ℚ) ^ (2 * k + 1) ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
    rw [abs_of_pos (by positivity)]
    linarith
  rw [piCoeff, abs_mul, abs_mul, abs_of_pos (by norm_num : (0 : ℚ) < 4)]
  have := mul_le_mul h1 h2 (abs_nonneg _) zero_le_one
  linarith

/-- **π** as one `X`-adic odd tower at `X = ½` (Euler's `π/4 = arctan ½ + arctan ⅓`). -/
noncomputable def piStep : AdelicStep ℚ[X] ℚ :=
  oddStep piCoeff 8 (1 / 2) abs_piCoeff_le (by norm_num)

/-- The realised `π` stages: `Σ_{k<n} 4(−1)ᵏ((½)^{2k+1} + (⅓)^{2k+1})/(2k+1)`. -/
theorem piStep_realStage (n : ℕ) :
    piStep.realStage n =
      ∑ k ∈ range n, 4 * (arctanCoeff k * (1 / 2) ^ (2 * k + 1)
        + arctanCoeff k * (1 / 3) ^ (2 * k + 1)) := by
  rw [piStep, oddStep_realStage]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [piCoeff, show (1 / 3 : ℚ) = (2 / 3) * (1 / 2) by norm_num, mul_pow]
  ring

end QOU.Core.OddPowerStep
